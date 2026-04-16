package com.career.controller;

import com.career.model.Assessment;
import com.career.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.io.OutputStream;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.layout.Document;
import com.itextpdf.layout.element.Paragraph;
import com.itextpdf.layout.properties.TextAlignment;

public class ReportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        Assessment assessment = (Assessment) session.getAttribute("assessment");
        String prediction = (String) session.getAttribute("prediction");

        if (user == null || assessment == null || prediction == null) {
            response.sendRedirect("assessment.jsp?error=report");
            return;
        }

        // Set headers for PDF download
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition",
                "attachment; filename=Career_Report_" + user.getName().replace(" ", "_") + ".pdf");

        try (OutputStream out = response.getOutputStream()) {
            PdfWriter writer = new PdfWriter(out);
            PdfDocument pdf = new PdfDocument(writer);
            Document document = new Document(pdf);

            // Title
            document.add(new Paragraph("AI Career Counselor - Career Report")
                    .setBold()
                    .setFontSize(20)
                    .setTextAlignment(TextAlignment.CENTER));

            document.add(new Paragraph("\nGenerated on: " +
                    LocalDateTime.now().format(DateTimeFormatter.ofPattern("dd MMM yyyy HH:mm"))));

            // User Info
            document.add(new Paragraph("\n👤 Candidate: " + user.getName()));
            document.add(new Paragraph("📧 Email: " + user.getEmail()));
            document.add(new Paragraph("🎓 Education Level: " + assessment.getEducationLevel()));
            document.add(new Paragraph("🎯 Interests: " + assessment.getInterests()));

            // Skills
            document.add(new Paragraph("\n--- Skills Matrix ---").setBold());
            document.add(new Paragraph("💻 Programming: " + assessment.getProgrammingSkills() + "/10"));
            document.add(new Paragraph("📊 Analytical: " + assessment.getAnalyticalSkills() + "/10"));
            document.add(new Paragraph("🗣 Communication: " + assessment.getCommunicationSkills() + "/10"));
            document.add(new Paragraph("🎨 Creativity: " + assessment.getCreativitySkills() + "/10"));
            document.add(new Paragraph("👑 Leadership: " + assessment.getLeadershipSkills() + "/10"));

            // Prediction
            document.add(new Paragraph("\n--- Career Prediction ---").setBold());
            document.add(new Paragraph(prediction).setTextAlignment(TextAlignment.LEFT));

            // Footer
            document.add(new Paragraph("\n\n--- End of Report ---")
                    .setItalic()
                    .setTextAlignment(TextAlignment.CENTER));

            document.close();
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Error generating PDF", e);
        }
    }

    // ✅ Fix for 405 error: forward POST requests to doGet
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
