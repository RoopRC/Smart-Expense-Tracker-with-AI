
package servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import service.AIService;

@WebServlet("/ai-chat")
public class AIChatServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final AIService aiService = new AIService();

    private final ObjectMapper mapper = new ObjectMapper();

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        // Assumes LoginServlet stores the logged-in user
        // in the session under the key "user".
        if (session == null ||
                session.getAttribute("userId") == null) {

            response.setStatus(
                    HttpServletResponse.SC_UNAUTHORIZED
            );

            writeJson(response, "error",
                    "Please log in to use the AI assistant.");

            return;
        }

        JsonNode body = mapper.readTree(request.getInputStream());

        String message = body.path("message").asText("").trim();

        if (message.isEmpty()) {
            response.setStatus(
                    HttpServletResponse.SC_BAD_REQUEST
            );

            writeJson(response, "error",
                    "Please enter a message.");

            return;
        }

        if (message.length() > 1000) {
            response.setStatus(
                    HttpServletResponse.SC_BAD_REQUEST
            );

            writeJson(response, "error",
                    "Your message must be under 1000 characters.");

            return;
        }

        @SuppressWarnings("unchecked")
        List<String> history =
                (List<String>) session.getAttribute("aiChatHistory");

        if (history == null) {
            history = new ArrayList<>();
        }

        StringBuilder conversation = new StringBuilder();

        conversation.append(
                "Continue this conversation with the user:\n\n"
        );

        for (String oldMessage : history) {
            conversation.append(oldMessage).append("\n");
        }

        conversation.append("User: ")
                .append(message)
                .append("\nAssistant:");

        try {

            String answer =
                    aiService.getAIResponse(conversation.toString());

            history.add("User: " + message);
            history.add("Assistant: " + answer);

            // Keep only the latest 10 conversation messages.
            while (history.size() > 10) {
                history.remove(0);
            }

            session.setAttribute("aiChatHistory", history);

            writeJson(response, "reply", answer);

        } catch (Exception e) {

            getServletContext().log(
                    "AI chatbot request failed.", e
            );

            response.setStatus(
                    HttpServletResponse.SC_BAD_GATEWAY
            );

            writeJson(response, "error",
                    "Sorry, the AI assistant is temporarily unavailable. "
                    + "Please try again later.");
        }
    }

    private void writeJson(
            HttpServletResponse response,
            String field,
            String value) throws IOException {

        ObjectNode result = mapper.createObjectNode();

        result.put(field, value);

        response.getWriter().write(
                mapper.writeValueAsString(result)
        );
    }
}
