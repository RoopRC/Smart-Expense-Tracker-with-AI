
package servlet;

import java.io.IOException;

import dao.UserDAO;
import entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/verify-security-answer")
public class VerifySecurityAnswerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null ||
                session.getAttribute("resetEmail") == null) {

            response.sendRedirect(
                request.getContextPath() + "/forgot-password.jsp");
            return;
        }

        String email = (String) session.getAttribute("resetEmail");

        String answer = request.getParameter("answer");

        if (answer == null || answer.trim().isEmpty()) {

            response.sendRedirect(
                request.getContextPath() + "/security-question.jsp?error=empty");
            return;
        }

        User user = userDAO.getUserByEmail(email);

        if (user == null || user.getSecurityAnswer() == null) {

            response.sendRedirect(
                request.getContextPath() + "/forgot-password.jsp?error=failed");
            return;
        }

        String savedAnswer = user.getSecurityAnswer();

        // Compare the entered answer with the saved BCrypt hash
        boolean correct = false;

        try {
            correct = BCrypt.checkpw(
                answer.trim().toLowerCase(),
                savedAnswer
            );
        } catch (IllegalArgumentException e) {
            correct = false;
        }

        if (correct) {

            session.setAttribute("resetAuthorized", true);

            response.sendRedirect(
                request.getContextPath() + "/reset-password.jsp");

        } else {

            response.sendRedirect(
                request.getContextPath() + "/security-question.jsp?error=wrong");
        }
    }
}
