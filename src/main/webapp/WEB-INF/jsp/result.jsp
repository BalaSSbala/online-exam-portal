<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Exam Result</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div>
<div id="mainp">
<div class="container mt-5">
    <div class="card shadow-lg rounded-4">
        <div class="card-header bg-success text-white text-center fs-5 fw-bold">Exam Result</div>
        <div class="card-body text-center">

            <h4>Student Name: <strong>${student.name}</strong></h4>
            <h5>Total Questions: <strong>${total}</strong></h5>
            <h5>Score Obtained: <strong>${score}</strong></h5>
            <h5>Percentage: <strong>${percentage}%</strong></h5>

            <div class="mt-4">
                 <button type="button" class="btn btn-back" onclick="backToAdmin()">🔙 Back</button>
    
            </div>

        </div>
    </div>
</div>
</div>
</div>
<script>
function backToAdmin() {
    window.location.href = "backtohome"; // instead of using AJAX
}



</script>
</body>
</html>
