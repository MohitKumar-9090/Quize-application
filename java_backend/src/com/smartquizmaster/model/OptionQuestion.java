package com.smartquizmaster.model;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public abstract class OptionQuestion extends Question {
    private final List<String> options;
    private final String correctAnswer;

    protected OptionQuestion(
            String id,
            String categoryId,
            String topic,
            String text,
            Difficulty difficulty,
            QuestionType type,
            int points,
            String explanation,
            String learningTip,
            List<String> options,
            String correctAnswer
    ) {
        super(id, categoryId, topic, text, difficulty, type, points, explanation, learningTip);
        this.options = new ArrayList<>(options);
        this.correctAnswer = correctAnswer;
    }

    @Override
    public boolean evaluate(String answer) {
        return sameAnswer(correctAnswer, answer);
    }

    public List<String> getOptions() {
        return Collections.unmodifiableList(options);
    }

    public String getCorrectAnswer() {
        return correctAnswer;
    }
}
