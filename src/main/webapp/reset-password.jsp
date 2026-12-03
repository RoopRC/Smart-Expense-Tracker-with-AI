
<%@ page contentType="text/html;charset=UTF-8" %>

<%
if (session.getAttribute("resetAuthorized") == null ||
    !Boolean.TRUE.equals(session.getAttribute("resetAuthorized"))) {

    response.sendRedirect("forgot-password.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Reset Password - Expense Tracker</title>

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
}

p {
    color: #777;
}

input {
    width: 100%;
    padding: 16px;
    margin: 12px 0;
    border: 1px solid #9bb9eb;
    border-radius: 10px;
    font-size: 16px;
}

button {
    width: 100%;
    padding: 16px;
    background: #0750bb;
    color: white;
    border: none;
    border-radius: 10px;
    font-size: 17px;
    font-weight: bold;
    cursor: pointer;
    margin-top: 15px;
}

button:hover {
    background: #003d99;
}

.error {
    color: red;
    margin: 12px;
}
</style>
</head>

<body>

<div class="container">

    <div class="logo">EXPENSE<span>TRACKER</span></div>

    <div class="lock">🔑</div>

    <h1>Reset Password</h1>

    <p>Create your new password below.</p>

    <% if ("mismatch".equals(request.getParameter("error"))) { %>
        <div class="error">Passwords do not match.</div>
    <% } %>

    <% if ("invalid".equals(request.getParameter("error"))) { %>
        <div class="error">Password must contain at least 8 characters.</div>
    <% } %>

    <form action="<%= request.getContextPath() %>/reset-password"
          method="post">

        <input type="password"
               name="password"
               placeholder="Enter new password"
               minlength="8"
               required>

        <input type="password"
               name="confirmPassword"
               placeholder="Confirm new password"
               minlength="8"
               required>

        <button type="submit">Update Password</button>

    </form>

</div>

</body>
</html>
