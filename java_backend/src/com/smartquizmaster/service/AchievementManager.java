package com.smartquizmaster.service;

import com.smartquizmaster.model.Achievement;
import com.smartquizmaster.model.PerformanceReport;
import com.smartquizmaster.model.User;

import java.util.ArrayList;
import java.util.List;

public class AchievementManager implements RewardPolicy {
    private final List<Achievement> achievements = new ArrayList<>();

    public AchievementManager() {
        achievements.add(new Achievement("streak", "Streak Hero", "Maintain a 7 day learning streak."));
        achievements.add(new Achievement("oop", "OOP Master", "Score 80% or more in Java OOP."));
        achievements.add(new Achievement("grand", "Grand Master", "Reach 20,000 XP."));
    }

    public List<Achievement> evaluate(User user, PerformanceReport report) {
        if (user.getStreak() >= 7) {
            unlock("streak");
        }
        if (report.getQuizTitle().toLowerCase().contains("java") && report.getAccuracy() >= 80) {
            unlock("oop");
        }
        if (user.getXp() >= 20000) {
            unlock("grand");
        }
        return List.copyOf(achievements);
    }

    @Override
    public int calculateXp(PerformanceReport report) {
        int bonus = report.getAccuracy() >= 90 ? 100 : 0;
        return report.getScore() + bonus;
    }

    private void unlock(String id) {
        achievements.stream()
                .filter(achievement -> achievement.getId().equals(id))
                .findFirst()
                .ifPresent(Achievement::unlock);
    }
}
