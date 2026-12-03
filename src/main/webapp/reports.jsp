
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExpenseTracker - Reports</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/dashboard.css?v=3">

    <script>
    (function () {
        try {
            if (localStorage.getItem("expenseTracker_theme") === "dark") {
                document.documentElement.classList.add("dark-theme");
            }
        } catch (e) {}
    })();
    </script>

    <style>
        .report-filter {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .report-filter input {
            padding: 11px 14px;
            border: 1px solid #e1e5f0;
            border-radius: 9px;
            background: #fff;
            color: #34405a;
        }

        .report-filter button {
            padding: 11px 20px;
            border: none;
            border-radius: 9px;
            background: #7848e8;
            color: white;
            font-weight: 600;
            cursor: pointer;
        }

        .report-filter button:hover {
            background: #6335d0;
        }

        .report-content {
            padding: 20px;
        }

        .report-category {
            margin-bottom: 20px;
        }

        .report-category-info {
            display: flex;
            justify-content: space-between;
            gap: 10px;
            margin-bottom: 9px;
            color: #45516b;
            font-size: 13px;
        }

        .report-progress {
            width: 100%;
            height: 10px;
            background: #edf0f7;
            border-radius: 20px;
            overflow: hidden;
        }

        .report-progress-fill {
            height: 100%;
            max-width: 100%;
            background: linear-gradient(90deg, #4784f5, #8849f5);
            border-radius: 20px;
        }

        .report-month-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 12px;
        }

        .report-month {
            padding: 15px;
            background: #f7f8fd;
            border: 1px solid #edf0f7;
            border-radius: 10px;
            min-width: 0;
        }

        .report-month-name {
            color: #8794b4;
            font-size: 12px;
            margin-bottom: 8px;
        }

        .report-month-amount {
            color: #34405a;
            font-size: 15px;
            font-weight: 700;
            overflow-wrap: anywhere;
        }

        .reports-overview-grid {
            display: grid;
            grid-template-columns: minmax(280px, 0.85fr) minmax(0, 1.5fr);
            gap: 20px;
            width: 100%;
            margin-top: 22px;
            align-items: stretch;
        }

        .reports-overview-grid > .panel {
            width: 100%;
            min-width: 0;
            height: 100%;
        }

        .reports-quick-actions {
            width: 100%;
            margin-top: 22px;
        }

        .reports-quick-actions .quick-action-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 12px;
        }

        .reports-quick-actions .quick-action {
            width: 100%;
            min-width: 0;
            min-height: 110px;
        }

        .report-table-wrap {
            width: 100%;
            overflow-x: auto;
        }

        .report-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 650px;
        }

        .report-table th,
        .report-table td {
            padding: 15px 13px;
            text-align: left;
            border-bottom: 1px solid #edf0f7;
            font-size: 13px;
        }

        .report-table th {
            color: #8794b4;
            background: #fafbff;
            font-weight: 600;
        }

        .report-table td {
            color: #45516b;
        }

        .report-empty {
            text-align: center !important;
            padding: 30px !important;
            color: #8794b4 !important;
        }

        .report-income {
            color: #13bd91;
            font-weight: 700;
        }

        .report-expense {
            color: #ef6262;
            font-weight: 700;
        }

        .report-no-data {
            color: #8794b4;
            text-align: center;
            padding: 25px 10px;
            font-size: 13px;
        }

        .report-heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
        }

        .report-heading p {
            color: #8794b4;
            font-size: 12px;
        }

        .welcome-banner {
            width: 100% !important;
            min-height: 155px !important;
            padding: 34px 38px !important;
            margin-top: 0 !important;
            margin-bottom: 24px !important;
            box-sizing: border-box !important;
            border-radius: 20px !important;
            display: flex !important;
            align-items: center !important;
            justify-content: space-between !important;
            gap: 20px !important;
        }

        .welcome-banner h1 {
            font-size: 34px !important;
            margin-bottom: 10px !important;
        }

        .welcome-banner p {
            font-size: 16px !important;
        }

        /* Monthly summary */

        .monthly-summary {
            margin-top: 25px;
            padding: 25px;
            border-radius: 18px;
        }

        .monthly-summary-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
            gap: 16px;
            margin-top: 20px;
        }

        .monthly-summary-card {
            padding: 20px;
            border-radius: 14px;
        }

        .summary-income-light {
            background: #eaf3ff;
            color: #174b87;
        }

        .summary-expense-light {
            background: #fff0ef;
            color: #a83232;
        }

        .summary-savings-light {
            background: #eaf8f0;
            color: #17643b;
        }

        .summary-percentage-light {
            background: #f4eeff;
            color: #7044a0;
        }

        .monthly-analysis {
            margin-top: 22px;
            padding: 22px;
            background: #f7f9fc;
            border-radius: 14px;
        }

        html.dark-theme body.dashboard-page {
            background: #111827 !important;
            color: #e5e7eb !important;
        }

        html.dark-theme .dashboard-main {
            background: transparent !important;
            color: #e5e7eb !important;
        }

        html.dark-theme .dashboard-sidebar {
            background: #172033 !important;
            color: #e5e7eb !important;
            border-color: #293449 !important;
        }

        html.dark-theme .brand-name,
        html.dark-theme .dashboard-sidebar .nav-label,
        html.dark-theme .dashboard-sidebar a,
        html.dark-theme .welcome-banner h1,
        html.dark-theme .welcome-banner p,
        html.dark-theme .panel-heading h2,
        html.dark-theme .report-month-name,
        html.dark-theme .report-month-amount {
            color: #e5e7eb !important;
        }

        html.dark-theme .panel,
        html.dark-theme .report-content,
        html.dark-theme .report-month,
        html.dark-theme .reports-overview-grid > .panel,
        html.dark-theme .report-table-wrap {
            background: #1f2937 !important;
            color: #e5e7eb !important;
            border-color: #374151 !important;
            box-shadow: 0 4px 18px rgba(0,0,0,.15) !important;
        }

        html.dark-theme .panel-heading,
        html.dark-theme .report-table thead {
            background: #263244 !important;
            border-color: #374151 !important;
        }

        html.dark-theme .report-category-info,
        html.dark-theme .report-month-name,
        html.dark-theme .report-heading p,
        html.dark-theme .report-empty,
        html.dark-theme .report-no-data {
            color: #aab7ce !important;
        }

        html.dark-theme .report-progress {
            background: #374151 !important;
        }

        html.dark-theme .report-month {
            background: #263244 !important;
            border-color: #374151 !important;
        }

        html.dark-theme .report-table th,
        html.dark-theme .report-table td {
            background: transparent !important;
            border-color: #374151 !important;
        }

        html.dark-theme .report-table th {
            color: #aab7ce !important;
        }

        html.dark-theme .report-table td {
            color: #dbe4f2 !important;
        }

        html.dark-theme .report-filter input {
            background: #111827 !important;
            color: #e5e7eb !important;
            border-color: #46536a !important;
            color-scheme: dark;
        }

        html.dark-theme .report-filter input::-webkit-calendar-picker-indicator {
            filter: invert(1);
        }

        html.dark-theme .reports-quick-actions .quick-action {
            border-color: rgba(255,255,255,.12) !important;
        }

        html.dark-theme .monthly-analysis {
            background: #263244 !important;
            color: #e5e7eb !important;
        }

        html.dark-theme .monthly-summary-card {
            filter: brightness(.75);
        }

        @media (max-width: 900px) {
            .reports-overview-grid {
                grid-template-columns: 1fr 1fr;
            }

            .reports-quick-actions .quick-action-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 650px) {
            .reports-overview-grid {
                grid-template-columns: 1fr;
            }

            .reports-quick-actions .quick-action-grid {
                grid-template-columns: 1fr;
            }

            .report-month-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .report-content {
                padding: 14px;
            }

            .welcome-banner {
                flex-direction: column !important;
                align-items: flex-start !important;
                padding: 26px 22px !important;
            }

            .welcome-banner h1 {
                font-size: 27px !important;
            }
        }
    </style>
