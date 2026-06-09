package com.smartquizmaster.service;

import com.smartquizmaster.model.LeaderboardEntry;
import com.smartquizmaster.model.User;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class LeaderboardManager {
    private final List<LeaderboardEntry> entries = new ArrayList<>();

    public void record(User user, double latestAccuracy) {
        entries.removeIf(entry -> entry.getUserId().equals(user.getId()));
        entries.add(new LeaderboardEntry(
                user.getId(),
                user.getName(),
                user.getCollege(),
                user.getXp(),
                latestAccuracy
        ));
        Collections.sort(entries);
    }

    public List<LeaderboardEntry> top(int limit) {
        return entries.stream().limit(limit).toList();
    }
}
