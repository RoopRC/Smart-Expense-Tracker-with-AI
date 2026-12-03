
<%@ page contentType="text/html;charset=UTF-8" %>
<%
String securityQuestion = (String) request.getAttribute("securityQuestion");
String email = (String) request.getAttribute("email");

boolean showSecurityQuestion =
        securityQuestion != null && !securityQuestion.trim().isEmpty();
%>
<!DOCTYPE html>
<html>
<head>
<title>Forgot Password - Expense Tracker</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #0052cc, #337fe5);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.container {
    background: white;
    width: 480px;
    max-width: 94%;
    padding: 40px;
    border-radius: 20px;
    text-align: center;
    box-shadow: 0 10px 30px rgba(0,0,0,.2);
}

.logo {
    font-size: 28px;
    font-weight: bold;
    color: #203b5b;
}

.logo span {
    color: #0875e8;
}

.lock {
    font-size: 48px;
    margin-top: 35px;
}

h1 {
    color: #203b5b;
}

p {
    color: #777;
    line-height: 1.6;
}

label {
    display: block;
    text-align: left;
    font-weight: bold;
    color: #34445b;
    margin: 25px 0 10px;
}

input {
    width: 100%;
    padding: 16px;
    background: #eaf1ff;
    border: 1px solid #9bb9eb;
    border-radius: 10px;
    font-size: 16px;
}

button {
    width: 100%;
    padding: 16px;
    margin-top: 22px;
    background: #0750bb;
    color: white;
    border: none;
    border-radius: 10px;
    font-size: 17px;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    background: #003d99;
}

.back {
    display: inline-block;
    margin-top: 28px;
    color: #0875e8;
    text-decoration: none;
    font-weight: bold;
}

.error {
    color: red;
    margin-top: 15px;
}

.question {
    background: #eaf1ff;
    padding: 15px;
    border-radius: 10px;
    color: #203b5b;
    margin-top: 20px;
    font-weight: bold;
    text-align: left;
}

@media(max-width: 500px) {
    .container {
        padding: 25px;
    }
}
</style>
</head>

<body>

<div class="container">

    <div class="logo">
        EXPENSE<span>TRACKER</span>
    </div>

    <div class="lock">🔐</div>

    <h1>Forgot Password?</h1>

    <p>
        Don't worry! Reset your password using your
        registered email address and security question.
    </p>

    <% if ("failed".equals(request.getParameter("error"))) { %>
        <div class="error">
            Account not found or security details are unavailable.
        </div>
    <% } %>

    <% if ("empty".equals(request.getParameter("error"))) { %>
        <div class="error">
            Please enter your registered email address.
        </div>
    <% } %>

    <% if ("wrong".equals(request.getParameter("error"))) { %>
        <div class="error">
            Incorrect security answer. Please try again.
        </div>
    <% } %>

    <% if ("password".equals(request.getParameter("error"))) { %>
        <div class="error">
            Passwords do not match or password is too short.
        </div>
    <% } %>

    <% if (!showSecurityQuestion) { %>

        <!-- STEP 1: ENTER EMAIL -->

      <form action="${pageContext.request.contextPath}/forgot-password"
      method="post">

    <label>Registered Email Address</label>

    <input type="email"
           name="email"
           placeholder="Enter your registered email"
           required>

    <button type="submit">Find My Account</button>

</form>

    <% } else { %>

        <!-- STEP 2: ANSWER SECURITY QUESTION AND RESET PASSWORD -->

        <div class="question">
            Security Question:
            <br><br>
            <%= securityQuestion %>
        </div>

        <form action="<%= request.getContextPath() %>/reset-password"
              method="post">

            <input type="hidden"
                   name="email"
                   value="<%= email %>">

            <label>Your Security Answer</label>

            <input type="text"
                   name="securityAnswer"
                   placeholder="Enter your security answer"
                   required>

            <label>New Password</label>

            <input type="password"
                   name="newPassword"
                   placeholder="Enter new password"
                   minlength="8"
                   required>

            <label>Confirm New Password</label>

            <input type="password"
                   name="confirmPassword"
                   placeholder="Confirm new password"
                   minlength="8"
                   required>

            <button type="submit">
                Reset Password
            </button>

        </form>

    <% } %>

    <a href="<%= request.getContextPath() %>/index.jsp"
       class="back">
        ← Back to Login
    </a>

</div>

</body>
</html>
