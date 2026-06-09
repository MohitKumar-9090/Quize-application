package com.smartquizmaster.model;

public class LeaderboardEntry implements Comparable<LeaderboardEntry> {
    private final String userId;
    private final String name;
    private final String college;
    private final int xp;
    private final double accuracy;

    public LeaderboardEntry(String userId, String name, String college, int xp, double accuracy) {
        this.userId = userId;
        this.name = name;
        this.college = college;
        this.xp = xp;
        this.accuracy = accuracy;
    }

    @Override
    public int compareTo(LeaderboardEntry other) {
        int xpCompare = Integer.compare(other.xp, xp);
        if (xpCompare != 0) {
            return xpCompare;
        }
        return Double.compare(other.accuracy, accuracy);
    }

    public String getUserId() {
        return userId;
    }

    public String getName() {
        return name;
    }

    public String getCollege() {
        return college;
    }

    public int getXp() {
        return xp;
    }

    public double getAccuracy() {
        return accuracy;
    }
}
