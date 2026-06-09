package com.smartquizmaster.service;

import com.smartquizmaster.model.PerformanceReport;
import com.smartquizmaster.model.Question;
import com.smartquizmaster.model.Quiz;

import java.time.Duration;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class AnalyticsManager {
    public PerformanceReport buildReport(Quiz quiz, Map<String, String> answers, int skippedQuestions) {
        Map<String, Integer> topicTotals = new LinkedHashMap<>();
        Map<String, Integer> topicCorrect = new LinkedHashMap<>();
        int correct = 0;

        for (Question question : quiz.getQuestions()) {
            topicTotals.merge(question.getTopic(), 1, Integer::sum);
            if (question.evaluate(answers.get(question.getId()))) {
                correct++;
                topicCorrect.merge(question.getTopic(), 1, Integer::sum);
            }
        }

        Map<String, Double> topicAccuracy = new LinkedHashMap<>();
        List<String> strongTopics = new ArrayList<>();
        List<String> weakTopics = new ArrayList<>();

        for (String topic : topicTotals.keySet()) {
            double accuracy = (topicCorrect.getOrDefault(topic, 0) * 100.0) / topicTotals.get(topic);
            topicAccuracy.put(topic, accuracy);
            if (accuracy >= 75) {
                strongTopics.add(topic);
            } else {
                weakTopics.add(topic);
            }
        }

        return new PerformanceReport(
                quiz.getId(),
                quiz.getTitle(),
                quiz.getQuestions().size(),
                correct,
                skippedQuestions,
                Duration.between(quiz.getStartedAt(), java.time.LocalDateTime.now()),
                topicAccuracy,
                strongTopics,
                weakTopics
        );
    }
}
