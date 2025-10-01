<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Exam Portal - User Login</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
  body {
    background: url("https://img.freepik.com/premium-photo/ai-generative-image-back-school-background_87742-30609.jpg") no-repeat center center fixed;
    background-size: cover;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: 'Poppins', sans-serif;
  }

  .login-card {
    background: rgba(0, 0, 0, 0.55); /* semi-dark for contrast */
    backdrop-filter: blur(10px);
    border-radius: 20px;
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.5);
    padding: 2rem;
    width: 400px;
    color: #fff;
    animation: fadeIn 1.2s ease-in-out;
  }

  .login-header {
    font-size: 2rem;
    font-weight: 700;
    text-align: center;
    margin-bottom: 1.5rem;
    color: #ffd700; /* Golden yellow exam theme */
    text-shadow: 2px 2px 6px rgba(0,0,0,0.8);
  }

  .form-label {
    color: #f1f1f1;
    font-weight: 500;
  }

  .form-control {
    background: rgba(255, 255, 255, 0.2);
    border: none;
    border-radius: 10px;
    color: #fff;
  }

  .form-control::placeholder {
    color: rgba(255, 255, 255, 0.7);
  }

  .btn-login {
    background: linear-gradient(135deg, #ff512f, #dd2476);
    border: none;
    border-radius: 12px;
    padding: 12px;
    font-weight: 600;
    font-size: 1.1rem;
    color: white;
    transition: all 0.3s ease-in-out;
  }

  .btn-login:hover {
    background: linear-gradient(135deg, #e2330b, #a81457);
    transform: translateY(-3px);
    box-shadow: 0 6px 20px rgba(221, 36, 118, 0.6);
  }

  .extra-links {
    margin-top: 1.2rem;
    text-align: center;
  }

  .extra-links a {
    color: #00d4ff;
    font-weight: 500;
    text-decoration: none;
    transition: color 0.3s;
  }

  .extra-links a:hover {
    color: #fff;
  }

  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(-20px); }
    to { opacity: 1; transform: translateY(0); }
  }
</style>
</head>
<body>
<div>
<div id="mainpage">
  <div class="login-card">
    <div class="login-header">
      Online Exam Portal <br> User Login
    </div>
    <div class="card-body">
      <!-- Username -->
      <div class="mb-3">
        <label for="username" class="form-label">Username</label>
        <input type="text" class="form-control" id="username" name="username" placeholder="Enter username" required>
      </div>

      <!-- Password -->
      <div class="mb-3">
        <label for="password" class="form-label">Password</label>
        <input type="password" class="form-control" id="password" name="password" placeholder="Enter password" required>
      </div>

      <!-- Submit -->
      <div class="d-grid">
        <button type="button" onclick="submitting()" class="btn btn-login">Login</button>
      </div>

   
    </div>
  </div>
</div>
</div>
<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>
function submitting() {
  let username = $("#username").val();
  let password = $("#password").val();

  $.ajax({
    url: "loginurl",
    method: "POST",
    data: "username=" + username + "&password=" + password,
    success: function(response) {
      alert("Login successful");
      $('#mainpage').html(jQuery(response));
    },
    error: function() {
      alert("Login failed. Please try again.");
    }
  });
}
</script>
</body>
</html>
