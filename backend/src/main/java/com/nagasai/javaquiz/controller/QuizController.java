package com.nagasai.javaquiz.controller;

import com.nagasai.javaquiz.model.Question;
import com.nagasai.javaquiz.service.QuizService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/quiz")
@CrossOrigin(origins = "*")
public class QuizController {
    private final QuizService service;

    public QuizController(QuizService service) {
        this.service = service;
    }

    @GetMapping("/questions")
    public List<Question> getQuestions() {
        return service.getAllQuestions();
    }
}
