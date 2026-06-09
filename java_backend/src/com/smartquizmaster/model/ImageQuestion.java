package com.smartquizmaster.model;

import java.util.List;

public class ImageQuestion extends OptionQuestion {
    private final String imageUrlOrDescription;

    public ImageQuestion(
            String id,
            String categoryId,
            String topic,
            String text,
            Difficulty difficulty,
            List<String> options,
            String correctAnswer,
            String imageUrlOrDescription,
            String explanation,
            String learningTip
    ) {
        super(id, categoryId, topic, text, difficulty, QuestionType.IMAGE_BASED, 15, explanation, learningTip, options, correctAnswer);
        this.imageUrlOrDescription = imageUrlOrDescription;
    }

    public String getImageUrlOrDescription() {
        return imageUrlOrDescription;
    }
}
