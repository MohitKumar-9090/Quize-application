package com.smartquizmaster.model;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class Quiz {
    private final String id;
    private final String title;
    private final String categoryId;
    private final Difficulty difficulty;
    private final List<Question> questions;
    private final LocalDateTime startedAt;

    public Quiz(String id, String title, String categoryId, Difficulty difficulty, List<Question> questions) {
        this.id = id;
        this.title = title;
        this.categoryId = categoryId;
        this.difficulty = difficulty;
        this.questions = new ArrayList<>(questions);
        this.startedAt = LocalDateTime.now();
    }

    public String getId() {
        return id;
    }

    public String getTitle() {
        return title;
    }

    public String getCategoryId() {
        return categoryId;
    }

    public Difficulty getDifficulty() {
        return difficulty;
    }

    public List<Question> getQuestions() {
        return Collections.unmodifiableList(questions);
    }

    public LocalDateTime getStartedAt() {
        return startedAt;
    }
}
