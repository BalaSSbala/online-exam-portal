<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Scores</title>

<!-- Bootstrap CSS for styling -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-4">
    <h2 class="text-center mb-4">📊 Student Scores</h2>

    <div class="d-flex justify-content-end mb-3">
        <button type="button" class="btn btn-warning" onclick="backToAdmin()">🔙 Back</button>
    </div>
    
    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>Student ID</th>
                <th>Name</th>
                <th>Score</th>
                <th>Total</th>
                <th>Percentage</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="marks" items="${marksList}">
                <tr>
                    <td>${marks.student.id}</td>
                    <td>${marks.student.name}</td>
                    <td>${marks.score}</td>
                    <td>${marks.total}</td>
                    <td>${marks.percentage}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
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
