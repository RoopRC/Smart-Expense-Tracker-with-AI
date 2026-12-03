
package service;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;

public class AIService {

    private static final String API_URL =
            "https://api.openai.com/v1/responses";

    private static final String MODEL = "gpt-4.1-mini";

    private static final ObjectMapper mapper =
            new ObjectMapper();

    private static final HttpClient client =
            HttpClient.newBuilder()
                    .connectTimeout(Duration.ofSeconds(20))
                    .build();

    public String getAIResponse(String conversation)
            throws IOException, InterruptedException {

        String apiKey = System.getenv("OPENAI_API_KEY");

        if (apiKey == null || apiKey.isBlank()) {
            throw new IllegalStateException(
                    "OPENAI_API_KEY environment variable is not configured."
            );
        }

        ObjectNode requestBody = mapper.createObjectNode();

        requestBody.put("model", MODEL);

        requestBody.put("instructions",
                "You are an AI financial assistant inside a Personal Expense Tracker. "
                + "Help users understand budgeting, saving, expense management, "
                + "and personal finance concepts. "
                + "Give simple, practical and friendly answers. "
                + "Do not invent the user's income, expenses or account information. "
                + "If the user asks about their actual transactions, explain that "
                + "you need their expense data to answer accurately. "
                + "Do not ask users to share passwords, bank PINs or API keys."
        );

        requestBody.put("input", conversation);
        requestBody.put("max_output_tokens", 700);
        requestBody.put("store", false);

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(API_URL))
                .timeout(Duration.ofSeconds(60))
                .header("Content-Type", "application/json")
                .header("Authorization", "Bearer " + apiKey)
                .POST(HttpRequest.BodyPublishers.ofString(
                        mapper.writeValueAsString(requestBody)
                ))
                .build();

        HttpResponse<String> response = client.send(
                request,
                HttpResponse.BodyHandlers.ofString()
        );

        if (response.statusCode() < 200 ||
                response.statusCode() >= 300) {

            throw new IOException(
                    "OpenAI API returned HTTP " +
                    response.statusCode() + ": " +
                    response.body()
            );
        }

        JsonNode root = mapper.readTree(response.body());

        JsonNode output = root.path("output");

        for (JsonNode item : output) {

            if ("message".equals(item.path("type").asText())) {

                for (JsonNode content : item.path("content")) {

                    if ("output_text".equals(
                            content.path("type").asText())) {

                        return content.path("text").asText();
                    }
                }
            }
        }

        throw new IOException(
                "The AI returned no text response."
        );
    }
}
