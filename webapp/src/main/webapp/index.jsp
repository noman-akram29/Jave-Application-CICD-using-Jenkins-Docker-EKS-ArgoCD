<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Register | Virtual TechBox</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f4f7fc;
        margin: 0;
        padding: 0;
    }

    .container {
        width: 420px;
        background: #ffffff;
        padding: 25px 30px;
        margin: 40px auto;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    h1 {
        text-align: center;
        color: #333;
    }

    label {
        display: block;
        font-weight: bold;
        margin-top: 15px;
        margin-bottom: 5px;
        color: #444;
    }

    input[type=text], 
    input[type=password] {
        width: 100%;
        padding: 12px;
        border: 1px solid #ccc;
        border-radius: 8px;
        margin-bottom: 5px;
        font-size: 16px;
        transition: 0.2s;
    }

    input:focus {
        border-color: #0066ff;
        box-shadow: 0 0 5px rgba(0,102,255,0.3);
    }

    .registerbtn {
        width: 100%;
        background-color: #0066ff;
        color: white;
        padding: 14px;
        margin-top: 20px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-size: 18px;
        transition: 0.3s;
    }

    .registerbtn:hover {
        background-color: #004bcc;
    }

    .signin {
        text-align: center;
        margin-top: 20px;
        font-size: 15px;
    }

    .signin a {
        color: #0066ff;
        text-decoration: none;
        font-weight: bold;
    }

    .signin a:hover {
        text-decoration: underline;
    }

    .thankyou {
        text-align: center;
        margin-top: 30px;
        color: #444;
    }
</style>
</head>

<body>

<form action="action_page.php">
  <div class="container">
    <h1>Register for DevOps Learning</h1>
    <p style="text-align:center;color:#666;">Virtual TechBox YouTube Channel</p>
    <hr>

    <label for="Name">Full Name</label>
    <input type="text" placeholder="Enter Full Name" name="Name" id="Name" required>

    <label for="mobile">Mobile Number</label>
    <input type="text" placeholder="Enter mobile number" name="mobile" id="mobile" required>

    <label for="email">Email</label>
    <input type="text" placeholder="Enter Email" name="email" id="email" required>

    <label for="psw">Password</label>
    <input type="password" placeholder="Enter Password" name="psw" id="psw" required>

    <label for="psw-repeat">Repeat Password</label>
    <input type="password" placeholder="Repeat Password" name="psw-repeat" id="psw-repeat" required>

    <p style="font-size:14px; color:#777;">
      By creating an account you agree to our <a href="#">Terms & Privacy</a>.
    </p>

    <button type="submit" class="registerbtn">Register</button>
  </div>

  <div class="signin">
    <p>Already have an account? <a href="#">Sign in</a></p>
  </div>

  <div class="thankyou">
    <h2>Thank You</h2>
    <h3>Happy Learning. See You Again!</h3>
  </div>
</form>

</body>
</html>