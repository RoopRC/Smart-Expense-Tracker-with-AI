
<%@ page contentType="text/html;charset=UTF-8" %>

<%
String question = (String) session.getAttribute("securityQuestion");

if (session.getAttribute("resetEmail") == null || question == null) {
    response.sendRedirect("forgot-password.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Security Verification - Expense Tracker</title>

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
    margin-bottom: 10px;
}

p {
    color: #777;
    line-height: 1.6;
}

.question {
    background: #eaf1ff;
    padding: 18px;
    border-radius: 10px;
    margin: 25px 0;
    color: #203b5b;
    font-weight: bold;
}

input {
    width: 100%;
    padding: 16px;
    border: 1px solid #9bb9eb;
    border-radius: 10px;
    font-size: 16px;
    margin-bottom: 20px;
}

button {
    width: 100%;
    padding: 16px;
    border: none;
    background: #0750bb;
    color: white;
    font-size: 17px;
    font-weight: bold;
    border-radius: 10px;
    cursor: pointer;
}

button:hover {
    background: #003d99;
}

.back {
    display: inline-block;
    margin-top: 25px;
    color: #0875e8;
    text-decoration: none;
    font-weight: bold;
}

.error {
    color: #d00000;
    margin: 12px 0;
}
</style>
</head>

<body>

<div class="container">

    <div class="logo">
        EXPENSE<span>TRACKER</span>
    </div>

    <div class="lock">🔐</div>

    <h1>Security Verification</h1>

    <p>Answer your registered security question to reset your password.</p>

    <div class="question">
        <%= question %>
    </div>

    <% if ("wrong".equals(request.getParameter("error"))) { %>
        <div class="error">Incorrect answer. Please try again.</div>
    <% } %>

    <% if ("empty".equals(request.getParameter("error"))) { %>
        <div class="error">Please enter your answer.</div>
    <% } %>

    <form action="<%= request.getContextPath() %>/verify-security-answer"
          method="post">

        <input type="text"
               name="answer"
               placeholder="Enter your answer"
               required>

        <button type="submit">Verify Answer</button>

    </form>

    <a class="back" href="forgot-password.jsp">
        ← Back
    </a>

</div>

</body>
</html>
