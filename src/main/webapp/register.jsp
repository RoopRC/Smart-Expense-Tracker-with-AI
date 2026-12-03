
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Create Account | ExpenseTracker</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: #f3f6fc;
    padding: 25px;
}

.container {
    width: 100%;
    max-width: 1000px;
    min-height: 650px;
    display: flex;
    background: white;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 15px 45px rgba(0, 50, 120, 0.12);
}

/* LEFT REGISTRATION PANEL */

.left-panel {
    width: 55%;
    padding: 45px 55px;
    background: white;
}

.logo {
    font-size: 21px;
    font-weight: bold;
    color: #0863dc;
    margin-bottom: 30px;
}

.logo span {
    color: #172b4d;
}

h1 {
    font-size: 32px;
    color: #172b4d;
    margin-bottom: 10px;
}

.subtitle {
    color: #777;
    margin-bottom: 25px;
    font-size: 14px;
}

.form-group {
    margin-bottom: 16px;
}

label {
    display: block;
    font-size: 14px;
    font-weight: bold;
    color: #26364f;
    margin-bottom: 8px;
}

input,
select {
    width: 100%;
    height: 47px;
    padding: 12px 14px;
    border: 1px solid #dce3ed;
    border-radius: 9px;
    background: #f0f4fc;
    font-size: 14px;
    outline: none;
    transition: 0.2s;
}

input:focus,
select:focus {
    border-color: #0863dc;
    background: white;
    box-shadow: 0 0 0 3px rgba(8, 99, 220, 0.08);
}

.password-wrapper {
    position: relative;
}

.password-wrapper input {
    padding-right: 70px;
}

.toggle-password {
    position: absolute;
    right: 12px;
    top: 50%;
    transform: translateY(-50%);
    border: none;
    background: transparent;
    color: #0863dc;
    font-size: 12px;
    font-weight: bold;
    cursor: pointer;
}

.register-btn {
    width: 100%;
    height: 48px;
    border: none;
    border-radius: 9px;
    background: #0863dc;
    color: white;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    margin-top: 8px;
    transition: 0.2s;
}

.register-btn:hover {
    background: #034db5;
}

.login-link {
    text-align: center;
    margin-top: 20px;
    font-size: 14px;
    color: #777;
}

.login-link a {
    color: #0863dc;
    text-decoration: none;
    font-weight: bold;
}

.login-link a:hover {
    text-decoration: underline;
}

.error-message {
    padding: 12px;
    background: #fff0f0;
    border: 1px solid #ffcaca;
    color: #c62828;
    border-radius: 8px;
    font-size: 13px;
    margin-bottom: 18px;
}

.success-message {
    padding: 12px;
    background: #eaf8ee;
    border: 1px solid #bce5c7;
    color: #247a3d;
    border-radius: 8px;
    font-size: 13px;
    margin-bottom: 18px;
}

/* RIGHT BLUE PANEL */

