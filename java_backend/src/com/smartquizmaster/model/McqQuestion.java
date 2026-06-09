package com.smartquizmaster.model;

import java.util.List;

public class McqQuestion extends OptionQuestion {
    public McqQuestion(
            String id,
            String categoryId,
            String topic,
            String text,
            Difficulty difficulty,
            List<String> options,
            String correctAnswer,
            String explanation,
            String learningTip
    ) {
        super(id, categoryId, topic, text, difficulty, QuestionType.MCQ, 10, explanation, learningTip, options, correctAnswer);
    }
}
