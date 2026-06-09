package com.smartquizmaster.app;

import com.smartquizmaster.data.InMemoryQuestionBank;
import com.smartquizmaster.model.Difficulty;
import com.smartquizmaster.model.PerformanceReport;
import com.smartquizmaster.model.Quiz;
import com.smartquizmaster.model.User;
import com.smartquizmaster.service.AchievementManager;
import com.smartquizmaster.service.AIRecommendationManager;
import com.smartquizmaster.service.AnalyticsManager;
import com.smartquizmaster.service.LeaderboardManager;
import com.smartquizmaster.service.QuizManager;

import java.util.HashMap;
import java.util.Map;

public class Main {
    public static void main(String[] args) {
        InMemoryQuestionBank questionBank = new InMemoryQuestionBank();
        AnalyticsManager analyticsManager = new AnalyticsManager();
        QuizManager quizManager = new QuizManager(questionBank, analyticsManager);
        AchievementManager achievementManager = new AchievementManager();
        LeaderboardManager leaderboardManager = new LeaderboardManager();
        AIRecommendationManager aiManager = new AIRecommendationManager();

        User user = new User("u1", "Aarav Sharma", "student@smartquiz.edu", "IBM Academic Partner College", "Computer Science");
        Quiz quiz = quizManager.createQuiz("java", Difficulty.EASY, 5);

        Map<String, String> answers = new HashMap<>();
        quiz.getQuestions().forEach(question -> answers.put(question.getId(), "Encapsulation"));

        PerformanceReport report = quizManager.finishQuiz(quiz, answers, 0);
        user.addReport(report);
        user.addXp(achievementManager.calculateXp(report));
        user.incrementStreak();

        achievementManager.evaluate(user, report);
        leaderboardManager.record(user, report.getAccuracy());

        System.out.println("SMART QUIZ MASTER demo score: " + report.getScore());
        if (!report.getWeakTopics().isEmpty()) {
            System.out.println(aiManager.buildStudyPlan(report.getWeakTopics()).get(0));
        }
    }
}
