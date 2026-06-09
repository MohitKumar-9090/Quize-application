package com.smartquizmaster.service;

import com.smartquizmaster.model.Question;

import java.util.List;

public class AIRecommendationManager implements RecommendationEngine {
    @Override
    public String explainWrongAnswer(Question question) {
        return question.getExplanation() + " Tip: " + question.getLearningTip();
    }

    @Override
    public List<String> buildStudyPlan(List<String> weakTopics) {
        return weakTopics.stream()
                .map(topic -> "Practice 10 adaptive questions on " + topic + " and review one concept note.")
                .toList();
    }

    public String futureGeminiPrompt(Question question) {
        return "Explain this wrong answer for a beginner: " + question.getText();
    }
}
