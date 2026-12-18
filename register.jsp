<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Create Account - Digital Warranty System</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
      rel="stylesheet">

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    min-height: 100vh;
    font-family: "Segoe UI", Arial, sans-serif;
    background: #eaf6ff;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 25px;
}

/* Background */

.bg-circle-one {
    position: fixed;
    width: 350px;
    height: 350px;
    border-radius: 50%;
    background: #d6f0ff;
    top: -120px;
    left: -100px;
    z-index: -1;
}

.bg-circle-two {
    position: fixed;
    width: 400px;
    height: 400px;
    border-radius: 50%;
    background: #dff5ff;
    right: -150px;
    bottom: -160px;
    z-index: -1;
}

/* Main */

.register-container {
    width: 980px;
    max-width: 100%;
    background: white;
    border-radius: 24px;
    overflow: hidden;
    display: flex;
    box-shadow: 0 15px 45px rgba(70,145,180,.15);
}

/* Left */

.left-section {
    width: 40%;
    background: linear-gradient(145deg, #c3eafa, #e1f6ff);
    padding: 50px 40px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.icon-box {
    width: 75px;
    height: 75px;
    background: rgba(255,255,255,.75);
    border-radius: 20px;
    display: flex;
    align-items: center;
    justify-content: center;
    color: #4398c1;
    font-size: 34px;
    margin-bottom: 25px;
}

.left-section h1 {
    color: #185a7d;
    font-size: 30px;
    font-weight: 700;
    margin-bottom: 12px;
}

.left-section p {
    color: #587989;
    font-size: 14px;
    line-height: 1.7;
}

.feature {
    display: flex;
    gap: 10px;
    align-items: center;
    color: #426d80;
    font-size: 13px;
    margin-top: 16px;
}

.feature i {
    color: #4ba0c8;
}

/* Right */

.right-section {
    width: 60%;
    padding: 42px 50px;
}

.title {
    color: #214b63;
    font-size: 27px;
    font-weight: 700;
}

.subtitle {
    color: #8b9da7;
    font-size: 13px;
    margin-bottom: 25px;
}

/* Form */

.form-label {
    color: #526b78;
    font-size: 13px;
    font-weight: 600;
    margin-bottom: 6px;
}

.input-group {
    margin-bottom: 15px;
}

.input-group-text {
    background: #f0f9ff;
    border: 1px solid #d5edf8;
    color: #5b9bc0;
}

.form-control {
    height: 45px;
    border: 1px solid #d5edf8;
    font-size: 13px;
    box-shadow: none !important;
}

.form-control:focus {
    border-color: #8acbea;
}

.form-control::placeholder {
    color: #a8b7be;
}

/* Button */

.register-btn {
    width: 100%;
    height: 47px;
    border: none;
    border-radius: 10px;
    background: #75bfe2;
    color: white;
    font-size: 14px;
    font-weight: 600;
    margin-top: 8px;
    box-shadow: 0 7px 18px rgba(92,170,207,.20);
    transition: .2s;
}

.register-btn:hover {
    background: #5eafd5;
    transform: translateY(-1px);
}

/* Login */

.login-link {
    text-align: center;
    color: #8b9da7;
    font-size: 13px;
    margin-top: 20px;
}

.login-link a {
    color: #3c91bd;
    text-decoration: none;
    font-weight: 700;
}

.login-link a:hover {
    text-decoration: underline;
}

/* Mobile */

@media(max-width: 750px) {

    .register-container {
        flex-direction: column;
    }

    .left-section,
    .right-section {
        width: 100%;
    }

    .left-section {
        padding: 35px;
    }

    .right-section {
        padding: 35px;
    }

}

</style>

</head>

<body>

<div class="bg-circle-one"></div>
<div class="bg-circle-two"></div>


<div class="register-container">


    <!-- LEFT -->

    <div class="left-section">

        <div class="icon-box">
            <i class="bi bi-person-plus"></i>
        </div>

        <h1>Create Account</h1>

        <p>
            Create your Digital Warranty account and manage
            your products, warranties, services and claims
            from one secure platform.
        </p>

        <div class="feature">
            <i class="bi bi-check-circle-fill"></i>
            Easy product registration
        </div>

        <div class="feature">
            <i class="bi bi-check-circle-fill"></i>
            Warranty tracking
        </div>

        <div class="feature">
            <i class="bi bi-check-circle-fill"></i>
            Service request management
        </div>

        <div class="feature">
            <i class="bi bi-check-circle-fill"></i>
            Secure account access
        </div>

    </div>


    <!-- RIGHT -->

    <div class="right-section">

        <div class="title">
            Register Now
        </div>

        <div class="subtitle">
            Enter your details to create your customer account
        </div>


        <form action="${pageContext.request.contextPath}/register"
              method="post">


            <!-- FULL NAME -->

            <label class="form-label">
                Full Name
            </label>

            <div class="input-group">

                <span class="input-group-text">
                    <i class="bi bi-person"></i>
                </span>

                <input type="text"
                       name="fullName"
                       class="form-control"
                       placeholder="Enter your full name"
                       required>

            </div>


            <!-- USERNAME -->

            <label class="form-label">
                Username
            </label>

            <div class="input-group">

                <span class="input-group-text">
                    <i class="bi bi-person-badge"></i>
                </span>

                <input type="text"
                       name="username"
                       class="form-control"
                       placeholder="Choose a username"
                       required>

            </div>


            <!-- EMAIL -->

            <label class="form-label">
                Email Address
            </label>

            <div class="input-group">

                <span class="input-group-text">
                    <i class="bi bi-envelope"></i>
                </span>

                <input type="email"
                       name="email"
                       class="form-control"
                       placeholder="Enter your email address"
                       required>

            </div>


            <!-- PASSWORD -->

            <label class="form-label">
                Password
            </label>

            <div class="input-group">

                <span class="input-group-text">
                    <i class="bi bi-lock"></i>
                </span>

                <input type="password"
                       name="password"
                       class="form-control"
                       placeholder="Create a password"
                       required>

            </div>


            <!-- CONFIRM PASSWORD -->

            <label class="form-label">
                Confirm Password
            </label>

            <div class="input-group">

                <span class="input-group-text">
                    <i class="bi bi-shield-lock"></i>
                </span>

                <input type="password"
                       name="confirmPassword"
                       class="form-control"
                       placeholder="Confirm your password"
                       required>

            </div>


            <!-- BUTTON -->

            <button type="submit" class="register-btn">

                <i class="bi bi-person-plus-fill me-2"></i>

                Create Account

            </button>

        </form>


        <div class="login-link">

            Already have an account?

            <a href="login.jsp">
                Sign In
            </a>

        </div>

    </div>

</div>

</body>
</html>