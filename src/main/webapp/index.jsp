
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ExpenseTracker - Login</title>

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
    background: #f4f7ff;
}

.left-panel {
    width: 50%;
    background: white;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 45px;
}

.login-box {
    width: 100%;
    max-width: 450px;
}

.logo {
    font-size: 35px;
    font-weight: 800;
    color: #15345e;
    margin-bottom: 55px;
}

.logo span {
    color: #0861e9;
}

h1 {
    font-size: 36px;
    color: #111c35;
    margin-bottom: 12px;
}

.subtitle {
    color: #858da0;
    margin-bottom: 35px;
    font-size: 16px;
}

label {
    display: block;
    font-weight: bold;
    margin-bottom: 9px;
    color: #263653;
}

input {
    width: 100%;
    padding: 17px;
    border: 1px solid #dce4f5;
    background: #edf3ff;
    border-radius: 12px;
    margin-bottom: 22px;
    font-size: 16px;
}

input:focus {
    outline: none;
    border-color: #0861e9;
}

.forgot {
    display: block;
    text-align: right;
    margin-top: -8px;
    margin-bottom: 28px;
    text-decoration: none;
    color: #0861e9;
    font-weight: bold;
}

.login-btn {
    width: 100%;
    padding: 17px;
    border: none;
    border-radius: 12px;
    background: #0754d5;
    color: white;
    font-size: 18px;
    font-weight: bold;
    cursor: pointer;
}

.login-btn:hover {
    background: #003da8;
}

.divider {
    display: flex;
    align-items: center;
    gap: 15px;
    margin: 30px 0;
    color: #999;
}

.divider:before,
.divider:after {
    content: "";
    height: 1px;
    background: #ddd;
    flex: 1;
}

.google-btn {
    width: 100%;
    padding: 15px;
    border: 1px solid #ddd;
    background: white;
    border-radius: 10px;
    font-size: 16px;
    cursor: pointer;
}

.signup {
    text-align: center;
    margin-top: 30px;
    color: #888;
}

.signup a {
    color: #0754d5;
    font-weight: bold;
    text-decoration: none;
}

.error, .success {
    padding: 13px;
    border-radius: 9px;
    margin-bottom: 18px;
}

.error {
    color: #b42318;
    background: #ffe8e8;
}

.success {
    color: #18763a;
    background: #e5f8eb;
}

/* BLUE FINANCE PANEL */

.right-panel {
    width: 50%;
    min-height: 100vh;
    background: linear-gradient(145deg, #0645b8, #0875f9);
    color: white;
    padding: 55px 45px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    position: relative;
    overflow: hidden;
}

.right-panel:before {
    content: "";
    position: absolute;
    width: 350px;
    height: 350px;
    border-radius: 50%;
    background: rgba(255,255,255,0.07);
    top: -130px;
    right: -100px;
}

.right-panel:after {
    content: "";
    position: absolute;
    width: 300px;
    height: 300px;
    border-radius: 50%;
    background: rgba(255,255,255,0.06);
    bottom: -140px;
    left: -100px;
}

.hero-content {
    position: relative;
    z-index: 1;
    max-width: 650px;
    margin: auto;
    width: 100%;
}

.hero-content h2 {
    font-size: 43px;
    line-height: 1.2;
    margin-bottom: 18px;
}

.hero-content h2 span {
    color: #70e1ff;
}

.hero-content > p {
    font-size: 17px;
    line-height: 1.7;
    color: #e3edff;
    margin-bottom: 28px;
}

/* FINANCE ILLUSTRATIONS */

.illustrations {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 15px;
    margin: 25px 0 35px;
}

.visual {
    background: rgba(255,255,255,0.14);
    border: 1px solid rgba(255,255,255,0.2);
    border-radius: 20px;
    width: 31%;
    min-height: 125px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    gap: 10px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.12);
}

.visual .emoji {
    font-size: 48px;
}

.visual p {
    font-weight: bold;
    font-size: 14px;
}

/* DASHBOARD PREVIEW */

.dashboard-preview {
    background: white;
    color: #142c52;
    border-radius: 20px;
    padding: 23px;
    box-shadow: 0 15px 35px rgba(0,0,0,0.18);
}

