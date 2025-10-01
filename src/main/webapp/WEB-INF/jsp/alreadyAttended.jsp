<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Already Attended</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<style>
    body {
        /* Gradient background */
        background: linear-gradient(135deg, #74ebd5 0%, #ACB6E5 100%);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }
    .card-custom {
        background: #fff;
        border-radius: 20px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        padding: 40px;
        max-width: 600px;
        width: 100%;
        text-align: center;
        animation: fadeIn 1.2s ease-in-out;
    }
    h2 {
        color: #2c3e50;
        font-weight: 700;
    }
    p {
        font-size: 18px;
        color: #555;
    }
    .score-box {
        background: #f1f1f1;
        border-radius: 12px;
        padding: 15px;
        margin-top: 20px;
    }
    .score-box strong {
        color: #27ae60;
        font-size: 20px;
    }
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(30px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
<div>
<div class="scoreid">
<div class="card-custom">
    <h2>Hi, ${student.name} 👋</h2>
    <p class="mt-3">You have already attended the test.</p>

    <div class="score-box">
        <p>Your Score: <strong>${score}</strong></p>
        <p>Percentage: <strong>${percentage}%</strong></p>
    </div>

    <div class="mt-4">
        <button type="button" class="btn btn-primary" onclick="backtologin()">Go to Home</button>
    </div>
</div>
</div>
</div>
<script>
    function backtologin() {
alert("open")
        $.ajax({
            url: "backtohome",   // Controller URL
            method: "GET",
            success: function(response) {
                alert("success")
                // Replace whole page with response (index.jsp or home)
                $('body').html($(response));

            },
            error: function() {
                alert("Something went wrong! Try again.");
            }
        });
    }
</script>

</body>
</html>
