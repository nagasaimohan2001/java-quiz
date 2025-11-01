// Replace this URL after deploying backend on Render
const backendURL = "https://java-quiz-backend.onrender.com/api/quiz/questions";

async function loadQuiz() {
  try {
    const res = await fetch(backendURL);
    const questions = await res.json();

    const quizDiv = document.getElementById("quiz");
    quizDiv.innerHTML = questions.map((q, i) => `
      <div class="question-block">
        <p>${i + 1}. ${q.question}</p>
        <label><input type="radio" name="q${i}" value="${q.optionA}">${q.optionA}</label><br>
        <label><input type="radio" name="q${i}" value="${q.optionB}">${q.optionB}</label><br>
        <label><input type="radio" name="q${i}" value="${q.optionC}">${q.optionC}</label><br>
        <label><input type="radio" name="q${i}" value="${q.optionD}">${q.optionD}</label><br>
      </div>
    `).join('');

    document.getElementById("submit").onclick = () => {
      let score = 0;
      questions.forEach((q, i) => {
        const selected = document.querySelector(`input[name="q${i}"]:checked`);
        if (selected && selected.value === q.correctAnswer) score++;
      });
      document.getElementById("result").innerText = `You scored ${score}/${questions.length}`;
    };
  } catch (err) {
    document.getElementById("quiz").innerHTML = "<p>Failed to load quiz questions. Check your backend URL.</p>";
  }
}

loadQuiz();
