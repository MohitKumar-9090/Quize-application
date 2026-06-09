package com.smartquizmaster.model;

public class FillBlankQuestion extends Question {
    private final String correctAnswer;

    public FillBlankQuestion(
            String id,
            String categoryId,
            String topic,
            String text,
            Difficulty difficulty,
            String correctAnswer,
            String explanation,
            String learningTip
    ) {
        super(id, categoryId, topic, text, difficulty, QuestionType.FILL_BLANK, 10, explanation, learningTip);
        this.correctAnswer = correctAnswer;
    }

    @Override
    public boolean evaluate(String answer) {
        return sameAnswer(correctAnswer, answer);
    }

    public String getCorrectAnswer() {
        return correctAnswer;
    }
}
