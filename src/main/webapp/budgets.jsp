
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>ExpenseTracker - Budgets</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/dashboard.css?v=3">

<script>
(function () {
    try {
        if (localStorage.getItem("expenseTracker_theme") === "dark") {
            document.documentElement.classList.add("dark-theme");
        }
    } catch (e) {
        /* Storage may be disabled; page remains in its default theme. */
    }
})();
</script>


    <style>
        .budget-summary-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 20px;
            margin-bottom: 22px;
        }

        .budget-summary-card {
            background: white;
            border-radius: 14px;
            padding: 23px;
            box-shadow: 0 4px 15px rgba(30, 45, 80, 0.05);
            display: flex;
            align-items: center;
            gap: 17px;
            min-width: 0;
        }

        .budget-summary-icon {
            width: 52px;
            height: 52px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            flex-shrink: 0;
        }

        .budget-icon-blue {
            background: #eaf0ff;
            color: #4784f5;
        }

        .budget-icon-red {
            background: #fff0f0;
            color: #ef6262;
        }

        .budget-icon-green {
            background: #e7f9f2;
            color: #13bd91;
        }

        .budget-summary-card h3 {
            font-size: 13px;
            color: #8794b4;
            margin-bottom: 9px;
            font-weight: 600;
        }

        .budget-summary-card p {
            font-size: 23px;
            font-weight: 700;
            color: #34405a;
            overflow-wrap: anywhere;
        }

        .budget-filter-panel {
            margin-bottom: 22px;
        }

        .budget-filter-content {
            padding: 18px 22px;
            display: flex;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .budget-filter-content label {
            font-size: 13px;
            font-weight: 600;
            color: #45516b;
        }

        .budget-filter-content input {
            padding: 11px 14px;
            border: 1px solid #e1e5f0;
            border-radius: 9px;
            background: white;
            color: #34405a;
        }

        .budget-section {
            margin-bottom: 22px;
            width: 100%;
        }

        /* CATEGORY BUDGETS - USE FULL AVAILABLE WIDTH */

        .budget-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(min(100%, 320px), 1fr));
            gap: 20px;
            padding: 20px;
            width: 100%;
            box-sizing: border-box;
        }

        .budget-card {
            background: white;
            border: 1px solid #edf0f7;
            border-radius: 13px;
            padding: 22px;
            min-width: 0;
            width: 100%;
            box-sizing: border-box;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .budget-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 7px 20px rgba(40, 60, 100, 0.07);
        }

        .budget-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            margin-bottom: 18px;
            flex-wrap: wrap;
        }

        .category-name {
            font-size: 17px;
            font-weight: 700;
            color: #34405a;
        }

        .budget-amount {
            font-size: 26px;
            font-weight: 700;
            color: #34405a;
            margin-bottom: 7px;
        }

        .budget-subtitle {
            color: #8794b4;
            font-size: 12px;
            margin-bottom: 22px;
        }

        .spending-details {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            margin-bottom: 20px;
        }

        .spending-item {
            display: flex;
            flex-direction: column;
            gap: 6px;
            min-width: 0;
        }

        .spending-item span {
            color: #8794b4;
            font-size: 12px;
        }

        .spending-item strong {
            color: #45516b;
            font-size: 15px;
            overflow-wrap: anywhere;
        }

        .progress-info {
            display: flex;
            justify-content: space-between;
            font-size: 12px;
            color: #8794b4;
            margin-bottom: 9px;
        }

        .progress-info strong {
            color: #45516b;
        }

        .progress-track {
            height: 10px;
            background: #edf0f7;
            border-radius: 20px;
            overflow: hidden;
        }

        .progress-bar {
            height: 100%;
            border-radius: 20px;
            transition: width 0.4s ease;
        }

        .progress-green {
            background: #13bd91;
        }

        .progress-orange {
            background: #ffae45;
        }

        .progress-red {
            background: #ef6262;
        }

        .remaining {
            margin-top: 15px;
            font-size: 12px;
            color: #8794b4;
        }

        .remaining strong {
            color: #34405a;
        }

        .status {
            font-size: 11px;
            font-weight: 700;
            padding: 7px 11px;
            border-radius: 20px;
            white-space: nowrap;
        }

        .status-normal {
            background: #e3f8ef;
            color: #13a477;
        }

        .status-warning {
            background: #fff4df;
            color: #c58524;
        }

        .status-over {
            background: #fff0f0;
            color: #df5555;
        }

        .budget-empty {
            grid-column: 1 / -1;
            text-align: center;
            padding: 35px 15px;
            color: #8794b4;
            font-size: 14px;
        }

        .success-message {
            color: #15803d;
            background: #e3f8ef;
            padding: 13px 17px;
            border-radius: 9px;
            margin-bottom: 20px;
            font-size: 13px;
        }

        .add-budget-panel {
            margin-bottom: 22px;
        }

        .budget-form {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 18px;
            padding: 22px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            min-width: 0;
        }

        .form-group label {
            font-size: 13px;
            font-weight: 600;
            color: #45516b;
            margin-bottom: 9px;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 12px;
            border: 1px solid #e1e5f0;
            border-radius: 9px;
            font-size: 13px;
            outline: none;
            background: white;
            color: #34405a;
            box-sizing: border-box;
        }

        .form-group input:focus,
        .form-group select:focus {
            border-color: #7848e8;
        }

        .form-button {
            display: flex;
            align-items: flex-end;
        }

        .form-button button {
            width: 100%;
            padding: 13px 18px;
            border: none;
            border-radius: 9px;
            background: #7848e8;
            color: white;
            font-weight: 600;
            font-size: 14px;
            cursor: pointer;
        }

        .form-button button:hover {
            background: #6335d0;
        }

        .budget-footer {
            color: #8794b4;
            font-size: 12px;
            text-align: center;
            padding: 15px;
        }

        @media(max-width: 1000px) {
            .budget-summary-grid {
                grid-template-columns: 1fr;
            }

            .budget-form {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media(max-width: 700px) {
            .budget-grid {
                grid-template-columns: 1fr;
                padding: 14px;
            }

            .budget-form {
                grid-template-columns: 1fr;
            }

            .budget-summary-card {
                padding: 18px;
            }

            .budget-filter-content {
                padding: 15px;
            }
        }
    

/* ===== SHARED DARK MODE: budgets + reports ===== */
html.dark-theme body.dashboard-page {
    background: #111827 !important;
    color: #e5e7eb !important;
}
html.dark-theme .dashboard-main,
html.dark-theme .topbar {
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
html.dark-theme .panel-heading h2,
html.dark-theme .budget-summary-card h3,
html.dark-theme .budget-summary-card p,
html.dark-theme .budget-card,
html.dark-theme .report-heading h1,
html.dark-theme .report-month-name,
html.dark-theme .report-month-amount {
    color: #e5e7eb !important;
}
html.dark-theme .panel,
html.dark-theme .budget-summary-card,
html.dark-theme .budget-filter-panel,
html.dark-theme .budget-card,
html.dark-theme .add-budget-panel,
html.dark-theme .report-content,
html.dark-theme .report-category,
html.dark-theme .report-month,
html.dark-theme .reports-overview-grid > .panel,
html.dark-theme .report-table-wrap {
    background: #1f2937 !important;
    color: #e5e7eb !important;
    border-color: #374151 !important;
    box-shadow: 0 4px 18px rgba(0,0,0,.15) !important;
}
html.dark-theme .panel-heading,
html.dark-theme .transaction-table thead,
html.dark-theme .report-table thead {
    background: #263244 !important;
}
html.dark-theme .budget-summary-card h3,
html.dark-theme .budget-subtitle,
html.dark-theme .spending-item span,
html.dark-theme .progress-info,
html.dark-theme .remaining,
html.dark-theme .report-heading p,
html.dark-theme .report-category-info,
html.dark-theme .report-empty,
html.dark-theme .report-no-data,
html.dark-theme .budget-footer,
html.dark-theme .budget-filter-content label,
html.dark-theme .form-group label {
    color: #aab7ce !important;
}
html.dark-theme .budget-filter-content input,
html.dark-theme .budget-filter-content select,
html.dark-theme .form-group input,
html.dark-theme .form-group select,
html.dark-theme .report-filter input,
html.dark-theme .report-filter select,
html.dark-theme input,
html.dark-theme select,
html.dark-theme textarea {
    background: #111827 !important;
    color: #e5e7eb !important;
    border-color: #46536a !important;
}
html.dark-theme input::placeholder,
html.dark-theme textarea::placeholder {
    color: #94a3b8 !important;
}
html.dark-theme .budget-top,
html.dark-theme .spending-item,
html.dark-theme .progress-info,
html.dark-theme .report-table td,
html.dark-theme .report-table th {
    border-color: #374151 !important;
}
html.dark-theme .report-table th {
    color: #aab7ce !important;
}
html.dark-theme .report-table td {
    color: #dbe4f2 !important;
}
html.dark-theme .budget-card:hover,
html.dark-theme .report-month:hover {
    background: #263244 !important;
}
html.dark-theme .settings-info-box,
html.dark-theme .chart-details {
    background: #263244 !important;
    color: #dbe4f2 !important;
}


/* ===== BUDGET PAGE DARK MODE CONTRAST FIX ===== */
html.dark-theme .budget-card .category-name,
html.dark-theme .budget-card .budget-amount,
html.dark-theme .budget-card h3,
html.dark-theme .budget-card h4 {
    color: #f1f5f9 !important;
}
html.dark-theme .budget-card .budget-subtitle,
html.dark-theme .budget-card .spending-item span,
html.dark-theme .budget-card .progress-info,
html.dark-theme .budget-card .remaining,
html.dark-theme .budget-card .budget-footer {
    color: #cbd5e1 !important;
}
html.dark-theme .budget-card .spending-item strong,
html.dark-theme .budget-card .progress-info strong {
    color: #e2e8f0 !important;
}
html.dark-theme .budget-filter-content label {
    color: #dbeafe !important;
}
/* Make the native month-picker icon clearly visible in dark mode */
html.dark-theme input[type="month"],
html.dark-theme input[type="month"]::-webkit-datetime-edit {
    color: #f1f5f9 !important;
    color-scheme: dark !important;
}
html.dark-theme input[type="month"]::-webkit-calendar-picker-indicator {
    filter: brightness(0) invert(1) !important;
    opacity: 1 !important;
    cursor: pointer !important;
    width: 18px !important;
    height: 18px !important;
}
/* Keep progress track readable while preserving existing progress colors */
html.dark-theme .budget-card .progress-track {
    background: #e2e8f0 !important;
}


/* ===== DISTINCT LIGHT SUMMARY CARD COLORS (light and dark themes) ===== */
.budget-summary-grid > .budget-summary-card:nth-child(1),
html.dark-theme .budget-summary-grid > .budget-summary-card:nth-child(1) {
    background: #eee8ff !important;
    border: 1px solid #d8caff !important;
}
.budget-summary-grid > .budget-summary-card:nth-child(2),
html.dark-theme .budget-summary-grid > .budget-summary-card:nth-child(2) {
    background: #fff3d9 !important;
    border: 1px solid #f3dfae !important;
}
.budget-summary-grid > .budget-summary-card:nth-child(3),
html.dark-theme .budget-summary-grid > .budget-summary-card:nth-child(3) {
    background: #dff5f5 !important;
    border: 1px solid #b9e4e5 !important;
}

/* Dark, readable text on all three pastel cards. */
.budget-summary-grid > .budget-summary-card h3,
.budget-summary-grid > .budget-summary-card p,
html.dark-theme .budget-summary-grid > .budget-summary-card h3,
html.dark-theme .budget-summary-grid > .budget-summary-card p {
    color: #263653 !important;
}

/* Matching icon tiles in three different accent colors. */
.budget-summary-grid .budget-icon-blue {
    background: #d5c7ff !important;
    color: #6545b5 !important;
}
.budget-summary-grid .budget-icon-red {
    background: #ffe4a8 !important;
    color: #9b6814 !important;
}
.budget-summary-grid .budget-icon-green {
    background: #bfe9e8 !important;
    color: #176e70 !important;
}


/* ===== CATEGORY BUDGET CARDS: SIX FIXED MEDIUM COLORS =====
   These colors intentionally stay the same in both light and dark themes.
   The sequence repeats when there are more than six categories.
*/
.budget-grid > .budget-card:nth-child(6n + 1),
html.dark-theme .budget-grid > .budget-card:nth-child(6n + 1) {
    background: #EAF0FF !important;
    border-color: #D7E2FF !important;
}
.budget-grid > .budget-card:nth-child(6n + 2),
html.dark-theme .budget-grid > .budget-card:nth-child(6n + 2) {
    background: #FDECEC !important;
    border-color: #F8D4D4 !important;
}
.budget-grid > .budget-card:nth-child(6n + 3),
html.dark-theme .budget-grid > .budget-card:nth-child(6n + 3) {
    background: #E8F7F0 !important;
    border-color: #CDEEDD !important;
}
.budget-grid > .budget-card:nth-child(6n + 4),
html.dark-theme .budget-grid > .budget-card:nth-child(6n + 4) {
    background: #FFF4E2 !important;
    border-color: #FBE5C2 !important;
}
.budget-grid > .budget-card:nth-child(6n + 5),
html.dark-theme .budget-grid > .budget-card:nth-child(6n + 5) {
    background: #F2ECFC !important;
    border-color: #E2D5F7 !important;
}
.budget-grid > .budget-card:nth-child(6n + 6),
html.dark-theme .budget-grid > .budget-card:nth-child(6n + 6) {
    background: #E7F6F7 !important;
    border-color: #CDEBED !important;
}

/* Keep category-card text legible on every fixed color in either theme. */
.budget-grid > .budget-card .category-name,
.budget-grid > .budget-card .budget-amount,
.budget-grid > .budget-card .spending-item strong,
.budget-grid > .budget-card .progress-info strong,
.budget-grid > .budget-card .remaining strong,
html.dark-theme .budget-grid > .budget-card .category-name,
html.dark-theme .budget-grid > .budget-card .budget-amount,
html.dark-theme .budget-grid > .budget-card .spending-item strong,
html.dark-theme .budget-grid > .budget-card .progress-info strong,
html.dark-theme .budget-grid > .budget-card .remaining strong {
    color: #263653 !important;
}
.budget-grid > .budget-card .budget-subtitle,
.budget-grid > .budget-card .spending-item span,
.budget-grid > .budget-card .progress-info,
.budget-grid > .budget-card .remaining,
html.dark-theme .budget-grid > .budget-card .budget-subtitle,
html.dark-theme .budget-grid > .budget-card .spending-item span,
html.dark-theme .budget-grid > .budget-card .progress-info,
html.dark-theme .budget-grid > .budget-card .remaining {
    color: #405574 !important;
}

/* Slightly translucent progress tracks remain visible over the colored cards. */
.budget-grid > .budget-card .progress-track,
html.dark-theme .budget-grid > .budget-card .progress-track {
    background: rgba(255, 255, 255, 0.58) !important;
}



/* Enlarged page banner moved into the former topbar space */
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
@media (max-width: 650px) {
    .welcome-banner { flex-direction: column !important; align-items: flex-start !important; }
    .welcome-banner h1 { font-size: 27px !important; }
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

        <a href="${pageContext.request.contextPath}/dashboard">
            <span>⌂</span><span class="nav-label">Dashboard</span>
        </a>

        <a href="${pageContext.request.contextPath}/transactions">
            <span>⇄</span><span class="nav-label">Transactions</span>
        </a>

        <a href="${pageContext.request.contextPath}/budgets" class="active">
            <span>◎</span><span class="nav-label">Budgets</span>
        </a>

        <a href="${pageContext.request.contextPath}/reports">
            <span>▥</span><span class="nav-label">Reports</span>
        </a>

    </nav>

    <div class="sidebar-divider"></div>

    <nav class="sidebar-menu">

        <a href="#">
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
            <h1>My Budgets 🎯</h1>
            <p>Plan your spending and stay within your monthly limits.</p>
        </div>

        <div class="welcome-date">
            💰 &nbsp; Your Monthly Budget Planner
        </div>

    </section>

    <c:if test="${param.success == 'added'}">
        <div class="success-message">
            ✓ Budget saved successfully!
        </div>
    </c:if>

    <section class="budget-summary-grid">

        <div class="budget-summary-card">
            <div class="budget-summary-icon budget-icon-blue">◎</div>
            <div>
                <h3>Total Monthly Budget</h3>
                <p>₹ <c:out value="${totalBudget}"/></p>
            </div>
        </div>

        <div class="budget-summary-card">
            <div class="budget-summary-icon budget-icon-red">↗</div>
            <div>
                <h3>Total Spent</h3>
                <p>₹ <c:out value="${totalSpent}"/></p>
            </div>
        </div>

        <div class="budget-summary-card">
            <div class="budget-summary-icon budget-icon-green">✓</div>
            <div>
                <h3>Remaining Budget</h3>
                <p>₹ <c:out value="${remainingBudget}"/></p>
            </div>
        </div>

    </section>

    <section class="panel budget-filter-panel">

        <div class="panel-heading">
            <h2>📅 Filter Budgets by Month</h2>
        </div>

        <div class="budget-filter-content">
            <label for="budgetMonth">Select Month:</label>
            <input type="month" id="budgetMonth">
        </div>

    </section>

    <section class="panel budget-section">

        <div class="panel-heading">
            <div>
                <h2>◎ Category Budgets</h2>
                <p style="font-size:12px;color:#8794b4;margin-top:5px;">
                    Monitor spending against your category limits.
                </p>
            </div>
        </div>

        <div class="budget-grid" id="budgetGrid">

            <c:forEach var="budget" items="${budgets}">

                <c:set var="spent" value="${spentMap[budget.budgetId]}"/>
                <c:set var="remaining" value="${remainingMap[budget.budgetId]}"/>
                <c:set var="percentage" value="${percentageMap[budget.budgetId]}"/>
                <c:set var="exceeded" value="${exceededMap[budget.budgetId]}"/>

                <div class="budget-card"
                     data-year="${budget.year}"
                     data-month="${budget.month}">

                    <div class="budget-top">

                        <div class="category-name">
                            <c:out value="${budget.category.categoryName}"/>
                        </div>

                        <c:choose>
                            <c:when test="${exceeded}">
                                <span class="status status-over">Budget Exceeded</span>
                            </c:when>

                            <c:when test="${percentage >= 80}">
                                <span class="status status-warning">Near Limit</span>
                            </c:when>

                            <c:otherwise>
                                <span class="status status-normal">Within Budget</span>
                            </c:otherwise>
                        </c:choose>

                    </div>

                    <div class="budget-amount">
                        ₹ <c:out value="${budget.monthlyLimit}"/>
                    </div>

                    <div class="budget-subtitle">
                        Monthly limit -
                        <c:out value="${budget.month}"/> /
                        <c:out value="${budget.year}"/>
                    </div>

                    <div class="spending-details">

                        <div class="spending-item">
                            <span>Amount Spent</span>
                            <strong>₹ <c:out value="${spent}"/></strong>
                        </div>

                        <div class="spending-item">
                            <span>Budget Limit</span>
                            <strong>₹ <c:out value="${budget.monthlyLimit}"/></strong>
                        </div>

                    </div>

                    <div class="progress-info">
                        <span>Budget Used</span>
                        <strong><c:out value="${percentage}"/>%</strong>
                    </div>

                    <div class="progress-track">

                        <c:choose>
                            <c:when test="${exceeded}">
                                <div class="progress-bar progress-red" style="width:100%;"></div>
                            </c:when>

                            <c:when test="${percentage >= 80}">
                                <div class="progress-bar progress-orange"
                                     style="width:${percentage > 100 ? 100 : percentage}%;"></div>
                            </c:when>

                            <c:otherwise>
                                <div class="progress-bar progress-green"
                                     style="width:${percentage > 100 ? 100 : percentage}%;"></div>
                            </c:otherwise>
                        </c:choose>

                    </div>

                    <div class="remaining">

                        <c:choose>
                            <c:when test="${remaining < 0}">
                                Over budget by:
                                <strong>₹ <c:out value="${0 - remaining}"/></strong>
                            </c:when>

                            <c:otherwise>
                                Remaining:
                                <strong>₹ <c:out value="${remaining}"/></strong>
                            </c:otherwise>
                        </c:choose>

                    </div>

                </div>

            </c:forEach>

            <c:if test="${empty budgets}">
                <div class="budget-empty">
                    No budgets added yet. Use the form below to create your first budget.
                </div>
            </c:if>

            <div class="budget-empty" id="filterEmptyMessage"
                 style="display:none;">
                No budgets found for the selected month.
            </div>

        </div>

    </section>

    <section class="panel add-budget-panel">

        <div class="panel-heading">
            <div>
                <h2>＋ Set a New Budget</h2>
                <p style="font-size:12px;color:#8794b4;margin-top:5px;">
                    Create a monthly spending limit for a category.
                </p>
            </div>
        </div>

        <form id="budgetForm"
              class="budget-form"
              action="${pageContext.request.contextPath}/budgets"
              method="post">

            <div class="form-group">
                <label for="budgetCategory">Category</label>

                <select id="budgetCategory" name="categoryId" required>
                    <option value="">Select Category</option>

                    <c:forEach var="category" items="${categories}">
                        <option value="${category.categoryId}">
                            <c:out value="${category.categoryName}"/>
                        </option>
                    </c:forEach>

                </select>
            </div>

            <div class="form-group">
                <label for="limit">Monthly Limit (₹)</label>

                <input type="number"
                       id="limit"
                       name="monthlyLimit"
                       min="0.01"
                       step="0.01"
                       placeholder="Enter budget amount"
                       required>
            </div>

            <div class="form-group">
                <label for="newBudgetMonth">Budget Month</label>

                <input type="month"
                       id="newBudgetMonth"
                       required>
            </div>

            <input type="hidden" id="month" name="month">
            <input type="hidden" id="year" name="year">

            <div class="form-button">
                <button type="submit">+ Set Budget</button>
            </div>

        </form>

    </section>

    <div class="budget-footer">
        Personal Expense Tracker &copy; 2026
    </div>

</main>

<script>
    const today = new Date();

    const currentMonth =
        today.getFullYear() + "-" +
        String(today.getMonth() + 1).padStart(2, "0");

    document.getElementById("newBudgetMonth").value = currentMonth;

    const budgetMonthFilter =
        document.getElementById("budgetMonth");

    budgetMonthFilter.addEventListener("change", function() {

        const selectedMonth = this.value;
        const budgetCards = document.querySelectorAll(".budget-card");
        const emptyMessage = document.getElementById("filterEmptyMessage");

        let visibleCount = 0;

        budgetCards.forEach(function(card) {

            const cardYear = card.getAttribute("data-year");

            const cardMonth =
                String(card.getAttribute("data-month")).padStart(2, "0");

            const cardDate = cardYear + "-" + cardMonth;

            if (selectedMonth === "" || cardDate === selectedMonth) {
                card.style.display = "";
                visibleCount++;
            } else {
                card.style.display = "none";
            }

        });

        emptyMessage.style.display =
            visibleCount === 0 ? "block" : "none";

    });

    document.getElementById("budgetForm")
        .addEventListener("submit", function(event) {

            const selectedMonth =
                document.getElementById("newBudgetMonth").value;

            if (!selectedMonth) {
                event.preventDefault();
                alert("Please select a budget month.");
                return;
            }

            const parts = selectedMonth.split("-");

            document.getElementById("year").value = parts[0];
            document.getElementById("month").value = parts[1];

        });
</script>
<script src="${pageContext.request.contextPath}/js/theme.js?v=1"></script>
</body>
</html>
