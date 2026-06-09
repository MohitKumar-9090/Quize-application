package com.smartquizmaster.model;

import java.util.List;

public class TrueFalseQuestion extends OptionQuestion {
    public TrueFalseQuestion(
            String id,
            String categoryId,
            String topic,
            String text,
            Difficulty difficulty,
            String correctAnswer,
            String explanation,
            String learningTip
    ) {
        super(
                id,
                categoryId,
                topic,
                text,
                difficulty,
                QuestionType.TRUE_FALSE,
                10,
                explanation,
                learningTip,
                List.of("True", "False"),
                correctAnswer
        );
    }
}
