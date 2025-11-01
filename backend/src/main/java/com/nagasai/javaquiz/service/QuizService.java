package com.nagasai.javaquiz.service;

import com.nagasai.javaquiz.model.Question;
import com.nagasai.javaquiz.repository.QuestionRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class QuizService {
    private final QuestionRepository repo;

    public QuizService(QuestionRepository repo) {
        this.repo = repo;
    }

    public List<Question> getAllQuestions() {
        return repo.findAll();
    }
}
