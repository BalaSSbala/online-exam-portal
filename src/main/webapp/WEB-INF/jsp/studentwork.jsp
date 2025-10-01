<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Exam</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<style>
body {
    background: url("https://img.freepik.com/premium-photo/businessman-working-digital-tablet-modern-workplace-business-technology-concept_53419-145.jpg") no-repeat center center fixed;
    background-size: cover;
    font-family: 'Poppins', sans-serif;
}

.overlay {
    position: fixed;
    top: 0; left: 0;
    width: 100%; height: 100%;
    background: rgba(0,0,0,0.6);
    z-index: -1;
}

.exam-card {
    background: rgba(255, 255, 255, 0.1);
    backdrop-filter: blur(12px);
    border-radius: 20px;
    box-shadow: 0 8px 30px rgba(0,0,0,0.4);
    color: #fff;
}

.card-header {
    background: linear-gradient(135deg, #007bff, #00c6ff);
    border-radius: 20px 20px 0 0 !important;
    font-size: 1.5rem;
    font-weight: 700;
    text-shadow: 1px 1px 2px rgba(0,0,0,0.5);
}

.form-check-label {
    color: #f1f1f1;
    font-weight: 500;
}

.btn-success {
    background: linear-gradient(135deg, #28a745, #00d084);
    border: none;
    border-radius: 12px;
    padding: 12px;
    font-size: 1.1rem;
    font-weight: 600;
    transition: all 0.3s ease-in-out;
}

.btn-success:hover {
    background: linear-gradient(135deg, #1e7e34, #00a86b);
    transform: translateY(-2px);
    box-shadow: 0 4px 15px rgba(0,255,150,0.5);
}

.btn-warning {
    border-radius: 12px;
    font-weight: 600;
    padding: 10px 20px;
    margin-bottom: 15px;
}
</style>
</head>
<body>
<div>
<div class="overlay"></div>

<div class="container mt-5">
    <div class="card exam-card rounded-4">
        <div class="card-header text-white text-center">Exam</div>
        <div class="card-body" id="examDiv">

            <div class="d-flex justify-content-end">
                <button type="button" class="btn btn-warning" onclick="backToHome()">🔙 Back</button>
            </div>

            <input type="hidden" value="${userid}" id="userid">
            <h5 class="mb-4">Welcome Student: <span class="text-warning">${userid}</span></h5>

            <c:forEach var="q" items="${questions}" varStatus="status">
                <div class="mb-4">
                    <p><strong>Q${status.index + 1}: ${q.questionText}</strong></p>

                    <div class="form-check">
                        <input class="form-check-input" type="radio" name="answer${q.id}" value="A" required>
                        <label class="form-check-label">A. ${q.optionA}</label>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="radio" name="answer${q.id}" value="B">
                        <label class="form-check-label">B. ${q.optionB}</label>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="radio" name="answer${q.id}" value="C">
                        <label class="form-check-label">C. ${q.optionC}</label>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="radio" name="answer${q.id}" value="D">
                        <label class="form-check-label">D. ${q.optionD}</label>
                    </div>
                </div>
            </c:forEach>

            <button type="button" class="btn btn-success w-100" onclick="submitExam()">Submit Exam</button>
        </div>
    </div>
</div>
</div>

<script>
function submitExam() {
    var data = {};

    // collect checked answers
    $("#examDiv input[type=radio]:checked").each(function() {
        var name = $(this).attr("name");
        var value = $(this).val();
        data[name] = value;
    });
    data["studentId"] = $("#userid").val();

    $.ajax({
        url: "submiturl",
        method: "POST",
        data: data,
        success: function(response) {
            alert("Exam submitted successfully!");
            $('body').html($(response));
        }
    });
}

function backToHome() {
    $.ajax({
        url: "backtohome",
        method: "GET",
        success: function(response) {
            $('body').html($(response));
        },
        error: function() {
            alert("Cannot go back to home!");
        }
    });
}
</script>

</body>
</html>
