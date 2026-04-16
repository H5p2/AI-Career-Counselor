package com.career.dao;

import com.career.model.Assessment;
import com.career.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class AssessmentDAO {

    public int saveAssessment(Assessment assessment) {
        int id = -1;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO assessments (user_id, age, education_level, programming_skills, analytical_skills, communication_skills, creativity_skills, leadership_skills, interests) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS);
            ps.setInt(1, assessment.getUserId());
            ps.setInt(2, assessment.getAge());
            ps.setString(3, assessment.getEducationLevel());
            ps.setInt(4, assessment.getProgrammingSkills());
            ps.setInt(5, assessment.getAnalyticalSkills());
            ps.setInt(6, assessment.getCommunicationSkills());
            ps.setInt(7, assessment.getCreativitySkills());
            ps.setInt(8, assessment.getLeadershipSkills());
            ps.setString(9, assessment.getInterests());

            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                id = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return id;
    }
}
