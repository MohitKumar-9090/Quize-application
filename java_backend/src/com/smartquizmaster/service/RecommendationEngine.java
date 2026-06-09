package com.smartquizmaster.service;

import com.smartquizmaster.model.Question;

import java.util.List;

public interface RecommendationEngine {
    String explainWrongAnswer(Question question);
    List<String> buildStudyPlan(List<String> weakTopics);
}
