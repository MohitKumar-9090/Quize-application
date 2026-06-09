package com.smartquizmaster.model;

import java.time.Duration;
import java.time.LocalDateTime;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class PerformanceReport {
    private final String quizId;
    private final String quizTitle;
    private final int totalQuestions;
    private final int correctAnswers;
    private final int skippedQuestions;
    private final Duration timeSpent;
    private final LocalDateTime completedAt;
    private final Map<String, Double> topicAccuracy;
    private final List<String> strongTopics;
    private final List<String> weakTopics;

    public PerformanceReport(
            String quizId,
            String quizTitle,
            int totalQuestions,
            int correctAnswers,
            int skippedQuestions,
            Duration timeSpent,
            Map<String, Double> topicAccuracy,
            List<String> strongTopics,
            List<String> weakTopics
    ) {
        this.quizId = quizId;
        this.quizTitle = quizTitle;
        this.totalQuestions = totalQuestions;
        this.correctAnswers = correctAnswers;
        this.skippedQuestions = skippedQuestions;
        this.timeSpent = timeSpent;
        this.completedAt = LocalDateTime.now();
        this.topicAccuracy = new LinkedHashMap<>(topicAccuracy);
        this.strongTopics = List.copyOf(strongTopics);
        this.weakTopics = List.copyOf(weakTopics);
    }

    public double getAccuracy() {
        if (totalQuestions == 0) {
            return 0;
        }
        return (correctAnswers * 100.0) / totalQuestions;
    }

    public int getScore() {
        return correctAnswers * 10;
    }

    public String getQuizId() {
        return quizId;
    }

    public String getQuizTitle() {
        return quizTitle;
    }

    public int getTotalQuestions() {
        return totalQuestions;
    }

    public int getCorrectAnswers() {
        return correctAnswers;
    }

    public int getSkippedQuestions() {
        return skippedQuestions;
    }

    public Duration getTimeSpent() {
        return timeSpent;
    }

    public LocalDateTime getCompletedAt() {
        return completedAt;
    }

    public Map<String, Double> getTopicAccuracy() {
        return Collections.unmodifiableMap(topicAccuracy);
    }

    public List<String> getStrongTopics() {
        return strongTopics;
    }

    public List<String> getWeakTopics() {
        return weakTopics;
    }
}
