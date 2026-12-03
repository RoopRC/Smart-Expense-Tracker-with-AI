
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
<title>Set Security Question</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<style>
* {
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    margin: 0;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg,#0754bd,#3284e8);
    padding: 20px;
}

.card {
    width: 100%;
    max-width: 470px;
    background: white;
    padding: 40px;
    border-radius: 20px;
    box-shadow: 0 12px 35px rgba(0,0,0,.2);
}

h2 {
    color: #203c5c;
    text-align: center;
}

p {
    color: #777;
    text-align: center;
    line-height: 1.5;
}

label {
    display: block;
    margin: 17px 0 8px;
    font-weight: bold;
    color: #26364f;
}

input, select {
    width: 100%;
    padding: 14px;
    border: 1px solid #ccd8e8;
    border-radius: 8px;
    background: #edf3fc;
    font-size: 15px;
}

button {
    width: 100%;
    margin-top: 25px;
    padding: 15px;
    border: none;
    border-radius: 8px;
    background: #0754bd;
    color: white;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    background: #034399;
}

.error {
    color: #c62828;
    text-align: center;
    margin: 15px 0;
}

.success {
    color: green;
    text-align: center;
    margin: 15px 0;
}

a {
    display: block;
    text-align: center;
    margin-top: 22px;
    color: #0863dc;
    text-decoration: none;
    font-weight: bold;
}
</style>
</head>

<body>

<div class="card">

    <h2>EXPENSE TRACKER</h2>

    <h2>Set Security Question</h2>

    <p>
        Verify your existing account and save a
        security question for password recovery.
    </p>

    <% if ("1".equals(request.getParameter("success"))) { %>

        <div class="success">
            Security details saved successfully!
            You can now use Forgot Password.
        </div>

    <% } %>

    <% if ("invalid".equals(request.getParameter("error"))) { %>

        <div class="error">
            Incorrect email or current password.
        </div>

    <% } else if ("empty".equals(request.getParameter("error"))) { %>

        <div class="error">
            Please fill in all fields.
        </div>

    <% } else if ("failed".equals(request.getParameter("error"))) { %>

        <div class="error">
            Unable to save details. Please try again.
        </div>

    <% } %>

    <form action="${pageContext.request.contextPath}/set-security"
          method="post">

        <label>Email Address</label>

        <input type="email"
               name="email"
               placeholder="Registered email"
               required>

        <label>Current Password</label>

        <input type="password"
               name="password"
               placeholder="Enter current password"
               required>

        <label>Security Question</label>

        <select name="securityQuestion" required>

            <option value="">Select your question</option>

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

        <label>Security Answer</label>

        <input type="text"
               name="securityAnswer"
               placeholder="Enter your answer"
               required>

        <button type="submit">
            Save Security Details
        </button>

    </form>

    <a href="${pageContext.request.contextPath}/index.jsp">
        Back to Login
    </a>

</div>

</body>
</html>
