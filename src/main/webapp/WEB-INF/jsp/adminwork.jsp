<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<style>
    body {
        background: url('https://media.istockphoto.com/id/1176497914/vector/abstract-blue-background.jpg?s=612x612&w=0&k=20&c=upkqgNmY6Fhe_uVikC_vFEOjbwUmMxqQPlQ95H1pV7w=')
                    no-repeat center center fixed;
        background-size: cover;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        color: #fff;
        min-height: 100vh;
    }

    .dashboard-container {
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 50px 0;
    }

    .card-header {
        background: rgba(0,0,0,0.6);
        color: #fff;
        font-size: 1.6rem;
        font-weight: bold;
        border-radius: 15px 15px 0 0;
        text-align: center;
        padding: 18px;
        text-shadow: 1px 1px 4px rgba(0,0,0,0.6);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .logout-btn {
        font-size: 0.9rem;
        padding: 6px 12px;
    }

    .card-option {
        border-radius: 20px;
        padding: 25px 15px;
        cursor: pointer;
        transition: transform 0.3s, box-shadow 0.3s, background 0.3s;
        color: #fff;
        box-shadow: 0 8px 15px rgba(0,0,0,0.2);
    }

    .card-option img {
        width: 80px;
        height: 80px;
        margin-bottom: 12px;
    }

    .card-option h5 {
        font-weight: bold;
    }

    .card-option:hover {
        transform: translateY(-8px);
        box-shadow: 0 12px 25px rgba(0,0,0,0.4);
    }

    /* Different colors for each card */
    .add-student {
        background: linear-gradient(135deg, #FF6B6B, #FFD93D);
    }

    .view-student {
        background: linear-gradient(135deg, #6A82FB, #FC5C7D);
    }

    .add-question {
        background: linear-gradient(135deg, #43C6AC, #191654);
    }

    .view-score {
        background: linear-gradient(135deg, #F7971E, #FFD200);
    }

    /* Responsive adjustments */
    @media (max-width: 768px) {
        .card-option img {
            width: 60px;
            height: 60px;
        }
        .card-option h5 {
            font-size: 1rem;
        }
    }
</style>
</head>
<body>
<div id="mainpage" class="dashboard-container">
    <div class="container">
        <div class="card shadow-lg rounded-4">
            <div class="card-header">
                📋 Admin Dashboard
                <button type="button" class="btn btn-sm btn-light text-dark logout-btn" onclick="backtologin()">
                    Logout
                </button>
            </div>
            <div class="card-body">
                <div class="row g-4 text-center">

                    <!-- Add Student -->
                    <div class="col-md-6">
                        <div class="card-option add-student" onclick="adduserurl()">
                            <img src="https://img.icons8.com/ios-filled/100/ffffff/student-registration.png" alt="Add Student">
                            <h5>➕ Add Student</h5>
                        </div>
                    </div>

                    <!-- View Student -->
                    <div class="col-md-6">
                        <div class="card-option view-student" onclick="viewtable()">
                            <img src="https://img.icons8.com/ios-filled/100/ffffff/student-male.png" alt="View Student">
                            <h5>👨‍🎓 View / Edit Student</h5>
                        </div>
                    </div>

                    <!-- Add Question -->
                    <div class="col-md-6">
                        <div class="card-option add-question" onclick="addquestion()">
                            <img src="https://img.icons8.com/ios-filled/100/ffffff/quiz.png" alt="Add Question">
                            <h5>❓ Add Question</h5>
                        </div>
                    </div>

                    <!-- View Score -->
                    <div class="col-md-6">
                        <div class="card-option view-score" onclick="scoretable()">
                            <img src="https://img.icons8.com/ios-filled/100/ffffff/bar-chart.png" alt="View Score">
                            <h5>📊 View Score</h5>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
function adduserurl() {
    $.ajax({
        url:"adduserurl",
        method:"POST",
        success:function(response) {
            $('#mainpage').html($(response));
        }
    });
}

function addquestion() {
    $.ajax({
        url:"addquestionurl",
        method:"POST",
        success:function(response) {
            $('#mainpage').html($(response));
        }
    });
}

function viewtable() {
    $.ajax({
        url:"viewstudent",
        method:"GET",
        success:function(response) {
            $('#mainpage').html($(response));
        }
    });
}

function scoretable() {
    $.ajax({
        url:"scorestudent",
        method:"GET",
        success:function(response) {
            $('#mainpage').html($(response));
        }
    });
}

// ✅ Logout function (full page redirect)
function backtologin() {
    window.location.href = "backtohome";
}
</script>
</body>
</html>