.right-panel {
    width: 45%;
    background: linear-gradient(145deg, #0863dc, #0646a5);
    color: white;
    padding: 55px 40px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    text-align: center;
}

.right-panel h2 {
    font-size: 30px;
    margin-bottom: 15px;
}

.right-panel > p {
    font-size: 15px;
    line-height: 1.7;
    opacity: 0.92;
    margin-bottom: 30px;
}

/* Decorative illustration */

.illustration {
    width: 240px;
    height: 190px;
    border-radius: 20px;
    background: rgba(255,255,255,0.12);
    display: flex;
    justify-content: center;
    align-items: center;
    margin-bottom: 30px;
}

.wallet {
    width: 155px;
    height: 105px;
    background: white;
    border-radius: 15px;
    position: relative;
    transform: rotate(-5deg);
    box-shadow: 0 12px 25px rgba(0,0,0,0.15);
}

.wallet::before {
    content: "";
    position: absolute;
    width: 65px;
    height: 35px;
    background: #dceaff;
    top: 18px;
    left: 18px;
    border-radius: 6px;
}

.wallet::after {
    content: "";
    position: absolute;
    width: 70px;
    height: 30px;
    background: #0863dc;
    right: -10px;
    top: 45px;
    border-radius: 7px;
}

.wallet-circle {
    position: absolute;
    width: 9px;
    height: 9px;
    background: white;
    border-radius: 50%;
    top: 56px;
    right: 12px;
    z-index: 2;
}

.feature {
    margin-top: 15px;
    font-size: 14px;
    line-height: 1.6;
}

.feature strong {
    display: block;
    font-size: 16px;
    margin-bottom: 3px;
}

/* MOBILE */

@media (max-width: 800px) {
    body {
        padding: 12px;
    }

    .container {
        max-width: 500px;
    }

    .right-panel {
        display: none;
    }

    .left-panel {
        width: 100%;
        padding: 35px 25px;
    }
}
</style>
</head>

<body>

<div class="container">

    <!-- LEFT PANEL -->
    <div class="left-panel">

        <div class="logo">
            EXPENSE<span>TRACKER</span>
        </div>

        <h1>Create Account</h1>

        <p class="subtitle">
            Start managing your money smarter today.
        </p>

        <!-- ERROR MESSAGES -->

        <%
            String error = request.getParameter("error");
        %>

        <% if ("empty".equals(error)) { %>
            <div class="error-message">
                Please fill in all fields.
            </div>
        <% } else if ("password".equals(error)) { %>
            <div class="error-message">
                Passwords do not match.
            </div>
        <% } else if ("weak".equals(error)) { %>
            <div class="error-message">
                Password must contain at least 8 characters.
            </div>
        <% } else if ("exists".equals(error)) { %>
            <div class="error-message">
                This email is already registered.
            </div>
        <% } else if ("answer".equals(error)) { %>
            <div class="error-message">
                Please enter a valid security answer.
            </div>
        <% } else if ("failed".equals(error)) { %>
            <div class="error-message">
                Registration failed. Please try again.
            </div>
        <% } %>

        <!-- REGISTRATION FORM -->

        <form action="${pageContext.request.contextPath}/register"
              method="post">

            <!-- FULL NAME -->

            <div class="form-group">
                <label for="fullName">Full Name</label>

                <input type="text"
                       id="fullName"
                       name="fullName"
                       placeholder="Enter your full name"
                       required>
            </div>

            <!-- EMAIL -->

            <div class="form-group">
                <label for="email">Email Address</label>

                <input type="email"
                       id="email"
                       name="email"
                       placeholder="Enter your email"
                       required>
            </div>

            <!-- SECURITY QUESTION -->

            <div class="form-group">
                <label for="securityQuestion">
                    Security Question
                </label>

                <select id="securityQuestion"
                        name="securityQuestion"
                        required>

                    <option value="">
                        Select a security question
                    </option>

                    <option value="What is your childhood nickname?">
                        What is your childhood nickname?
                    </option>

                    <option value="What is the name of your first school?">
                        What is the name of your first school?
                    </option>

                    <option value="What is your favorite food?">
                        What is your favorite food?
                    </option>

                    <option value="What city were you born in?">
                        What city were you born in?
                    </option>

                </select>
            </div>

            <!-- SECURITY ANSWER -->

            <div class="form-group">
                <label for="securityAnswer">
                    Security Answer
                </label>

                <input type="text"
                       id="securityAnswer"
                       name="securityAnswer"
                       placeholder="Enter your answer"
                       required>
            </div>

            <!-- PASSWORD -->

            <div class="form-group">
                <label for="password">Password</label>

                <div class="password-wrapper">

                    <input type="password"
                           id="password"
                           name="password"
                           placeholder="Create a password"
                           minlength="8"
                           required>

                    <button type="button"
                            class="toggle-password"
                            onclick="togglePassword('password', this)">
                        Show
                    </button>

                </div>
            </div>

            <!-- CONFIRM PASSWORD -->

            <div class="form-group">
                <label for="confirmPassword">
                    Confirm Password
                </label>

                <div class="password-wrapper">

                    <input type="password"
                           id="confirmPassword"
                           name="confirmPassword"
                           placeholder="Confirm your password"
                           minlength="8"
                           required>

                    <button type="button"
                            class="toggle-password"
                            onclick="togglePassword('confirmPassword', this)">
                        Show
                    </button>

                </div>
            </div>

            <!-- SUBMIT -->

            <button type="submit" class="register-btn">
                Create Account
            </button>

        </form>

        <!-- LOGIN LINK -->

        <div class="login-link">
            Already have an account?
            <a href="${pageContext.request.contextPath}/index.jsp">
                Login
            </a>
        </div>

    </div>

    <!-- RIGHT BLUE PANEL -->

    <div class="right-panel">

        <div class="illustration">
            <div class="wallet">
                <div class="wallet-circle"></div>
            </div>
        </div>

        <h2>Take Control of Your Money!</h2>

        <p>
            Track your expenses, manage your budget,
            and build better financial habits.
        </p>

        <div class="feature">
            <strong>Track Expenses</strong>
            Know where your money goes.
        </div>

        <div class="feature">
            <strong>Set Budgets</strong>
            Plan your spending wisely.
        </div>

        <div class="feature">
            <strong>Save More</strong>
            Build a better financial future.
        </div>

    </div>

</div>

<script>
function togglePassword(inputId, button) {

    const input = document.getElementById(inputId);

    if (input.type === "password") {
        input.type = "text";
        button.textContent = "Hide";
    } else {
        input.type = "password";
        button.textContent = "Show";
    }
}
</script>

</body>
</html>
