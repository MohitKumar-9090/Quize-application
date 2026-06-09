package com.smartquizmaster.service;

import com.smartquizmaster.model.Difficulty;
import com.smartquizmaster.model.PerformanceReport;
import com.smartquizmaster.model.Question;
import com.smartquizmaster.model.Quiz;

import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.UUID;

public class QuizManager {
    private final QuestionBank questionBank;
    private final AnalyticsManager analyticsManager;

    public QuizManager(QuestionBank questionBank, AnalyticsManager analyticsManager) {
        this.questionBank = questionBank;
        this.analyticsManager = analyticsManager;
    }

    public Quiz createQuiz(String categoryId, Difficulty difficulty, int limit) {
        List<Question> questions = questionBank.findQuestions(categoryId, difficulty);
        Collections.shuffle(questions);
        List<Question> selected = questions.stream().limit(limit).toList();
        return new Quiz(
                UUID.randomUUID().toString(),
                categoryId.toUpperCase() + " " + difficulty.name() + " Quiz",
                categoryId,
                difficulty,
                selected
        );
    }

    public PerformanceReport finishQuiz(Quiz quiz, Map<String, String> answers, int skippedQuestions) {
        return analyticsManager.buildReport(quiz, answers, skippedQuestions);
    }
}
