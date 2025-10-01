<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Question</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
  body {
    margin: 0;
    min-height: 100vh;
    background: linear-gradient(-45deg, #ff9a9e, #fad0c4, #a1c4fd, #c2e9fb);
    background-size: 400% 400%;
    animation: gradientBG 12s ease infinite;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
  }

  @keyframes gradientBG {
    0% {background-position: 0% 50%;}
    50% {background-position: 100% 50%;}
    100% {background-position: 0% 50%;}
  }

  .card {
    background: rgba(255, 255, 255, 0.2);
    backdrop-filter: blur(18px);
    border-radius: 20px;
    box-shadow: 0 15px 40px rgba(0, 0, 0, 0.25);
    border: 1px solid rgba(255, 255, 255, 0.3);
    max-width: 800px;
    width: 100%;
  }

  .card-header {
    background: linear-gradient(90deg, #ff6a00, #ee0979);
    border-radius: 20px 20px 0 0;
    color: white;
    font-size: 1.6rem;
    font-weight: bold;
    text-align: center;
    padding: 15px;
    text-shadow: 1px 1px 5px rgba(0,0,0,0.4);
  }

  .form-label { font-weight: 600; color: #333; }
  .form-control, .form-select {
    border-radius: 12px;
    border: 2px solid transparent;
    transition: all 0.3s;
  }
  .form-control:focus, .form-select:focus {
    border-color: #ff6a00;
    box-shadow: 0 0 12px rgba(238, 9, 121, 0.5);
  }

  .btn-gradient {
    background: linear-gradient(90deg, #ff6a00, #ee0979);
    border: none;
    border-radius: 12px;
    font-weight: bold;
    padding: 12px;
    font-size: 1.1rem;
    color: white;
    transition: all 0.3s ease;
    margin-top: 10px;
  }
  .btn-gradient:hover {
    transform: scale(1.05);
    box-shadow: 0 8px 20px rgba(0,0,0,0.4);
  }

  .btn-back {
    background: #555;
    color: white;
    border-radius: 12px;
    padding: 12px;
    font-weight: bold;
    margin-top: 10px;
  }
  .btn-back:hover {
    background: #333;
  }
</style>
</head>
<body>
<div class="container">
  <div class="row justify-content-center">
    <div class="col-md-12">
      <div class="card">
        <div class="card-header">
          ➕ Add New Question
        </div>
        <div class="card-body p-4">

          <!-- Question Text -->
          <div class="mb-3">
            <label for="questionText" class="form-label">Question</label>
            <textarea class="form-control" id="questionText" name="questionText" rows="2" required></textarea>
          </div>

          <!-- Options -->
          <div class="mb-3">
            <label class="form-label">Options</label>
            <input type="text" class="form-control mb-2" id="optionA" placeholder="Option A" required>
            <input type="text" class="form-control mb-2" id="optionB" placeholder="Option B" required>
            <input type="text" class="form-control mb-2" id="optionC" placeholder="Option C" required>
            <input type="text" class="form-control mb-2" id="optionD" placeholder="Option D" required>
          </div>

          <!-- Correct Answer -->
          <div class="mb-3">
            <label for="correctAnswer" class="form-label">Correct Answer</label>
            <select class="form-select" id="correctAnswer" required>
              <option value="" disabled selected>Select Correct Answer</option>
              <option value="A">Option A</option>
              <option value="B">Option B</option>
              <option value="C">Option C</option>
              <option value="D">Option D</option>
            </select>
          </div>

          <!-- Buttons -->
          <div class="d-flex justify-content-between">
            <button type="button" class="btn btn-gradient" onclick="saveQuestion()">💾 Save Question</button>
            <button type="button" class="btn btn-back" onclick="backToAdmin()">🔙 Back</button>
          </div>

        </div>
      </div>
    </div>
  </div>
</div>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
function saveQuestion() {
  let questionText = $("#questionText").val();
  let optionA = $("#optionA").val();
  let optionB = $("#optionB").val();
  let optionC = $("#optionC").val();
  let optionD = $("#optionD").val();
  let correctAnswer = $("#correctAnswer").val();

  $.ajax({
    url: "savequestion",
    method: "POST",
    data: {
      questionText: questionText,
      optionA: optionA,
      optionB: optionB,
      optionC: optionC,
      optionD: optionD,
      correctAnswer: correctAnswer
    },
    success: function(response) {
      alert("✅ Question saved successfully!");
      $("#questionText").val("");
      $("#optionA").val("");
      $("#optionB").val("");
      $("#optionC").val("");
      $("#optionD").val("");
      $("#correctAnswer").val("");
    }
  });
}

// Back button to admin dashboard
function backToAdmin() {
    $.ajax({
        url: "adminworkurl",
        method: "GET",
        success: function(response) {
            $('#mainpage').html($(response));
        },
        error: function() {
            alert("Cannot load Admin Dashboard!");
        }
    });
}
</script>
</body>
</html>
