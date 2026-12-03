<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    String userName = (String) session.getAttribute("userName");
    if (userName == null || userName.trim().isEmpty()) {
        userName = "there";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AI Expense Assistant | ExpenseTracker</title>
<style>
    * { box-sizing: border-box; }
    body {
        margin: 0;
        min-height: 100vh;
        padding: 34px 20px;
        display: flex;
        align-items: center;
        justify-content: center;
        background: #f2f5ff;
        color: #263653;
        font-family: Arial, Helvetica, sans-serif;
    }
    .assistant-shell {
        width: min(100%, 946px);
        min-height: 790px;
        display: grid;
        grid-template-columns: 55% 45%;
        overflow: hidden;
        background: #fff;
        border-radius: 20px;
        box-shadow: 0 12px 35px rgba(28, 55, 105, .10);
    }
    .chat-side {
        min-width: 0;
        padding: 40px 38px 30px;
        display: flex;
        flex-direction: column;
        background: #fff;
    }
    .brand {
        margin: 0 0 30px;
        color: #1b6bd6;
        font-size: 20px;
        font-weight: 800;
        letter-spacing: .2px;
    }
    .brand span { color: #263653; }
    h1 {
        margin: 0 0 8px;
        color: #263653;
        font-size: 30px;
        line-height: 1.2;
    }
    .subtitle {
        margin: 0 0 22px;
        color: #7c8492;
        font-size: 14px;
        line-height: 1.5;
    }
    .chat-window {
        flex: 1;
        min-height: 410px;
        max-height: 490px;
        overflow-y: auto;
        padding: 18px 15px;
        border: 1px solid #e6eaf2;
        border-radius: 12px;
        background: #f7f9fd;
        display: flex;
        flex-direction: column;
        gap: 14px;
        scroll-behavior: smooth;
    }
    .message {
        max-width: 90%;
        padding: 13px 15px;
        border-radius: 12px;
        font-size: 14px;
        line-height: 1.55;
        white-space: pre-wrap;
        overflow-wrap: anywhere;
    }
    .bot-message {
        align-self: flex-start;
        color: #303b50;
        background: #eaf0fb;
        border-bottom-left-radius: 4px;
    }
    .user-message {
        align-self: flex-end;
        color: #fff;
        background: #1769d2;
        border-bottom-right-radius: 4px;
    }
    .suggestion {
        margin: 14px 0 12px;
        color: #737d8e;
        font-size: 12px;
        line-height: 1.5;
    }
    .input-row {
        display: flex;
        gap: 10px;
        align-items: stretch;
    }
    #messageInput {
        flex: 1;
        min-width: 0;
        height: 48px;
        padding: 0 14px;
        border: 1px solid #dfe5ef;
        border-radius: 9px;
        outline: none;
        background: #f1f4fa;
        color: #263653;
        font: inherit;
        font-size: 14px;
        transition: border-color .2s, box-shadow .2s;
    }
    #messageInput:focus {
        border-color: #1769d2;
        box-shadow: 0 0 0 3px rgba(23,105,210,.10);
        background: #fff;
    }
    #sendButton {
        min-width: 88px;
        border: 0;
        border-radius: 9px;
        padding: 0 18px;
        background: #0968d7;
        color: #fff;
        font-size: 14px;
        font-weight: 700;
        cursor: pointer;
        transition: background .2s, transform .2s;
    }
    #sendButton:hover { background: #0758b8; }
    #sendButton:active { transform: translateY(1px); }
    #sendButton:disabled { opacity: .65; cursor: not-allowed; }
    .back-link {
        display: inline-block;
        margin-top: 19px;
        color: #1769d2;
        font-size: 13px;
        font-weight: 700;
        text-decoration: none;
    }
    .back-link:hover { text-decoration: underline; }
    .promo-side {
        padding: 55px 42px;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        text-align: center;
        color: #fff;
        background: linear-gradient(150deg, #1269d7 0%, #0649a8 100%);
    }
    .promo-icon {
        width: 190px;
        height: 180px;
        margin-bottom: 28px;
        display: grid;
        place-items: center;
        border-radius: 22px;
        background: rgba(255,255,255,.12);
        font-size: 88px;
    }
    .promo-side h2 {
        max-width: 320px;
        margin: 0 0 16px;
        font-size: 28px;
        line-height: 1.25;
    }
    .promo-intro {
        max-width: 330px;
        margin: 0 0 36px;
        color: rgba(255,255,255,.92);
        font-size: 14px;
        line-height: 1.7;
    }
    .feature { margin: 0 0 22px; }
    .feature strong {
        display: block;
        margin-bottom: 7px;
        font-size: 15px;
    }
    .feature span {
        color: rgba(255,255,255,.9);
        font-size: 13px;
        line-height: 1.5;
    }
    .typing { opacity: .75; font-style: italic; }
    @media (max-width: 760px) {
        body { padding: 16px 12px; align-items: flex-start; }
        .assistant-shell { grid-template-columns: 1fr; min-height: auto; }
        .chat-side { padding: 28px 22px 24px; }
        .chat-window { min-height: 390px; max-height: 52vh; }
        .promo-side { padding: 38px 24px; }
        .promo-icon { width: 130px; height: 120px; font-size: 62px; margin-bottom: 20px; }
        .promo-side h2 { font-size: 24px; }
        .promo-intro { margin-bottom: 24px; }
        .feature { margin-bottom: 16px; }
    }
    @media (max-width: 420px) {
        .input-row { gap: 7px; }
        #sendButton { min-width: 70px; padding: 0 12px; }
        h1 { font-size: 26px; }
    }
</style>
</head>
<body>
<div class="assistant-shell">
    <main class="chat-side">
        <div class="brand">EXPENSE<span>TRACKER</span></div>
        <h1>AI Expense Assistant</h1>
        <p class="subtitle">Your personal assistant for smarter budgeting and saving.</p>

        <section class="chat-window" id="chatWindow" aria-live="polite">
            <div class="message bot-message">Hello <%= userName.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;") %>! I'm your AI Expense Assistant.

Ask me about budgeting, reducing expenses, saving money, or building better financial habits.</div>
        </section>

        <p class="suggestion">Try: “How can I save more money each month?”</p>
        <form class="input-row" id="chatForm">
            <input id="messageInput" type="text" placeholder="Ask your question..." maxlength="1000" autocomplete="off" required>
            <button id="sendButton" type="submit">Send</button>
        </form>
        <a class="back-link" href="${pageContext.request.contextPath}/dashboard.jsp">← Back to Dashboard</a>
    </main>

    <aside class="promo-side">
        <div class="promo-icon" aria-hidden="true">🤖</div>
        <h2>Take Control of Your Money!</h2>
        <p class="promo-intro">Get helpful guidance, make confident financial decisions, and build better money habits.</p>
        <div class="feature">
            <strong>Manage Expenses</strong>
            <span>Understand your spending and find ways to cut costs.</span>
        </div>
        <div class="feature">
            <strong>Plan Your Budget</strong>
            <span>Create a practical plan for your monthly income.</span>
        </div>
        <div class="feature">
            <strong>Save More</strong>
            <span>Discover simple ways to grow your savings.</span>
        </div>
    </aside>
</div>

<script>
(function () {
    const contextPath = '${pageContext.request.contextPath}';
    const chatWindow = document.getElementById('chatWindow');
    const form = document.getElementById('chatForm');
    const input = document.getElementById('messageInput');
    const sendButton = document.getElementById('sendButton');

    function addMessage(text, className) {
        const message = document.createElement('div');
        message.className = 'message ' + className;
        message.textContent = text;
        chatWindow.appendChild(message);
        chatWindow.scrollTop = chatWindow.scrollHeight;
        return message;
    }

    form.addEventListener('submit', async function (event) {
        event.preventDefault();
        const message = input.value.trim();
        if (!message || sendButton.disabled) return;

        addMessage(message, 'user-message');
        input.value = '';
        sendButton.disabled = true;
        sendButton.textContent = '...';
        const typing = addMessage('Thinking...', 'bot-message typing');

        try {
            const response = await fetch(contextPath + '/ai-chat', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ message: message })
            });

            const data = await response.json();
            typing.remove();

            if (!response.ok || data.error) {
                addMessage(data.error || 'Sorry, the AI assistant is temporarily unavailable. Please try again later.', 'bot-message');
            } else {
                addMessage(data.reply || 'I could not generate a response. Please try again.', 'bot-message');
            }
        } catch (error) {
            typing.remove();
            addMessage('Unable to connect to the server. Please check your connection and try again.', 'bot-message');
            console.error('AI chat request failed:', error);
        } finally {
            sendButton.disabled = false;
            sendButton.textContent = 'Send';
            input.focus();
        }
    });
})();
</script>
</body>
</html>
