<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Registration</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        margin: 0;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: linear-gradient(-45deg, #ff9a9e, #fad0c4, #a1c4fd, #c2e9fb);
        background-size: 400% 400%;
        animation: gradientBG 12s ease infinite;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    @keyframes gradientBG {
        0% {background-position: 0% 50%;}
        50% {background-position: 100% 50%;}
        100% {background-position: 0% 50%;}
    }

    .register-card {
        background: rgba(255, 255, 255, 0.2);
        backdrop-filter: blur(15px);
        border-radius: 20px;
        box-shadow: 0 12px 30px rgba(0,0,0,0.3);
        padding: 35px;
        color: #333;
        max-width: 900px;
        width: 100%;
    }

    .register-header {
        background: linear-gradient(90deg, #ff6a00, #ee0979);
        border-radius: 15px;
        color: white;
        padding: 15px;
        text-align: center;
        font-size: 1.8rem;
        font-weight: bold;
        text-shadow: 1px 1px 5px rgba(0,0,0,0.4);
        margin-bottom: 20px;
    }

    .form-label { font-weight: 600; color: #333; }
    .form-control, .form-select, textarea {
        border-radius: 12px;
        border: 2px solid transparent;
        transition: all 0.3s;
    }
    .form-control:focus, .form-select:focus, textarea:focus {
        border-color: #ff6a00;
        box-shadow: 0 0 12px rgba(238, 9, 121, 0.5);
    }

    .btn-gradient {
        background: linear-gradient(90deg, #ff6a00, #ee0979);
        border: none;
        border-radius: 12px;
        font-weight: bold;
        padding: 14px;
        font-size: 1.2rem;
        color: white;
        transition: all 0.3s ease;
        margin-top: 10px;
    }
    .btn-gradient:hover {
        transform: scale(1.05);
        box-shadow: 0 8px 25px rgba(0,0,0,0.4);
    }

    .btn-back {
        background: #555;
        color: white;
        border-radius: 12px;
        padding: 12px 20px;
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
      <div class="register-card">
        <div class="register-header">
          📝 Student Registration
        </div>
        <div class="card-body mt-3">
          <div class="row g-3">
            <!-- Name -->
            <div class="col-md-8">
              <label for="name" class="form-label">Full Name</label>
              <input type="text" class="form-control" id="name" placeholder="Enter full name" required>
            </div>

            <!-- Age -->
            <div class="col-md-4">
              <label for="age" class="form-label">Age</label>
              <input type="number" class="form-control" id="age" placeholder="Age" required>
            </div>

            <!-- Gender -->
            <div class="col-md-6">
              <label class="form-label">Gender</label><br>
              <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="gender" id="male" value="Male">
                <label class="form-check-label" for="male">Male</label>
              </div>
              <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="gender" id="female" value="Female">
                <label class="form-check-label" for="female">Female</label>
              </div>
              <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="gender" id="other" value="Other">
                <label class="form-check-label" for="other">Other</label>
              </div>
            </div>

            <!-- DOB -->
            <div class="col-md-6">
              <label for="dob" class="form-label">Date of Birth</label>
              <input type="date" class="form-control" id="dob" required>
            </div>

            <!-- Address -->
            <div class="col-12">
              <label for="address" class="form-label">Address</label>
              <textarea class="form-control" id="address" rows="2" placeholder="Enter address"></textarea>
            </div>

            <!-- Aadhaar -->
            <div class="col-md-6">
              <label for="aadhaar" class="form-label">Aadhaar Number</label>
              <input type="text" class="form-control" id="aadhaar" maxlength="12" placeholder="12-digit Aadhaar">
            </div>

            <!-- PAN -->
            <div class="col-md-6">
              <label for="pan" class="form-label">PAN Number</label>
              <input type="text" class="form-control" id="pan" maxlength="10" placeholder="ABCDE1234F">
            </div>

            <!-- Status -->
            <div class="col-md-6">
              <label for="status" class="form-label">Status</label>
              <select class="form-select" id="status">
                <option value="" disabled selected>Select status</option>
                <option value="Active">Active</option>
                <option value="Non Active">Non Active</option>
              </select>
            </div>

            <!-- Password -->
            <div class="col-md-6">
              <label for="password" class="form-label">Password</label>
              <input type="password" class="form-control" id="password" placeholder="Enter password">
            </div>
          </div>

          <!-- Buttons -->
          <div class="d-flex justify-content-between mt-4">
            <button type="button" onclick="savetodb()" class="btn btn-gradient">💾 Register Student</button>
            <button type="button" onclick="backToAdmin()" class="btn btn-back">🔙 Back</button>
          </div>

        </div>
      </div>
    </div>
  </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>
function savetodb() {
  let name = $("#name").val();
  let age = $("#age").val();
  let selectedGender = $('input[name="gender"]:checked').val();
  let dob = $("#dob").val();
  let address = $("#address").val();
  let aadhaar = $("#aadhaar").val();
  let pan = $("#pan").val();
  let status = $("#status").val();
  let password = $("#password").val();

  $.ajax({
    url: "savestudenttodb",
    method: "POST",
    data: {
      name: name,
      age: age,
      selectedGender: selectedGender,
      dob: dob,
      address: address,
      aadhaar: aadhaar,
      pan: pan,
      status: status,
      password: password
    },
    success: function(response) {
      alert("Student registered successfully ✅");
      $('#mainpage').html($(response));
    },
    error: function(xhr, status, error) {
      alert("Error saving student: " + xhr.responseText);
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
