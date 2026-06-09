package com.smartquizmaster.model;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class User {
    private final String id;
    private String name;
    private String email;
    private String college;
    private String department;
    private int xp;
    private int streak;
    private String title;
    private final List<PerformanceReport> quizHistory = new ArrayList<>();

    public User(String id, String name, String email, String college, String department) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.college = college;
        this.department = department;
        this.title = "Beginner";
    }

    public void addXp(int points) {
        if (points < 0) {
            throw new IllegalArgumentException("XP cannot be negative");
        }
        xp += points;
        updateTitle();
    }

    public void addReport(PerformanceReport report) {
        quizHistory.add(report);
    }

    public void incrementStreak() {
        streak++;
    }

    private void updateTitle() {
        if (xp >= 20000) {
            title = "Grand Master";
        } else if (xp >= 12000) {
            title = "Master";
        } else if (xp >= 7500) {
            title = "Expert";
        } else if (xp >= 2500) {
            title = "Learner";
        }
    }

    public String getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getCollege() {
        return college;
    }

    public void setCollege(String college) {
        this.college = college;
    }

    public String getDepartment() {
        return department;
    }

    public void setDepartment(String department) {
        this.department = department;
    }

    public int getXp() {
        return xp;
    }

    public int getStreak() {
        return streak;
    }

    public String getTitle() {
        return title;
    }

    public List<PerformanceReport> getQuizHistory() {
        return Collections.unmodifiableList(quizHistory);
    }
}
