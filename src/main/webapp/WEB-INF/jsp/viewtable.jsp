<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<div class="container mt-4">
    <h3 class="text-center mb-4 text-white">👨‍🎓 Student List</h3>

    <div class="d-flex justify-content-end mb-3">
        <button type="button" class="btn btn-warning" onclick="backToAdmin()">🔙 Back</button>
    </div>

    <table class="table table-hover table-dark rounded">
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Age</th>
                <th>Gender</th>
                <th>DOB</th>
                <th>Address</th>
                <th>AadharNo</th>
                <th>PanNum</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="student" items="${students}">
                <tr>
                    <td>${student.id}</td>
                    <td>${student.name}</td>
                    <td>${student.age}</td>
                    <td>${student.gender}</td>
                    <td>${student.dob}</td>
                    <td>${student.address}</td>
                    <td>${student.aadharNo}</td>
                    <td>${student.panNum}</td>
                    <td>${student.status}</td>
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
