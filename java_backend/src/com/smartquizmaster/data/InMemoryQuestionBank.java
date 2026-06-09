package com.smartquizmaster.data;

import com.smartquizmaster.model.Difficulty;
import com.smartquizmaster.model.McqQuestion;
import com.smartquizmaster.model.Question;
import com.smartquizmaster.model.TrueFalseQuestion;
import com.smartquizmaster.service.QuestionBank;

import java.util.ArrayList;
import java.util.List;

public class InMemoryQuestionBank implements QuestionBank {
    private final List<Question> questions = new ArrayList<>();

    public InMemoryQuestionBank() {
        save(new McqQuestion(
                "j1",
                "java",
                "Encapsulation",
                "Which OOP concept hides internal state?",
                Difficulty.EASY,
                List.of("Encapsulation", "Recursion", "Compilation", "Serialization"),
                "Encapsulation",
                "Encapsulation protects fields and exposes controlled methods.",
                "Keep fields private and validate changes through methods."
        ));
        save(new TrueFalseQuestion(
                "j2",
                "java",
                "Inheritance",
                "Java supports multiple inheritance through classes.",
                Difficulty.EASY,
                "False",
                "Java classes support single inheritance; interfaces cover multiple contracts.",
                "Use interfaces for multiple capability types."
        ));
    }

    @Override
    public List<Question> findQuestions(String categoryId, Difficulty difficulty) {
        return questions.stream()
                .filter(question -> question.getCategoryId().equals(categoryId))
                .filter(question -> question.getDifficulty() == difficulty)
                .collect(java.util.stream.Collectors.toCollection(ArrayList::new));
    }

    @Override
    public List<Question> search(String keyword) {
        String normalized = keyword.toLowerCase();
        return questions.stream()
                .filter(question -> question.getText().toLowerCase().contains(normalized)
                        || question.getTopic().toLowerCase().contains(normalized))
                .toList();
    }

    @Override
    public void save(Question question) {
        delete(question.getId());
        questions.add(question);
    }

    @Override
    public void delete(String questionId) {
        questions.removeIf(question -> question.getId().equals(questionId));
    }
}
