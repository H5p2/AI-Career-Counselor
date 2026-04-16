package com.career.model;

import java.sql.Timestamp;

public class Assessment {
    private int id;
    private int userId;
    private int age;
    private String educationLevel;
    private int programmingSkills;
    private int analyticalSkills;
    private int communicationSkills;
    private int creativitySkills;
    private int leadershipSkills;
    private String interests;
    private Timestamp assessmentDate;

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public int getAge() { return age; }
    public void setAge(int age) { this.age = age; }

    public String getEducationLevel() { return educationLevel; }
    public void setEducationLevel(String educationLevel) { this.educationLevel = educationLevel; }

    public int getProgrammingSkills() { return programmingSkills; }
    public void setProgrammingSkills(int programmingSkills) { this.programmingSkills = programmingSkills; }

    public int getAnalyticalSkills() { return analyticalSkills; }
    public void setAnalyticalSkills(int analyticalSkills) { this.analyticalSkills = analyticalSkills; }

    public int getCommunicationSkills() { return communicationSkills; }
    public void setCommunicationSkills(int communicationSkills) { this.communicationSkills = communicationSkills; }

    public int getCreativitySkills() { return creativitySkills; }
    public void setCreativitySkills(int creativitySkills) { this.creativitySkills = creativitySkills; }

    public int getLeadershipSkills() { return leadershipSkills; }
    public void setLeadershipSkills(int leadershipSkills) { this.leadershipSkills = leadershipSkills; }

    public String getInterests() { return interests; }
    public void setInterests(String interests) { this.interests = interests; }

    public Timestamp getAssessmentDate() { return assessmentDate; }
    public void setAssessmentDate(Timestamp assessmentDate) { this.assessmentDate = assessmentDate; }
}
