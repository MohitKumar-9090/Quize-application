package com.smartquizmaster.service;

import com.smartquizmaster.model.Difficulty;
import com.smartquizmaster.model.Question;

import java.util.List;

public interface QuestionBank {
    List<Question> findQuestions(String categoryId, Difficulty difficulty);
    List<Question> search(String keyword);
    void save(Question question);
    void delete(String questionId);
}
