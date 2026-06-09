package com.smartquizmaster.model;

import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;

public class MatchQuestion extends Question {
    private final Map<String, String> expectedPairs;

    public MatchQuestion(
            String id,
            String categoryId,
            String topic,
            String text,
            Difficulty difficulty,
            Map<String, String> expectedPairs,
            String explanation,
            String learningTip
    ) {
        super(id, categoryId, topic, text, difficulty, QuestionType.MATCH_FOLLOWING, 15, explanation, learningTip);
        this.expectedPairs = new LinkedHashMap<>(expectedPairs);
    }

    @Override
    public boolean evaluate(String answer) {
        String expected = expectedPairs.toString();
        return sameAnswer(expected, answer);
    }

    public Map<String, String> getExpectedPairs() {
        return Collections.unmodifiableMap(expectedPairs);
    }
}