.dashboard-title {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 20px;
    font-size: 17px;
    font-weight: bold;
}

.dashboard-title span {
    color: #0861e9;
}

.stats {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 10px;
}

.stat {
    padding: 15px 8px;
    border-radius: 13px;
    background: #f0f5ff;
    text-align: center;
}

.stat .icon {
    font-size: 25px;
    margin-bottom: 8px;
}

.stat small {
    display: block;
    color: #71809b;
    font-size: 12px;
    margin-bottom: 9px;
}

.stat strong {
    font-size: 17px;
}

.chart-area {
    margin-top: 20px;
    padding: 18px;
    border-radius: 13px;
    background: #f7f9ff;
}

.chart-area h3 {
    font-size: 15px;
    margin-bottom: 15px;
}

.bars {
    height: 105px;
    display: flex;
    align-items: end;
    justify-content: space-around;
    gap: 12px;
    padding: 0 10px;
}

.bar-group {
    height: 100%;
    display: flex;
    align-items: end;
    gap: 4px;
}

.bar {
    width: 12px;
    border-radius: 6px 6px 0 0;
}

.blue { background: #0861e9; }
.green { background: #20c77a; }
.orange { background: #ff9e43; }

.features {
    display: flex;
    justify-content: space-around;
    gap: 12px;
    margin-top: 28px;
    text-align: center;
}

.feature {
    font-size: 14px;
    color: #e9f2ff;
}

.feature div {
    font-size: 28px;
    margin-bottom: 7px;
}

@media(max-width: 850px) {
    body {
        flex-direction: column;
    }

    .left-panel, .right-panel {
        width: 100%;
    }

    .right-panel {
        padding: 50px 25px;
    }

    .hero-content h2 {
        font-size: 34px;
    }
}
</style>
</head>

<body>

<div class="left-panel">
    <div class="login-box">

        <div class="logo">▤ EXPENSE<span>TRACKER</span></div>

        <h1>Welcome Back!</h1>
        <p class="subtitle">
            Enter your email and password to continue
        </p>

        <%
            String error = request.getParameter("error");
            String registered = request.getParameter("registered");
            String reset = request.getParameter("reset");

            if ("success".equals(reset)) {
        %>
            <div class="success">
                Password reset successfully! Please log in with your new password.
            </div>
        <%
            }

            if ("success".equals(registered)) {
        %>
            <div class="success">
                Account created successfully! Please log in.
            </div>
        <%
            }

            if ("empty".equals(error)) {
        %>
            <div class="error">Please enter your email and password.</div>
        <%
            } else if ("invalid".equals(error)) {
        %>
            <div class="error">Invalid email or password.</div>
        <%
            }
        %>

        <form action="${pageContext.request.contextPath}/login" method="post">

            <label>Email Address</label>
            <input type="email" name="email"
                   placeholder="Enter your email" required>

            <label>Password</label>
            <input type="password" name="password"
                   placeholder="Enter your password" required>

<a class="forgot" href="${pageContext.request.contextPath}/forgot-password.jsp">
    Forgot Password?
</a>

            <button type="submit" class="login-btn">
                Login
            </button>

        </form>

        <p class="signup">
            Don't have an account?
            <a href="${pageContext.request.contextPath}/register.jsp">Sign Up</a>
        </p>

    </div>
</div>

<div class="right-panel">

    <div class="hero-content">

        <h2>
            Take Control of Your <span>Money</span>
        </h2>

        <p>
            Track your expenses, manage your budgets,
            monitor your spending and make smarter
            financial decisions.
        </p>

        <div class="illustrations">

            <div class="visual">
                <div class="emoji">👛</div>
                <p>Wallet</p>
            </div>

            <div class="visual">
                <div class="emoji">💰</div>
                <p>Save Money</p>
            </div>

            <div class="visual">
                <div class="emoji">🧾</div>
                <p>Expenses</p>
            </div>

        </div>


        <div class="features">

            <div class="feature">
                <div>📈</div>
                Track Expenses
            </div>

            <div class="feature">
                <div>🛡️</div>
                Set Budgets
            </div>

            <div class="feature">
                <div>🎯</div>
                Save More
            </div>

        </div>

    </div>
</div>

</body>
</html>
