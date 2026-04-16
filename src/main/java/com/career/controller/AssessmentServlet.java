package com.career.controller;

import com.career.model.Assessment;
import com.career.model.User;
import com.career.dao.AssessmentDAO;
import com.career.util.GeminiUtil;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Arrays;
import java.util.StringJoiner;


public class AssessmentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            // ===== Base assessment (saved in DB) - THIS PART IS UNCHANGED =====
            Assessment assessment = new Assessment();
            assessment.setUserId(user.getId());
            assessment.setAge(parseIntSafe(request.getParameter("age")));
            assessment.setEducationLevel(request.getParameter("educationLevel")); // e.g., "8th-10th"
            assessment.setProgrammingSkills(parseIntSafe(request.getParameter("programmingSkills")));
            assessment.setAnalyticalSkills(parseIntSafe(request.getParameter("analyticalSkills")));
            assessment.setCommunicationSkills(parseIntSafe(request.getParameter("communicationSkills")));
            assessment.setCreativitySkills(parseIntSafe(request.getParameter("creativitySkills")));
            assessment.setLeadershipSkills(parseIntSafe(request.getParameter("leadershipSkills")));
            assessment.setInterests(request.getParameter("interests"));

            // Save in DB
            AssessmentDAO dao = new AssessmentDAO();
            dao.saveAssessment(assessment); // No assessmentId needed here unless used later

            // ===== Handle extra fields based on education level (for Gemini context) =====
            String educationLevel = assessment.getEducationLevel();
            StringBuilder additionalContext = new StringBuilder();

            if ("8th-10th".equalsIgnoreCase(educationLevel)) {
                additionalContext.append("• Student is in School (8th-10th Grade).\n");
                addArrayToContext(additionalContext, "Favorite Subjects", request.getParameterValues("favoriteSubjects"));
                addArrayToContext(additionalContext, "Challenging Subjects", request.getParameterValues("challengingSubjects"));
                addSingleToContext(additionalContext, "Learning Preference", request.getParameter("learningPreferences"));
                addSingleToContext(additionalContext, "Future Stream Interest", request.getParameter("futureStream"));
                addArrayToContext(additionalContext, "Career Aspirations", request.getParameterValues("careerAspirations"));

            } else if ("11th-12th".equalsIgnoreCase(educationLevel)) {
                additionalContext.append("• Student is in High School (11th-12th Grade).\n");
                addSingleToContext(additionalContext, "Current Stream", request.getParameter("currentStream"));
                addArrayToContext(additionalContext, "Reason for Choosing Stream", request.getParameterValues("streamChoice"));
                addArrayToContext(additionalContext, "Entrance Exams Considering", request.getParameterValues("entranceExams"));
                addSingleToContext(additionalContext, "Preferred Future Path", request.getParameter("preferredPath"));
                addSingleToContext(additionalContext, "10th Board Percentage", request.getParameter("tenthPercentage"));

            } else if ("Undergraduate".equalsIgnoreCase(educationLevel)) {
                additionalContext.append("• Student is an Undergraduate.\n");
                addSingleToContext(additionalContext, "Current Degree", request.getParameter("currentDegree"));
                addArrayToContext(additionalContext, "Specialization", request.getParameterValues("specialization"));
                addSingleToContext(additionalContext, "Current CGPA/Percentage", request.getParameter("currentCGPA"));
                addArrayToContext(additionalContext, "Existing Skills", request.getParameterValues("skillsYouHave"));
                addSingleToContext(additionalContext, "Preferred Career Path", request.getParameter("careerPathPreference"));

            } else if ("Postgraduate".equalsIgnoreCase(educationLevel)) {
                additionalContext.append("• Student is a Postgraduate.\n");
                addSingleToContext(additionalContext, "Current Program", request.getParameter("currentProgram"));
                addArrayToContext(additionalContext, "Specialization Area", request.getParameterValues("pgSpecialization"));
                addSingleToContext(additionalContext, "Career Orientation", request.getParameter("researchOrientation"));
                addArrayToContext(additionalContext, "Future Goals", request.getParameterValues("futureGoals"));
                addSingleToContext(additionalContext, "Interest in PhD", request.getParameter("phdInterest"));
            }

            // Debug log for the collected context
            System.out.println("✅ Additional Context for Gemini:\n" + additionalContext.toString());

            // ===== Call Gemini API with BOTH base assessment and additional context =====
            String prediction = GeminiUtil.getCareerPrediction(assessment, additionalContext.toString());

            // Debug log for the prediction result
            System.out.println("🤖 Gemini Prediction Received: " + prediction.substring(0, Math.min(prediction.length(), 100)) + "...");

            // Store in session and request for the result page
            session.setAttribute("assessment", assessment);
            session.setAttribute("prediction", prediction);
            request.setAttribute("prediction", prediction);
            
            request.getRequestDispatcher("result.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An unexpected error occurred. Please try again.");
            request.getRequestDispatcher("assessment.jsp").forward(request, response);
        }
    }

    private int parseIntSafe(String param) {
        if (param == null || param.trim().isEmpty()) {
            return 0;
        }
        try {
            return Integer.parseInt(param);
        } catch (NumberFormatException e) {
            return 0;
        }
    }
    
    // Helper method to add a single parameter to the context string
    private void addSingleToContext(StringBuilder context, String label, String value) {
        if (value != null && !value.trim().isEmpty()) {
            context.append(String.format("• %s: %s\n", label, value));
        }
    }

    // Helper method to add an array of parameters (from checkboxes) to the context string
    private void addArrayToContext(StringBuilder context, String label, String[] values) {
        if (values != null && values.length > 0) {
            context.append(String.format("• %s: %s\n", label, String.join(", ", values)));
        }
    }
}