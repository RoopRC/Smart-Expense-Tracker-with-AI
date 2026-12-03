
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExpenseTracker - Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    
      <link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/dashboard.css?v=4">    

    <script src="${pageContext.request.contextPath}/js/settings.js" defer></script>

    <style>
        /* CHART STYLING */

        .line-chart {
            width: 100%;
            height: 220px;
            display: block;
            overflow: visible;
        }

        .line-chart .chart-label {
            fill: #8794b4;
            font-size: 11px;
        }

        .dynamic-chart-empty {
            text-align: center;
            color: #8794b4;
            font-size: 12px;
            padding: 35px 10px;
        }

        .category-content {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 18px;
            min-height: 190px;
        }

        .donut-chart {
            width: 150px;
            height: 150px;
            min-width: 150px;
            border-radius: 50%;
            background: #edf0fa;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: background 0.5s ease;
            cursor: pointer;
        }

        .donut-chart.animated {
            animation: donutAppear 0.9s ease both;
        }

        @keyframes donutAppear {
            from {
                opacity: 0;
                transform: scale(0.65) rotate(-35deg);
            }
            to {
                opacity: 1;
                transform: scale(1) rotate(0);
            }
        }

        .donut-center {
            width: 88px;
            height: 88px;
            background: white;
            border-radius: 50%;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            position: absolute;
            text-align: center;
            padding: 5px;
            box-sizing: border-box;
            pointer-events: none;
        }

        .donut-center strong {
            font-size: 16px;
            color: #172554;
            max-width: 100%;
            overflow-wrap: anywhere;
        }

        .donut-center span {
            font-size: 10px;
            color: #8794b4;
        }

        .category-legend {
            display: flex;
            flex-direction: column;
            gap: 12px;
            max-height: 190px;
            overflow-y: auto;
            min-width: 100px;
        }

        .category-legend div {
            display: flex;
            align-items: center;
            gap: 7px;
            font-size: 12px;
            color: #263657;
            cursor: pointer;
            border-radius: 6px;
            padding: 3px;
            transition: background 0.2s ease;
        }

        .category-legend div:hover,
        .category-legend div.selected {
            background: #edf0fa;
        }

        .category-legend small {
            color: #8794b4;
            margin-left: auto;
            white-space: nowrap;
        }

        .category-color {
            width: 10px;
            height: 10px;
            min-width: 10px;
            border-radius: 50%;
            display: inline-block;
        }

        /* INTERACTIVE CHART DETAILS */

        .chart-details {
            min-height: 42px;
            margin-top: 8px;
            padding: 9px 12px;
            border-radius: 9px;
            background: #f4f6ff;
            color: #263657;
            font-size: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .chart-details strong {
            color: #172554;
        }

        .chart-details .income-value {
            color: #13bd91;
            font-weight: 700;
        }

        .chart-details .expense-value {
            color: #8645f5;
            font-weight: 700;
        }

        /* LINE ANIMATION */

        .chart-line {
            stroke-dasharray: 1000;
            stroke-dashoffset: 1000;
            animation: drawLine 1.5s ease forwards;
        }

        @keyframes drawLine {
            to {
                stroke-dashoffset: 0;
            }
        }

        .chart-point {
            cursor: pointer;
            transition: r 0.2s ease, opacity 0.2s ease;
            outline: none;
        }

        .chart-point:hover,
        .chart-point:focus {
            r: 8;
            stroke: white;
            stroke-width: 3;
        }

        .chart-point.selected {
            r: 9;
            stroke: white;
            stroke-width: 3;
        }

        /* QUICK ACTIONS */

        .quick-actions-section {
            width: 100%;
            margin-top: 20px;
        }

        .quick-actions-section .panel {
            width: 100%;
            box-sizing: border-box;
        }

        .quick-actions-section .quick-action-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            grid-template-rows: 115px;
            gap: 14px;
            align-items: stretch;
        }

        .quick-actions-section .quick-action {
            width: 100%;
            height: 115px;
            min-height: 115px;
            box-sizing: border-box;
        }

        /* RECENT TRANSACTIONS */

        .recent-transactions-section {
            width: 100%;
            margin-top: 20px;
        }

        .recent-transactions-section > .panel {
            width: 100%;
            box-sizing: border-box;
        }

        .recent-transactions-section .transaction-panel {
            width: 100%;
            overflow-x: auto;
        }

        .recent-transactions-section table {
            width: 100%;
        }

        /* WELCOME BANNER - MATCH THE SOFT COLOR STYLE USED ON OTHER PAGES */
        .welcome-banner {
            background: linear-gradient(135deg, #eaf2ff 0%, #f0eaff 55%, #f7edff 100%) !important;
            border: 1px solid #dce6ff;
            border-radius: 18px;
            padding: 24px 28px;
            box-shadow: 0 5px 18px rgba(99, 102, 241, 0.07);
        }

        .welcome-banner h1 {
            color: #27365f;
        }

        .welcome-banner p {
            color: #65749a;
        }

        .welcome-date {
            background: rgba(255, 255, 255, 0.62);
            border: 1px solid rgba(205, 216, 245, 0.85);
            border-radius: 12px;
            padding: 10px 15px;
            color: #53658e;
        }

        /* =====================================
           GLOBAL DARK MODE
           ===================================== */

        body.app-dark {
            background: #111827 !important;
            color: #e5e7eb;
        }

        body.app-dark .dashboard-main {
            background: #111827;
            color: #e5e7eb;
        }

        body.app-dark .topbar,
        body.app-dark .summary-card,
        body.app-dark .panel {
            background: #1f2937;
            color: #e5e7eb;
            border-color: #374151;
        }

        body.app-dark .panel-heading h2,
                body.app-dark .summary-card h2,
        body.app-dark .summary-card h3,
        body.app-dark .budget-promo h2 {
            color: #f3f4f6;
        }

                body.app-dark .summary-card small,
        body.app-dark .panel-select {
            color: #9ca3af;
        }

        body.app-dark .donut-center {
            background: #1f2937;
        }

        body.app-dark .donut-center strong,
        body.app-dark .category-legend div,
        body.app-dark .chart-details,
        body.app-dark .chart-details strong {
            color: #e5e7eb;
        }

        body.app-dark .category-legend div:hover,
        body.app-dark .category-legend div.selected {
            background: #374151;
        }

        body.app-dark .chart-details {
            background: #263449;
        }

        body.app-dark .transaction-panel table {
            color: #e5e7eb;
        }

        body.app-dark .transaction-panel th {
            background: #263449;
            color: #d1d5db;
        }

        body.app-dark .transaction-panel td {
            color: #e5e7eb;
            border-color: #374151;
        }

        body.app-dark .transaction-panel tr:hover {
            background: #263449;
        }

        body.app-dark .search-box {
            background: #374151;
            color: #e5e7eb;
        }

        body.app-dark .topbar-user {
            color: #e5e7eb;
        }

        body.app-dark .view-all {
            color: #c4a7ff;
        }

        /* =====================================
           GLOBAL COMPACT LAYOUT
           ===================================== */

        body.app-compact .panel {
            padding: 15px;
        }

        body.app-compact .summary-card {
            padding: 15px;
        }

        body.app-compact .dashboard-grid {
            gap: 12px;
        }

        body.app-compact .quick-actions-section,
        body.app-compact .recent-transactions-section {
            margin-top: 12px;
        }

        /* RESPONSIVE DESIGN */

        @media(max-width: 900px) {
            .quick-actions-section .quick-action-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
                grid-template-rows: repeat(2, 115px);
            }
        }

        @media(max-width: 600px) {
            .category-content {
                flex-wrap: wrap;
            }

            .quick-actions-section .quick-action-grid {
                grid-template-columns: 1fr;
                grid-template-rows: repeat(4, 100px);
            }

            .quick-actions-section .quick-action {
                height: 100px;
                min-height: 100px;
            }
        }
    
        /* Keep the Dashboard welcome banner's ORIGINAL light colors in both themes. */
        .welcome-banner,
        html.dark-theme .welcome-banner,
        body.app-dark .welcome-banner {
            background: linear-gradient(135deg, #eaf2ff 0%, #f0eaff 55%, #f7edff 100%) !important;
            border: 1px solid #dce6ff !important;
            box-shadow: 0 5px 18px rgba(99, 102, 241, 0.07) !important;
            color: inherit !important;
        }
        .welcome-banner h1,
        html.dark-theme .welcome-banner h1,
        body.app-dark .welcome-banner h1 {
            color: #27365f !important;
        }
        .welcome-banner p,
        html.dark-theme .welcome-banner p,
        body.app-dark .welcome-banner p {
            color: #65749a !important;
        }
        .welcome-banner .welcome-date,
        html.dark-theme .welcome-banner .welcome-date,
        body.app-dark .welcome-banner .welcome-date {
            background: rgba(255, 255, 255, 0.62) !important;
            border: 1px solid rgba(205, 216, 245, 0.85) !important;
            color: #53658e !important;
        }


        /* Dashboard banner: match the Transactions banner in BOTH themes */
        .welcome-banner,
        html.dark-theme .welcome-banner,
        body.app-dark .welcome-banner {
            background: linear-gradient(110deg, #15539a 0%, #3159df 52%, #7927e6 100%) !important;
            border: none !important;
            border-radius: 18px !important;
            box-shadow: none !important;
        }
        .welcome-banner h1,
        html.dark-theme .welcome-banner h1,
        body.app-dark .welcome-banner h1 {
            color: #ffffff !important;
        }
        .welcome-banner p,
        html.dark-theme .welcome-banner p,
        body.app-dark .welcome-banner p {
            color: #ffffff !important;
        }
        .welcome-banner .welcome-date,
        html.dark-theme .welcome-banner .welcome-date,
        body.app-dark .welcome-banner .welcome-date {
            background: rgba(45, 35, 130, 0.48) !important;
            border: none !important;
            border-radius: 999px !important;
            color: #ffffff !important;
        }

        /* FINANCIAL SUMMARY CARDS: four fixed pastel colors in BOTH themes */
        .summary-container .summary-card.income-card,
        html.dark-theme .summary-container .summary-card.income-card,
        body.app-dark .summary-container .summary-card.income-card {
            background: #d5f5ec !important;
            border: 1px solid #b8e9dc !important;
            color: #15233e !important;
        }
        .summary-container .summary-card.expense-card,
        html.dark-theme .summary-container .summary-card.expense-card,
        body.app-dark .summary-container .summary-card.expense-card {
            background: #fbe1eb !important;
            border: 1px solid #f4c6d8 !important;
            color: #15233e !important;
        }
        .summary-container .summary-card.balance-card,
        html.dark-theme .summary-container .summary-card.balance-card,
        body.app-dark .summary-container .summary-card.balance-card {
            background: #e7ddfa !important;
            border: 1px solid #d3c2f4 !important;
            color: #15233e !important;
        }
        .summary-container .summary-card.monthly-card,
        html.dark-theme .summary-container .summary-card.monthly-card,
        body.app-dark .summary-container .summary-card.monthly-card {
            background: #ffedcf !important;
            border: 1px solid #f5d9a7 !important;
            color: #15233e !important;
        }
        .summary-container .summary-card h3,
        .summary-container .summary-card h2,
        html.dark-theme .summary-container .summary-card h3,
        html.dark-theme .summary-container .summary-card h2,
        body.app-dark .summary-container .summary-card h3,
        body.app-dark .summary-container .summary-card h2 {
            color: #15233e !important;
        }
        .summary-container .summary-card small,
        html.dark-theme .summary-container .summary-card small,
        body.app-dark .summary-container .summary-card small {
            color: #536176 !important;
        }
        .summary-container .summary-card .summary-icon {
            filter: none !important;
        }


        /* Dashboard: remove the top search/account row and enlarge welcome banner */
        .welcome-banner {
            width: 100%;
            box-sizing: border-box;
            min-height: 155px;
            padding: 38px 36px !important;
            margin-top: 0 !important;
        }
        .welcome-banner h1 {
            font-size: 38px !important;
            margin-bottom: 8px;
        }
        .welcome-banner p {
            font-size: 17px !important;
        }
        @media (max-width: 600px) {
            .welcome-banner {
                min-height: 125px;
                padding: 26px 20px !important;
            }
            .welcome-banner h1 {
                font-size: 28px !important;
            }
            .welcome-banner p {
                font-size: 14px !important;
            }
        }

</style>
</head>

<body class="dashboard-page">

<aside class="dashboard-sidebar">

    <div class="brand">
        <div class="brand-icon">💳</div>
        <div>
            <div class="brand-name">ExpenseTracker</div>
            <div class="brand-tagline">Track · Plan · Save</div>
        </div>
    </div>

    <nav class="sidebar-menu">
        <a href="${pageContext.request.contextPath}/dashboard" class="active">
            <span>⌂</span><span class="nav-label">Dashboard</span>
        </a>

        <a href="${pageContext.request.contextPath}/transactions">
            <span>⇄</span><span class="nav-label">Transactions</span>
        </a>

        <a href="${pageContext.request.contextPath}/budgets">
            <span>◎</span><span class="nav-label">Budgets</span>
        </a>

        <a href="${pageContext.request.contextPath}/reports">
            <span>▥</span><span class="nav-label">Reports</span>
        </a>
    </nav>

    <div class="sidebar-divider"></div>

    <nav class="sidebar-menu">
        <a href="${pageContext.request.contextPath}/settings.jsp">
            <span>⚙</span><span class="nav-label">Settings</span>
        </a>

        <a href="${pageContext.request.contextPath}/index.jsp">
            <span>⇥</span><span class="nav-label">Logout</span>
        </a>
    </nav>

    <div class="sidebar-promo">
        <div class="promo-illustration">🤖💬</div>
        <h3>AI Expense<br>Assistant</h3>
        <a href="${pageContext.request.contextPath}/ai-assistant.jsp">
            Chat with AI ✨
        </a>
    </div>

</aside>

<main class="dashboard-main">

    <section class="welcome-banner">
        <div>
            <h1>Welcome Back! 👋</h1>
            <p>Here's your financial overview and spending activity</p>
        </div>

        <div class="welcome-date">
            📅 &nbsp; Your Financial Dashboard
        </div>
    </section>

    <!-- FINANCIAL SUMMARY -->

    <section class="summary-container">

        <div class="summary-card income-card">
            <div class="summary-icon">▣</div>
            <div>
                <h3>Total Income</h3>
                <h2>₹ <c:out value="${totalIncome}"/></h2>
                <small>↗ Income received</small>
            </div>
        </div>

        <div class="summary-card expense-card">
            <div class="summary-icon">▤</div>
            <div>
                <h3>Total Expenses</h3>
                <h2>₹ <c:out value="${totalExpenses}"/></h2>
                <small>↗ Expenses recorded</small>
            </div>
        </div>

        <div class="summary-card balance-card">
            <div class="summary-icon">⚖</div>
            <div>
                <h3>Available Balance</h3>
                <h2>₹ <c:out value="${balance}"/></h2>
                <small>✦ Current balance</small>
            </div>
        </div>

        <div class="summary-card monthly-card">
            <div class="summary-icon">▦</div>
            <div>
                <h3>Monthly Expenses</h3>
                <h2>₹ <c:out value="${monthlyExpenses}"/></h2>
                <small>↗ This month's spending</small>
            </div>
        </div>

    </section>

    <!-- CHARTS SECTION -->

    <section class="dashboard-grid">

        <!-- MONTHLY CHART -->

        <div class="panel">

            <div class="panel-heading">
                <h2>📊 Expense Overview</h2>
                <span class="panel-select">Last 6 Months</span>
            </div>

            <div class="panel-body">

                <div class="chart-legend">
                    <span><i class="legend-dot income-dot"></i>Income</span>
                    <span><i class="legend-dot expense-dot"></i>Expenses</span>
                </div>

                <c:choose>

                    <c:when test="${not empty monthlyTrend}">

                        <svg id="monthlyChart"
                             class="line-chart"
                             viewBox="0 0 600 240"
                             preserveAspectRatio="none"
                             role="img"
                             aria-label="Monthly income and expense chart">

                            <g stroke="#edf0fa" stroke-width="1">
                                <line x1="45" y1="20" x2="580" y2="20"/>
                                <line x1="45" y1="65" x2="580" y2="65"/>
                                <line x1="45" y1="110" x2="580" y2="110"/>
                                <line x1="45" y1="155" x2="580" y2="155"/>
                                <line x1="45" y1="200" x2="580" y2="200"/>
                            </g>

                            <g id="monthlyChartLines"></g>
                            <g id="monthlyChartPoints"></g>
                            <g id="monthlyChartLabels" class="chart-label"></g>

                        </svg>

                        <div id="monthlyChartData" style="display:none;">

                            <c:forEach var="m" items="${monthlyTrend}">
                                <div class="month-data"
                                     data-month="<c:out value='${m.month}'/>"
                                     data-income="<c:out value='${m.income}'/>"
                                     data-expenses="<c:out value='${m.expenses}'/>">
                                </div>
                            </c:forEach>

                        </div>

                        <div id="monthlyDetails" class="chart-details" aria-live="polite">
                            Click any chart point to see monthly details.
                        </div>

                    </c:when>

                    <c:otherwise>
                        <div class="dynamic-chart-empty">
                            No monthly transaction data available yet.
                            <br>Add transactions to see your chart.
                        </div>
                    </c:otherwise>

                </c:choose>

            </div>
        </div>

        <!-- CATEGORY DOUGHNUT -->

        <div class="panel">

            <div class="panel-heading">
                <h2>🎁 Category-wise Expenses</h2>
            </div>

            <div class="panel-body">

                <c:choose>

                    <c:when test="${not empty categoryData}">

                        <div class="category-content">

                            <div class="donut-chart" id="categoryDonut">

                                <div class="donut-center">
                                    <strong id="donutAmount">₹</strong>
                                    <span id="donutLabel">Expenses</span>
                                </div>

                            </div>

                            <div class="category-legend" id="categoryLegend">

                                <c:forEach var="category" items="${categoryData}">

                                    <div class="category-legend-item"
                                         data-name="<c:out value='${category.name}'/>"
                                         data-amount="<c:out value='${category.amount}'/>"
                                         data-color="<c:out value='${category.color}'/>">

                                        <i class="category-color"
                                           style="background:<c:out value='${category.color}'/>;">
                                        </i>

                                        <span>
                                            <c:out value="${category.name}"/>
                                        </span>

                                        <small>
                                            ₹<c:out value="${category.amount}"/>
                                        </small>

                                    </div>

                                </c:forEach>

                            </div>

                        </div>

                        <div id="categoryChartData" style="display:none;">

                            <c:forEach var="category" items="${categoryData}">

                                <div class="category-data"
                                     data-name="<c:out value='${category.name}'/>"
                                     data-amount="<c:out value='${category.amount}'/>"
                                     data-color="<c:out value='${category.color}'/>">
                                </div>

                            </c:forEach>

                        </div>

                        <div id="categoryDetails" class="chart-details" aria-live="polite">
                            Click a category segment to see its details.
                        </div>

                    </c:when>

                    <c:otherwise>
                        <div class="dynamic-chart-empty">
                            No expenses recorded this month.
                            <br>Add an expense to see category-wise spending.
                        </div>
                    </c:otherwise>

                </c:choose>

            </div>
        </div>

        <!-- BUDGET PROMOTION -->

        <div class="budget-promo">
            <div class="target-icon">🎯</div>
            <h2>Set Your Budget</h2>
            <p>Plan your monthly budget and stay in control of your spending.</p>

            <a href="${pageContext.request.contextPath}/budgets">
                Set Budget &nbsp; →
            </a>
        </div>

    </section>

    <!-- QUICK ACTIONS -->

    <section class="quick-actions-section">

        <div class="panel">

            <div class="panel-heading">
                <h2>⚡ Quick Actions</h2>
            </div>

            <div class="panel-body">

                <div class="quick-action-grid">

                    <a class="quick-action action-blue"
                       href="${pageContext.request.contextPath}/add-transaction.jsp">
                        <span>⊕</span>
                        Add Transaction
                    </a>

                    <a class="quick-action action-green"
                       href="${pageContext.request.contextPath}/budgets">
                        <span>◎</span>
                        Manage Budgets
                    </a>

                    <a class="quick-action action-purple"
                       href="${pageContext.request.contextPath}/reports">
                        <span>▥</span>
                        View Reports
                    </a>

                    <a class="quick-action action-orange"
                       href="${pageContext.request.contextPath}/transactions">
                        <span>↓</span>
                        View Transactions
                    </a>

                </div>

            </div>

        </div>

    </section>

    <!-- RECENT TRANSACTIONS -->

    <section class="recent-transactions-section">

        <div class="panel">

            <div class="panel-heading">
                <h2>☷ Recent Transactions</h2>

                <a class="view-all"
                   href="${pageContext.request.contextPath}/transactions">
                    View All →
                </a>
            </div>

            <div class="transaction-panel">

                <table>

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Title</th>
                            <th>Amount</th>
                            <th>Type</th>
                            <th>Date</th>
                            <th>Category</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach var="t" items="${transactions}">

                            <tr>
                                <td>#T<c:out value="${t.transactionId}"/></td>
                                <td><c:out value="${t.title}"/></td>
                                <td>₹ <c:out value="${t.amount}"/></td>

                                <td>
                                    <c:choose>
                                        <c:when test="${t.type eq 'INCOME'}">
                                            <span class="type-badge type-income">Income</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="type-badge type-expense">Expense</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td><c:out value="${t.date}"/></td>

                                <td>
                                    <c:out value="${t.category.categoryName}"
                                           default="Others"/>
                                </td>
                            </tr>

                        </c:forEach>

                        <c:if test="${empty transactions}">
                            <tr>
                                <td colspan="6" style="text-align:center;padding:25px;">
                                    No transactions available yet.
                                </td>
                            </tr>
                        </c:if>

                    </tbody>

                </table>

            </div>

        </div>

    </section>

</main>

<script>
document.addEventListener("DOMContentLoaded", function () {

    /* =====================================
       INTERACTIVE MONTHLY LINE CHART
       ===================================== */

    const monthElements = document.querySelectorAll(".month-data");

    if (monthElements.length > 0) {

        const data = Array.from(monthElements).map(function (item) {
            return {
                month: item.dataset.month,
                income: Number(item.dataset.income) || 0,
                expenses: Number(item.dataset.expenses) || 0
            };
        });

        const svgNS = "http://www.w3.org/2000/svg";

        const linesGroup = document.getElementById("monthlyChartLines");
        const pointsGroup = document.getElementById("monthlyChartPoints");
        const labelsGroup = document.getElementById("monthlyChartLabels");
        const details = document.getElementById("monthlyDetails");

        const left = 50;
        const right = 570;
        const top = 25;
        const bottom = 195;

        const maxValue = Math.max(
            1,
            ...data.map(d => Math.max(d.income, d.expenses))
        );

        function getX(index) {
            if (data.length === 1) {
                return (left + right) / 2;
            }
            return left + index * (right - left) / (data.length - 1);
        }

        function getY(value) {
            return bottom - (value / maxValue) * (bottom - top);
        }

        function createSVGElement(name, attributes) {
            const element = document.createElementNS(svgNS, name);

            Object.keys(attributes).forEach(function (key) {
                element.setAttribute(key, attributes[key]);
            });

            return element;
        }

        function showMonthDetails(index, selectedType) {

            const item = data[index];

            details.innerHTML =
                "<strong>" + item.month + "</strong>" +
                "<span class='income-value'>Income: ₹" +
                item.income.toFixed(2) + "</span>" +
                "<span class='expense-value'>Expenses: ₹" +
                item.expenses.toFixed(2) + "</span>" +
                "<strong>Selected: " + selectedType + "</strong>";
        }

        function drawLine(key, color, label) {

            const coordinates = data.map(function (item, index) {
                return {
                    x: getX(index),
                    y: getY(item[key])
                };
            });

            const pathData = coordinates.map(function (point, index) {
                return (index === 0 ? "M" : "L") +
                    point.x + " " + point.y;
            }).join(" ");

            const path = createSVGElement("path", {
                d: pathData,
                fill: "none",
                stroke: color,
                "stroke-width": "4",
                "stroke-linecap": "round",
                "stroke-linejoin": "round",
                class: "chart-line"
            });

            linesGroup.appendChild(path);

            coordinates.forEach(function (point, index) {

                const circle = createSVGElement("circle", {
                    cx: point.x,
                    cy: point.y,
                    r: "5",
                    fill: color,
                    class: "chart-point",
                    tabindex: "0",
                    role: "button",
                    "aria-label": data[index].month + " " +
                        label + ": " + data[index][key]
                });

                circle.addEventListener("mouseenter", function () {
                    showMonthDetails(index, label);
                });

                circle.addEventListener("click", function () {

                    document.querySelectorAll(".chart-point")
                        .forEach(function (pointElement) {
                            pointElement.classList.remove("selected");
                        });

                    circle.classList.add("selected");
                    showMonthDetails(index, label);
                });

                circle.addEventListener("keydown", function (event) {
                    if (event.key === "Enter" || event.key === " ") {
                        event.preventDefault();
                        circle.click();
                    }
                });

                pointsGroup.appendChild(circle);
            });
        }

        drawLine("income", "#13bd91", "Income");
        drawLine("expenses", "#8645f5", "Expenses");

        data.forEach(function (item, index) {

            const label = createSVGElement("text", {
                x: getX(index),
                y: "225",
                "text-anchor": "middle"
            });

            label.textContent = item.month;
            labelsGroup.appendChild(label);
        });
    }

    /* =====================================
       INTERACTIVE DOUGHNUT CHART
       ===================================== */

    const categoryElements =
        document.querySelectorAll(".category-data");

    const donut = document.getElementById("categoryDonut");

    if (categoryElements.length > 0 && donut) {

        const categories = Array.from(categoryElements).map(function (item) {
            return {
                name: item.dataset.name,
                amount: Number(item.dataset.amount) || 0,
                color: item.dataset.color
            };
        });

        const total = categories.reduce(function (sum, item) {
            return sum + item.amount;
        }, 0);

        const legendItems =
            document.querySelectorAll(".category-legend-item");

        const donutAmount = document.getElementById("donutAmount");
        const donutLabel = document.getElementById("donutLabel");
        const categoryDetails = document.getElementById("categoryDetails");

        if (total > 0) {

            let currentAngle = 0;
            const segments = [];
            const boundaries = [];

            categories.forEach(function (item, index) {

                const percentage = (item.amount / total) * 100;
                const nextAngle = currentAngle + percentage * 3.6;

                segments.push(
                    item.color + " " +
                    currentAngle + "deg " +
                    nextAngle + "deg"
                );

                boundaries.push({
                    start: currentAngle,
                    end: nextAngle,
                    index: index
                });

                currentAngle = nextAngle;
            });

            donut.style.background =
                "conic-gradient(" + segments.join(", ") + ")";

            donut.classList.add("animated");

            function selectCategory(index) {

                const item = categories[index];

                const percentage =
                    total > 0 ? (item.amount / total) * 100 : 0;

                donutAmount.textContent =
                    "₹" + item.amount.toFixed(2);

                donutLabel.textContent = item.name;

                categoryDetails.innerHTML =
                    "<strong>" + item.name + "</strong>" +
                    "<span>Amount: ₹" +
                    item.amount.toFixed(2) + "</span>" +
                    "<strong>" + percentage.toFixed(1) +
                    "% of total expenses</strong>";

                legendItems.forEach(function (legend, i) {
                    legend.classList.toggle("selected", i === index);
                });
            }

            function getCategoryAtPoint(event) {

                const rect = donut.getBoundingClientRect();

                const centerX = rect.left + rect.width / 2;
                const centerY = rect.top + rect.height / 2;

                const x = event.clientX - centerX;
                const y = event.clientY - centerY;

                const distance = Math.sqrt(x * x + y * y);

                if (distance < 44 || distance > rect.width / 2) {
                    return -1;
                }

                let angle =
                    Math.atan2(y, x) * 180 / Math.PI + 90;

                angle = (angle + 360) % 360;

                for (const boundary of boundaries) {
                    if (angle >= boundary.start &&
                        angle < boundary.end) {
                        return boundary.index;
                    }
                }

                return boundaries.length > 0
                    ? boundaries[boundaries.length - 1].index
                    : -1;
            }

            donut.addEventListener("click", function (event) {

                const index = getCategoryAtPoint(event);

                if (index >= 0) {
                    selectCategory(index);
                }
            });

            donut.addEventListener("mousemove", function (event) {

                const index = getCategoryAtPoint(event);

                if (index >= 0) {
                    selectCategory(index);
                }
            });

            legendItems.forEach(function (legend, index) {

                legend.addEventListener("click", function () {
                    selectCategory(index);
                });

                legend.addEventListener("mouseenter", function () {
                    selectCategory(index);
                });
            });

            donutAmount.textContent =
                "₹" + total.toFixed(2);

            donutLabel.textContent = "Total Expenses";

            categoryDetails.innerHTML =
                "Click a category segment or legend to see its details.";
        }
    }

});
</script>
<script src="${pageContext.request.contextPath}/js/theme.js?v=1"></script>
</body>
</html>
