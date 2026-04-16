package com.career.util;

import com.career.model.Assessment;
import com.google.gson.JsonArray;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import okhttp3.*;

import java.io.IOException;
import java.util.concurrent.TimeUnit; // <-- IMPORT THIS

public class GeminiUtil {

    // --- Configuration Section ---
    private static final String API_KEY = "AIzaSyCUAJxg3dKIKVMsxsgO7fehz-FhKTUT9d8"; // <-- MAKE SURE THIS IS YOUR REAL, VALID KEY
    private static final String MODEL_NAME = "gemini-2.5-flash";
    private static final String GEMINI_API_URL = "https://generativelanguage.googleapis.com/v1beta/models/"
            + MODEL_NAME + ":generateContent?key=" + API_KEY;
    // --- End of Configuration Section ---

    // ================== START: MODIFIED CODE ==================
    // Configure the HTTP client with a longer timeout
    private static final OkHttpClient client = new OkHttpClient.Builder()
            .connectTimeout(60, TimeUnit.SECONDS) // Time to establish the connection
            .writeTimeout(60, TimeUnit.SECONDS)   // Time to write the request
            .readTimeout(60, TimeUnit.SECONDS)    // Time to wait for the response
            .build();
    // =================== END: MODIFIED CODE ===================


    /**
     * Calls the Gemini API with base assessment and additional context.
     * @param assessment The user's base assessment data.
     * @param additionalContext A string containing detailed, education-specific information.
     * @return A formatted string with career suggestions or an error message.
     */
    public static String getCareerPrediction(Assessment assessment, String additionalContext) {
        try {
            // Build the prompt dynamically
            StringBuilder promptBuilder = new StringBuilder();
            promptBuilder.append("You are a professional AI Career Counselor in India. Based on the following user data, provide EXACTLY 3 personalized and realistic career recommendations in the specified format.\n\n");

            // --- Section 1: Base Assessment Data ---
            promptBuilder.append("ASSESSMENT DATA:\n");
            promptBuilder.append(String.format("• Age: %d years\n", assessment.getAge()));
            promptBuilder.append(String.format("• Stated Education Level: %s\n", assessment.getEducationLevel()));
            promptBuilder.append(String.format("• Programming Skills: %d/10\n", assessment.getProgrammingSkills()));
            promptBuilder.append(String.format("• Analytical Skills: %d/10\n", assessment.getAnalyticalSkills()));
            promptBuilder.append(String.format("• Communication Skills: %d/10\n", assessment.getCommunicationSkills()));
            promptBuilder.append(String.format("• Creativity Skills: %d/10\n", assessment.getCreativitySkills()));
            promptBuilder.append(String.format("• Leadership Skills: %d/10\n", assessment.getLeadershipSkills()));
            promptBuilder.append(String.format("• General Interests: %s\n", assessment.getInterests()));

            // --- Section 2: Detailed Context (only if provided) ---
            if (additionalContext != null && !additionalContext.trim().isEmpty()) {
                promptBuilder.append("\nADDITIONAL CONTEXT FROM USER:\n");
                promptBuilder.append(additionalContext);
            }

            // --- Section 3: Instructions for the AI ---
            promptBuilder.append("\nREQUIRED OUTPUT FORMAT (follow this structure exactly):\n\n");
            promptBuilder.append("**1. [Career Title]**\n\n");
            promptBuilder.append("**Why it's a good match:** [Explain alignment with user's skills, interests, and specific context - 2-3 sentences]\n\n");
            promptBuilder.append("**Path to entry:** [Specific, actionable steps for this user to enter the field - 2-3 sentences]\n\n");
            promptBuilder.append("**Growth potential:** [Career advancement, roles, and typical salary expectations in India - 2-3 sentences]\n\n");
            promptBuilder.append("**2. [Career Title]**\n\n");
            promptBuilder.append("**Why it's a good match:** [Explanation...]\n\n");
            promptBuilder.append("**Path to entry:** [Explanation...]\n\n");
            promptBuilder.append("**Growth potential:** [Explanation...]\n\n");
            promptBuilder.append("**3. [Career Title]**\n\n");
            promptBuilder.append("**Why it's a good match:** [Explanation...]\n\n");
            promptBuilder.append("**Path to entry:** [Explanation...]\n\n");
            promptBuilder.append("**Growth potential:** [Explanation...]\n\n");
            
            promptBuilder.append("IMPORTANT GUIDELINES:\n");
            promptBuilder.append("- Tailor recommendations heavily based on the 'ADDITIONAL CONTEXT'.\n");
            promptBuilder.append("- Be very specific and avoid generic advice. Give concrete next steps.\n");
            promptBuilder.append("- Keep each section concise but highly informative.\n");
            promptBuilder.append("- Use the exact markdown formatting with ** for bold text.");

            String finalPrompt = promptBuilder.toString();

            // The rest of the API call logic remains the same...
            JsonObject textPart = new JsonObject();
            textPart.addProperty("text", finalPrompt);
            JsonArray partsArray = new JsonArray();
            partsArray.add(textPart);
            JsonObject content = new JsonObject();
            content.add("parts", partsArray);
            JsonArray contentsArray = new JsonArray();
            contentsArray.add(content);
            JsonObject requestBodyJson = new JsonObject();
            requestBodyJson.add("contents", contentsArray);

            JsonObject generationConfig = new JsonObject();
            generationConfig.addProperty("temperature", 0.7);
            generationConfig.addProperty("topK", 40);
            generationConfig.addProperty("topP", 0.95);
            generationConfig.addProperty("maxOutputTokens", 2048);
            requestBodyJson.add("generationConfig", generationConfig);

            RequestBody body = RequestBody.create(
                    requestBodyJson.toString(),
                    MediaType.get("application/json; charset=utf-8")
            );

            Request request = new Request.Builder()
                    .url(GEMINI_API_URL)
                    .post(body)
                    .build();
            
            // The line below is where the timeout exception originally occurred
            try (Response response = client.newCall(request).execute()) { 
                String responseBodyString = response.body() != null ? response.body().string() : "";

                if (!response.isSuccessful()) {
                    System.err.println("API Error Response: " + responseBodyString);
                    return "Error: Could not get a prediction from the AI service. Status code: " + response.code();
                }

                JsonObject jsonResponse = JsonParser.parseString(responseBodyString).getAsJsonObject();
                JsonArray candidates = jsonResponse.getAsJsonArray("candidates");

                if (candidates != null && !candidates.isEmpty()) {
                    JsonObject firstCandidate = candidates.get(0).getAsJsonObject();
                    
                    if (firstCandidate.has("finishReason") && "SAFETY".equals(firstCandidate.get("finishReason").getAsString())) {
                        return "Error: The response was blocked due to safety settings. Please modify your input.";
                    }

                    JsonObject contentResponse = firstCandidate.getAsJsonObject("content");
                    JsonArray partsResponse = contentResponse.getAsJsonArray("parts");
                    String result = partsResponse.get(0).getAsJsonObject().get("text").getAsString();

                    return cleanupResponse(result);
                } else {
                    return "Error: Received an empty response from the AI service.";
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            return "Error: An exception occurred while contacting the AI service: " + e.getMessage();
        }
    }

    private static String cleanupResponse(String response) {
        if (response == null || response.trim().isEmpty()) {
            return "⚠️ Unable to generate career prediction at this time.";
        }
        return response.trim();
    }
}