</head>

<body class="dashboard-page">

<!-- SIDEBAR -->

<aside class="dashboard-sidebar">

    <div class="brand">
        <div class="brand-icon">💳</div>
        <div>
            <div class="brand-name">ExpenseTracker</div>
            <div class="brand-tagline">Track · Plan · Save</div>
        </div>
    </div>

    <nav class="sidebar-menu">

        <a href="${pageContext.request.contextPath}/dashboard">
            <span>⌂</span><span class="nav-label">Dashboard</span>
        </a>

        <a href="${pageContext.request.contextPath}/transactions">
            <span>⇄</span><span class="nav-label">Transactions</span>
        </a>

        <a href="${pageContext.request.contextPath}/budgets">
            <span>◎</span><span class="nav-label">Budgets</span>
        </a>

        <a href="${pageContext.request.contextPath}/reports" class="active">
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


<!-- MAIN CONTENT -->

<main class="dashboard-main">

    <section class="welcome-banner">
        <div>
            <h1>Financial Reports 📊</h1>
            <p>Understand your income, expenses and savings</p>
        </div>

        <div class="welcome-date">
            📈 &nbsp; Your Financial Analysis
        </div>
    </section>


    <!-- MONTH FILTER -->

    <section class="panel" style="margin-bottom:22px;">

        <div class="panel-heading">
            <h2>📅 Select Report Month</h2>
        </div>

        <div class="report-content">

            <form id="reportMonthForm"
                  class="report-filter"
                  action="${pageContext.request.contextPath}/reports"
                  method="get">

                <label for="reportMonth" class="sr-only">
                    Select month
                </label>

                <input id="reportMonth"
                       type="month"
                       name="month"
                       value="${selectedMonth}"
                       required>

                <button type="submit" id="generateReportButton">
                    Generate Report →
                </button>

            </form>

            <script>
                (function () {
                    var monthInput = document.getElementById("reportMonth");

                    if (monthInput && !monthInput.value) {
                        var now = new Date();
                        var month = String(now.getMonth() + 1).padStart(2, "0");
                        monthInput.value = now.getFullYear() + "-" + month;
                    }
                })();
            </script>

        </div>
    </section>


    <!-- SUMMARY CARDS -->

    <section class="summary-container">

        <div class="summary-card income-card">
            <div class="summary-icon">▣</div>
            <div>
                <h3>Total Income</h3>
                <h2>
                    ₹ <fmt:formatNumber value="${totalIncome}"
                        minFractionDigits="2" maxFractionDigits="2"/>
                </h2>
                <small>↗ Income received</small>
            </div>
        </div>

        <div class="summary-card expense-card">
            <div class="summary-icon">▤</div>
            <div>
                <h3>Total Expenses</h3>
                <h2>
                    ₹ <fmt:formatNumber value="${totalExpenses}"
                        minFractionDigits="2" maxFractionDigits="2"/>
                </h2>
                <small>↗ Money spent</small>
            </div>
        </div>

        <div class="summary-card balance-card">
            <div class="summary-icon">⚖</div>
            <div>
                <h3>Net Savings</h3>
                <h2>
                    ₹ <fmt:formatNumber value="${netSavings}"
                        minFractionDigits="2" maxFractionDigits="2"/>
                </h2>
                <small>✦ Income minus expenses</small>
            </div>
        </div>

        <div class="summary-card monthly-card">
            <div class="summary-icon">%</div>
            <div>
                <h3>Savings Percentage</h3>
                <h2>
                    <fmt:formatNumber value="${savingsPercentage}"
                        minFractionDigits="2" maxFractionDigits="2"/>%
                </h2>
                <small>✦ Savings performance</small>
            </div>
        </div>

    </section>


    <!-- CATEGORY AND MONTHLY TREND -->

    <section class="reports-overview-grid">

        <div class="panel">
            <div class="panel-heading">
                <h2>🎁 Category-wise Expenses</h2>
            </div>

            <div class="report-content">

                <c:set var="hasCategoryExpenses" value="false"/>

                <c:forEach var="category" items="${categories}">

                    <c:set var="categoryAmount"
                           value="${categoryTotals[category.categoryId]}"/>

                    <c:if test="${not empty categoryAmount && categoryAmount gt 0}">

                        <c:set var="hasCategoryExpenses" value="true"/>

                        <div class="report-category">
                            <div class="report-category-info">
                                <strong>
                                    <c:out value="${category.categoryName}"/>
                                </strong>

                                <span>
                                    ₹<fmt:formatNumber value="${categoryAmount}"
                                        minFractionDigits="2" maxFractionDigits="2"/>
                                </span>
                            </div>

                            <div class="report-progress">
                                <div class="report-progress-fill"
                                     style="width:${categoryPercentages[category.categoryId]}%;">
                                </div>
                            </div>
                        </div>

                    </c:if>
                </c:forEach>

                <c:if test="${not hasCategoryExpenses}">
                    <div class="report-no-data">
                        No category expenses available.
                    </div>
                </c:if>

            </div>
        </div>


        <!-- MONTHLY EXPENSE TREND -->

        <div class="panel">
            <div class="panel-heading">
                <h2>📊 Monthly Expense Trend</h2>
            </div>

            <div class="report-content">
                <div class="report-month-grid">

                    <c:forEach var="monthNumber" begin="1" end="12">

                        <div class="report-month">

                            <div class="report-month-name">
                                <c:choose>
                                    <c:when test="${monthNumber == 1}">January</c:when>
                                    <c:when test="${monthNumber == 2}">February</c:when>
                                    <c:when test="${monthNumber == 3}">March</c:when>
                                    <c:when test="${monthNumber == 4}">April</c:when>
                                    <c:when test="${monthNumber == 5}">May</c:when>
                                    <c:when test="${monthNumber == 6}">June</c:when>
                                    <c:when test="${monthNumber == 7}">July</c:when>
                                    <c:when test="${monthNumber == 8}">August</c:when>
                                    <c:when test="${monthNumber == 9}">September</c:when>
                                    <c:when test="${monthNumber == 10}">October</c:when>
                                    <c:when test="${monthNumber == 11}">November</c:when>
                                    <c:when test="${monthNumber == 12}">December</c:when>
                                </c:choose>
                            </div>

                            <div class="report-month-amount">
                                ₹<fmt:formatNumber
                                    value="${monthlyTrend[monthNumber]}"
                                    minFractionDigits="2"
                                    maxFractionDigits="2"/>
                            </div>

                        </div>

                    </c:forEach>

                </div>
            </div>
        </div>

    </section>


    <!-- QUICK ACTIONS -->

    <section class="panel reports-quick-actions">

        <div class="panel-heading">
            <h2>⚡ Quick Actions</h2>
        </div>

        <div class="quick-actions">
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
                   href="${pageContext.request.contextPath}/dashboard">
                    <span>⌂</span>
                    Dashboard
                </a>

                <a class="quick-action action-orange"
                   href="${pageContext.request.contextPath}/transactions">
                    <span>⇄</span>
                    Transactions
                </a>

            </div>
        </div>

    </section>


    <!-- MONTH NAME FOR THE SELECTED REPORT -->

    <fmt:parseDate
        value="${selectedMonth}-01"
        pattern="yyyy-MM-dd"
        var="selectedMonthDate"/>


    <!-- MONTHLY TRANSACTIONS TABLE -->

    <section id="monthly-transactions"
             class="panel"
             style="margin-top:22px; scroll-margin-top:24px;"
             tabindex="-1">

        <div class="panel-heading">

            <div class="report-heading">

                <div>
                    <h2>
                        ☷ Transactions for
                        <fmt:formatDate
                            value="${selectedMonthDate}"
                            pattern="MMMM"/>
                    </h2>

                    <p>Transactions included in this report</p>
                </div>

            </div>

            <a class="view-all"
               href="${pageContext.request.contextPath}/transactions">
                View All →
            </a>

        </div>


        <div class="report-content report-table-wrap">

            <table class="report-table">

                <thead>
                    <tr>
                        <th>Date</th>
                        <th>Description</th>
                        <th>Category</th>
                        <th>Type</th>
                        <th>Amount</th>
                    </tr>
                </thead>

                <tbody>

                    <c:choose>

                        <c:when test="${empty monthlyTransactions}">
                            <tr>
                                <td colspan="5" class="report-empty">
                                    No transactions found for this month.
                                </td>
                            </tr>
                        </c:when>

                        <c:otherwise>

                            <c:forEach var="transaction"
                                       items="${monthlyTransactions}">

                                <tr>

                                    <td>
                                        <c:out value="${transaction.date}"/>
                                    </td>

                                    <td>
                                        <c:out value="${transaction.title}"/>
                                    </td>

                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty transaction.category}">
                                                <c:out value="${transaction.category.categoryName}"/>
                                            </c:when>
                                            <c:otherwise>
                                                -
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <td>
                                        <c:choose>
                                            <c:when test="${transaction.type eq 'INCOME'}">
                                                <span class="report-income">Income</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="report-expense">Expense</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <td>
                                        ₹<fmt:formatNumber
                                            value="${transaction.amount}"
                                            minFractionDigits="2"
                                            maxFractionDigits="2"/>
                                    </td>

                                </tr>

                            </c:forEach>

                        </c:otherwise>

                    </c:choose>

                </tbody>
            </table>

        </div>

    </section>


    <!-- MONTHLY FINANCIAL SUMMARY -->

    <section class="panel monthly-summary" id="monthly-summary">

        <h2>✦ Monthly Financial Summary</h2>

        <p>
            Generated report for:
            <strong>
                <fmt:formatDate
                    value="${selectedMonthDate}"
                    pattern="MMMM yyyy"/>
            </strong>
        </p>


        <div class="monthly-summary-grid">

            <div class="monthly-summary-card summary-income-light">
                <h4>Total Income</h4>
                <h2>
                    ₹<fmt:formatNumber value="${totalIncome}"
                        minFractionDigits="2" maxFractionDigits="2"/>
                </h2>
            </div>

            <div class="monthly-summary-card summary-expense-light">
                <h4>Total Expenses</h4>
                <h2>
                    ₹<fmt:formatNumber value="${totalExpenses}"
                        minFractionDigits="2" maxFractionDigits="2"/>
                </h2>
            </div>

            <div class="monthly-summary-card summary-savings-light">
                <h4>Net Savings</h4>
                <h2>
                    ₹<fmt:formatNumber value="${netSavings}"
                        minFractionDigits="2" maxFractionDigits="2"/>
                </h2>
            </div>

            <div class="monthly-summary-card summary-percentage-light">
                <h4>Savings Percentage</h4>
                <h2>
                    <fmt:formatNumber value="${savingsPercentage}"
                        minFractionDigits="2" maxFractionDigits="2"/>%
                </h2>
            </div>

        </div>


        <!-- MONTHLY ANALYSIS -->

        <div class="monthly-analysis">

            <h3>📊 Monthly Analysis</h3>

            <c:choose>

                <c:when test="${empty monthlyTransactions}">
                    <p>No transactions recorded for this month.</p>
                </c:when>

                <c:otherwise>

                    <p>
                        During
                        <strong>
                            <fmt:formatDate
                                value="${selectedMonthDate}"
                                pattern="MMMM yyyy"/>
                        </strong>,
                        your total income was
                        <strong>
                            ₹<fmt:formatNumber value="${totalIncome}"/>
                        </strong>
                        and your total expenses were
                        <strong>
                            ₹<fmt:formatNumber value="${totalExpenses}"/>
                        </strong>.
                    </p>

                    <c:choose>

                        <c:when test="${netSavings gt 0}">
                            <p style="color:#17643b;">
                                Excellent! You saved
                                ₹<fmt:formatNumber value="${netSavings}"/>.
                                Your income was higher than your expenses.
                            </p>
                        </c:when>

                        <c:when test="${netSavings lt 0}">
                            <p style="color:#a83232;">
                                Your expenses exceeded your income by
                                ₹<fmt:formatNumber value="${0 - netSavings}"/>.
                                Consider reducing unnecessary spending.
                            </p>
                        </c:when>

                        <c:otherwise>
                            <p>
                                Your income and expenses were equal this month.
                            </p>
                        </c:otherwise>

                    </c:choose>


                    <h3>💡 Suggestions</h3>

                    <ul>

                        <c:choose>

                            <c:when test="${savingsPercentage ge 20}">
                                <li>Great savings performance! Maintain this habit.</li>
                                <li>Continue setting aside money every month.</li>
                            </c:when>

                            <c:when test="${savingsPercentage gt 0}">
                                <li>Try increasing your monthly savings gradually.</li>
                                <li>Review optional expenses.</li>
                            </c:when>

                            <c:otherwise>
                                <li>Review your spending habits.</li>
                                <li>Set a realistic monthly expense limit.</li>
                                <li>Try to keep expenses below your income.</li>
                            </c:otherwise>

                        </c:choose>

                    </ul>

                </c:otherwise>

            </c:choose>

        </div>

    </section>

</main>


<script src="${pageContext.request.contextPath}/js/theme.js?v=1"></script>

<script>
(function () {

    function scrollToMonthlyReport() {

        const params = new URLSearchParams(window.location.search);

        if (!params.has("month")) {
            return;
        }

        const reportSection =
            document.getElementById("monthly-transactions");

        if (!reportSection) {
            return;
        }

        requestAnimationFrame(function () {

            reportSection.scrollIntoView({
                behavior: "smooth",
                block: "start"
            });

            reportSection.focus({
                preventScroll: true
            });

        });
    }

    if (document.readyState === "complete") {
        scrollToMonthlyReport();
    } else {
        window.addEventListener(
            "load",
            scrollToMonthlyReport,
            { once: true }
        );
    }

})();
</script>

</body>
</html>
