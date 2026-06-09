package com.smartquizmaster.model;

public abstract class Question {
    private final String id;
    private final String categoryId;
    private final String topic;
    private final String text;
    private final Difficulty difficulty;
    private final QuestionType type;
    private final int points;
    private final String explanation;
    private final String learningTip;

    protected Question(
            String id,
            String categoryId,
            String topic,
            String text,
            Difficulty difficulty,
            QuestionType type,
            int points,
            String explanation,
            String learningTip
    ) {
        this.id = id;
        this.categoryId = categoryId;
        this.topic = topic;
        this.text = text;
        this.difficulty = difficulty;
        this.type = type;
        this.points = points;
        this.explanation = explanation;
        this.learningTip = learningTip;
    }

    public abstract boolean evaluate(String answer);

    protected boolean sameAnswer(String expected, String answer) {
        return answer != null && expected.trim().equalsIgnoreCase(answer.trim());
    }

    public String getId() {
        return id;
    }

    public String getCategoryId() {
        return categoryId;
    }

    public String getTopic() {
        return topic;
    }

    public String getText() {
        return text;
    }

    public Difficulty getDifficulty() {
        return difficulty;
    }

    public QuestionType getType() {
        return type;
    }

    public int getPoints() {
        return points;
    }

    public String getExplanation() {
        return explanation;
    }

    public String getLearningTip() {
        return learningTip;
    }
}
