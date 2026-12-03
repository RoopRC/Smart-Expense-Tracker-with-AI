
<%@ page contentType="text/html;charset=UTF-8" language="java"
import="java.math.BigDecimal,java.util.List,entity.Transaction" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
List<Transaction> transactions =
(List<Transaction>) request.getAttribute("transactions");
BigDecimal totalIncome = BigDecimal.ZERO;
BigDecimal totalExpenses = BigDecimal.ZERO;
if (transactions != null) {
    for (Transaction transaction : transactions) {
        if ("INCOME".equalsIgnoreCase(transaction.getType())) {
            totalIncome = totalIncome.add(transaction.getAmount());
        } else if ("EXPENSE".equalsIgnoreCase(transaction.getType())) {
            totalExpenses = totalExpenses.add(transaction.getAmount());
        }
    }
}
BigDecimal netBalance = totalIncome.subtract(totalExpenses);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Transactions - ExpenseTracker</title>

<!-- Apply saved theme before the page displays -->
<script>
(function () {
    try {
        if (localStorage.getItem("expenseTracker_theme") === "dark") {
            document.documentElement.classList.add("dark-theme");
        }
    } catch (e) {}
})();
</script>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/dashboard.css?v=3">

<style>
/* SUMMARY CARDS */
.transaction-summary-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 20px;
    margin-bottom: 22px;
}
.transaction-summary-card {
    background: white;
    border-radius: 14px;
    padding: 23px;
    box-shadow: 0 4px 15px rgba(30, 45, 80, 0.05);
    display: flex;
    align-items: center;
    gap: 17px;
    min-width: 0;
}
.summary-icon {
    width: 52px;
    height: 52px;
    border-radius: 14px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 24px;
    flex-shrink: 0;
}
.income-icon {
    background: #e7f9f2;
    color: #13bd91;
}
.expense-icon {
    background: #fff0f0;
    color: #ef6262;
}
.balance-icon {
    background: #eaf0ff;
    color: #4784f5;
}
.transaction-summary-card h3 {
    font-size: 13px;
    color: #8794b4;
    margin-bottom: 9px;
    font-weight: 600;
}
.transaction-summary-card p {
    font-size: 23px;
    font-weight: 700;
    color: #34405a;
    overflow-wrap: anywhere;
}
.income-text {
    color: #13a477 !important;
}
.expense-text {
    color: #ef6262 !important;
}
.balance-text {
    color: #4784f5 !important;
}

/* TRANSACTION PANEL */
.transaction-panel {
    width: 100%;
    margin-bottom: 22px;
}
.transaction-panel .panel-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    flex-wrap: wrap;
}
.transaction-heading-description {
    font-size: 12px;
    color: #8794b4;
    margin-top: 5px;
}

/* ADD BUTTON */
.add-transaction-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    padding: 12px 19px;
    background: #7848e8;
    color: white;
    text-decoration: none;
    border-radius: 9px;
    font-size: 13px;
    font-weight: 600;
    transition: 0.2s ease;
    white-space: nowrap;
}
.add-transaction-btn:hover {
    background: #6335d0;
    transform: translateY(-2px);
}

/* SEARCH AND FILTERS */
.transaction-filters {
    display: grid;
    grid-template-columns: minmax(200px, 1fr) 190px 190px;
    gap: 14px;
    padding: 20px 22px;
    border-bottom: 1px solid #edf0f7;
}
.transaction-filters input,
.transaction-filters select {
    width: 100%;
    padding: 12px 14px;
    border: 1px solid #e1e5f0;
    border-radius: 9px;
    background: white;
    color: #34405a;
    font-size: 13px;
    outline: none;
    min-width: 0;
}
.transaction-filters input:focus,
.transaction-filters select:focus {
    border-color: #7848e8;
}

/* TABLE */
.transaction-table-wrapper {
    width: 100%;
    overflow-x: auto;
}
.transaction-table {
    width: 100%;
    min-width: 750px;
    border-collapse: collapse;
}
.transaction-table thead {
    background: #f7f8fc;
}
.transaction-table th {
    padding: 17px 20px;
    text-align: left;
    color: #8794b4;
    font-size: 12px;
    font-weight: 700;
    white-space: nowrap;
    border-bottom: 1px solid #edf0f7;
}
.transaction-table td {
    padding: 17px 20px;
    color: #45516b;
    font-size: 13px;
    border-bottom: 1px solid #edf0f7;
}
.transaction-table tbody tr {
    transition: background 0.2s ease;
}
.transaction-table tbody tr:hover {
    background: #fafbff;
}
.transaction-table tbody tr:last-child td {
    border-bottom: none;
}
.transaction-id {
    color: #8794b4 !important;
    font-weight: 600;
}
.transaction-title {
    color: #34405a !important;
    font-weight: 600;
}

/* TYPE BADGES */
.type-badge {
    display: inline-block;
    padding: 7px 12px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: 700;
    white-space: nowrap;
}
.income-badge {
    background: #e3f8ef;
    color: #13a477;
}
.expense-badge {
    background: #fff0f0;
    color: #df5555;
}

/* CATEGORY */
.category-badge {
    display: inline-block;
    background: #f0edff;
    color: #7848e8;
    padding: 7px 12px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: 600;
    white-space: nowrap;
}

/* AMOUNTS */
.amount-income {
    color: #13a477 !important;
    font-weight: 700;
    white-space: nowrap;
}
.amount-expense {
    color: #ef6262 !important;
    font-weight: 700;
    white-space: nowrap;
}

/* EDIT AND DELETE ACTIONS */
.transaction-actions {
    white-space: nowrap;
}
.transaction-action-btn {
    display: inline-block;
    padding: 7px 11px;
    border-radius: 7px;
    font-size: 11px;
    font-weight: 600;
    text-decoration: none;
    border: none;
    cursor: pointer;
    transition: 0.2s ease;
    font-family: inherit;
}
.edit-transaction-btn {
    background: #f0edff;
    color: #7848e8;
    margin-right: 5px;
}
.edit-transaction-btn:hover {
    background: #e3dcff;
}
.delete-transaction-btn {
    background: #fff0f0;
    color: #df5555;
}
.delete-transaction-btn:hover {
    background: #ffe0e0;
}
.delete-transaction-form {
    display: inline;
    margin: 0;
}

/* EMPTY MESSAGE */
.empty-message {
    text-align: center;
    padding: 35px 15px;
    color: #8794b4;
    font-size: 13px;
    display: none;
}
.no-transactions {
    text-align: center;
    padding: 40px 15px;
    color: #8794b4;
    font-size: 14px;
}

/* FOOTER */
.transaction-footer {
    color: #8794b4;
    font-size: 12px;
    text-align: center;
    padding: 15px;
}

/* DARK MODE */
html.dark-theme body,
html.dark-theme .dashboard-page {
    background: #111827 !important;
    color: #e5e7eb !important;
}

html.dark-theme .dashboard-main {
    background: #111827 !important;
    color: #e5e7eb !important;
}

html.dark-theme .dashboard-sidebar {
    background: #1f2937 !important;
    color: #e5e7eb !important;
    border-color: #374151 !important;
}

html.dark-theme .brand-name,
html.dark-theme .nav-label,
html.dark-theme .topbar-user,
html.dark-theme .welcome-banner h1,
html.dark-theme .welcome-banner p,
html.dark-theme .panel-heading h2 {
    color: #e5e7eb !important;
}

html.dark-theme .topbar,
html.dark-theme .panel,
html.dark-theme .transaction-summary-card {
    background: #1f2937 !important;
    color: #e5e7eb !important;
    border-color: #374151 !important;
}

html.dark-theme .welcome-banner {
    /* Match the blue-to-purple gradient used by the Budgets banner */
    background: linear-gradient(135deg, #0d4f91 0%, #2563eb 50%, #7c2ae8 100%) !important;
    color: #e5e7eb !important;
}

html.dark-theme .transaction-summary-card h3,
html.dark-theme .transaction-heading-description,
html.dark-theme .transaction-footer {
    color: #aab6ca !important;
}

html.dark-theme .transaction-summary-card p {
    color: #e5e7eb;
}

html.dark-theme .transaction-filters {
    border-color: #374151 !important;
}

html.dark-theme .transaction-filters input,
html.dark-theme .transaction-filters select {
    background: #111827 !important;
    color: #e5e7eb !important;
    border-color: #4b5563 !important;
}

html.dark-theme .transaction-filters input::placeholder {
    color: #9ca3af !important;
}

html.dark-theme .transaction-table thead {
    background: #273449 !important;
}

html.dark-theme .transaction-table th {
    color: #aab6ca !important;
    border-color: #374151 !important;
}

html.dark-theme .transaction-table td {
    color: #d1d5db !important;
    border-color: #374151 !important;
}

html.dark-theme .transaction-table tbody tr:hover {
    background: #273449 !important;
}

html.dark-theme .transaction-id {
    color: #9ca3af !important;
}

html.dark-theme .transaction-title {
    color: #f3f4f6 !important;
}

html.dark-theme .no-transactions,
html.dark-theme .empty-message {
    color: #aab6ca !important;
}

html.dark-theme .sidebar-divider {
    background: #374151 !important;
}

/* COMPACT LAYOUT */
html.compact-layout .transaction-summary-card {
    padding: 16px;
}

html.compact-layout .transaction-filters {
    padding: 14px 18px;
    gap: 10px;
}

html.compact-layout .transaction-table th,
html.compact-layout .transaction-table td {
    padding: 11px 15px;
}

/* RESPONSIVE */
@media(max-width: 1000px) {
    .transaction-summary-grid {
        grid-template-columns: 1fr;
    }
    .transaction-filters {
        grid-template-columns: 1fr 1fr;
    }
    .transaction-filters input {
        grid-column: 1 / -1;
    }
}
@media(max-width: 700px) {
    .transaction-filters {
        grid-template-columns: 1fr;
        padding: 15px;
    }
    .transaction-filters input {
        grid-column: auto;
    }
    .transaction-summary-card {
        padding: 18px;
    }
    .transaction-panel .panel-heading {
        align-items: flex-start;
    }
    .add-transaction-btn {
        width: 100%;
    }
}




/* FINAL SEARCH FIELD AND TABLE HOVER POLISH */
.transaction-filters input#searchInput {
    min-height: 44px;
    box-sizing: border-box;
    padding: 12px 16px;
    border: 1px solid #e1e5f0;
    border-radius: 10px;
    background: #f7f8fc;
    color: #34405a;
    font-size: 13px;
    transition: border-color .2s ease, background .2s ease, box-shadow .2s ease;
}
.transaction-filters input#searchInput::placeholder {
    color: #8794b4;
    opacity: 1;
}
.transaction-filters input#searchInput:focus {
    background: #ffffff;
    border-color: #8645f5;
    box-shadow: 0 0 0 3px rgba(134, 69, 245, .12);
    outline: none;
}

/* Keep table rows readable in both themes while highlighting the hovered row. */
.transaction-table tbody tr {
    transition: background-color .18s ease;
}
.transaction-table tbody tr:hover {
    background: #f0eaff;
}
html.dark-theme .transaction-filters input#searchInput {
    background: #1f2937 !important;
    color: #f3f4f6 !important;
    border-color: #4b5563 !important;
}
html.dark-theme .transaction-filters input#searchInput::placeholder {
    color: #9ca3af !important;
}
html.dark-theme .transaction-filters input#searchInput:focus {
    background: #111827 !important;
    border-color: #a78bfa !important;
    box-shadow: 0 0 0 3px rgba(167, 139, 250, .18);
}
html.dark-theme .transaction-table tbody tr:hover {
    background: #334155 !important;
}
html.dark-theme .transaction-table tbody tr:hover td {
    color: #f9fafb !important;
}



/* TRANSACTIONS: remove the full-width dark strip behind the search field.
   Keep the search field's own rounded background untouched. */
html.dark-theme .topbar {
    background: transparent !important;
    background-color: transparent !important;
    background-image: none !important;
    border: none !important;
    box-shadow: none !important;
}


/* SUMMARY CARDS: fixed medium-strength colours in BOTH light and dark themes.
   These overrides intentionally come after the dark-theme rules. */
.transaction-summary-grid .transaction-summary-card:nth-child(1),
html.dark-theme .transaction-summary-grid .transaction-summary-card:nth-child(1) {
    background: #B8E5D2 !important;
    border: 1px solid #A5DCC6 !important;
    color: #075B43 !important;
}
.transaction-summary-grid .transaction-summary-card:nth-child(2),
html.dark-theme .transaction-summary-grid .transaction-summary-card:nth-child(2) {
    background: #F4C2C2 !important;
    border: 1px solid #EFB0B0 !important;
    color: #8F2929 !important;
}
.transaction-summary-grid .transaction-summary-card:nth-child(3),
html.dark-theme .transaction-summary-grid .transaction-summary-card:nth-child(3) {
    background: #BED2F5 !important;
    border: 1px solid #A9C3EF !important;
    color: #214D9A !important;
}
.transaction-summary-grid .transaction-summary-card h3,
html.dark-theme .transaction-summary-grid .transaction-summary-card h3 {
    color: #34445F !important;
}
.transaction-summary-grid .transaction-summary-card p,
html.dark-theme .transaction-summary-grid .transaction-summary-card p {
    color: inherit !important;
}
.transaction-summary-grid .summary-icon,
html.dark-theme .transaction-summary-grid .summary-icon {
    background: rgba(255, 255, 255, 0.48) !important;
}
.transaction-summary-grid .income-icon,
html.dark-theme .transaction-summary-grid .income-icon,
.transaction-summary-grid .income-text,
html.dark-theme .transaction-summary-grid .income-text {
    color: #087653 !important;
}
.transaction-summary-grid .expense-icon,
html.dark-theme .transaction-summary-grid .expense-icon,
.transaction-summary-grid .expense-text,
html.dark-theme .transaction-summary-grid .expense-text {
    color: #B63838 !important;
}
.transaction-summary-grid .balance-icon,
html.dark-theme .transaction-summary-grid .balance-icon,
.transaction-summary-grid .balance-text,
html.dark-theme .transaction-summary-grid .balance-text {
    color: #285DB8 !important;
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
            <span>⌂</span>
            <span class="nav-label">Dashboard</span>
        </a>
        <a href="${pageContext.request.contextPath}/transactions"
           class="active">
            <span>⇄</span>
            <span class="nav-label">Transactions</span>
        </a>
        <a href="${pageContext.request.contextPath}/budgets">
            <span>◎</span>
            <span class="nav-label">Budgets</span>
        </a>
        <a href="${pageContext.request.contextPath}/reports">
            <span>▥</span>
            <span class="nav-label">Reports</span>
        </a>
    </nav>

    <div class="sidebar-divider"></div>

    <nav class="sidebar-menu">
        <a href="${pageContext.request.contextPath}/settings.jsp">
            <span>⚙</span>
            <span class="nav-label">Settings</span>
        </a>
        <a href="${pageContext.request.contextPath}/index.jsp">
            <span>⇥</span>
            <span class="nav-label">Logout</span>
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
            <h1>My Transactions 💳</h1>
            <p>Manage and track all your income and expenses.</p>
        </div>
        <div class="welcome-date">
            💰 &nbsp; Your Financial Activity
        </div>
    </section>

    <!-- SUMMARY CARDS -->
    <section class="transaction-summary-grid">

        <div class="transaction-summary-card">
            <div class="summary-icon income-icon">↙</div>
            <div>
                <h3>Total Income</h3>
                <p class="income-text">
                    ₹<%= String.format("%,.2f", totalIncome) %>
                </p>
            </div>
        </div>

        <div class="transaction-summary-card">
            <div class="summary-icon expense-icon">↗</div>
            <div>
                <h3>Total Expenses</h3>
                <p class="expense-text">
                    ₹<%= String.format("%,.2f", totalExpenses) %>
                </p>
            </div>
        </div>

        <div class="transaction-summary-card">
            <div class="summary-icon balance-icon">✓</div>
            <div>
                <h3>Net Balance</h3>
                <p class="balance-text">
                    ₹<%= String.format("%,.2f", netBalance) %>
                </p>
            </div>
        </div>

    </section>

    <!-- TRANSACTION TABLE PANEL -->
    <section class="panel transaction-panel">

        <div class="panel-heading">
            <div>
                <h2>⇄ All Transactions</h2>
                <p class="transaction-heading-description">
                    View and manage your financial activities.
                </p>
            </div>

            <a href="${pageContext.request.contextPath}/add-transaction"
               class="add-transaction-btn">
                + Add Transaction
            </a>
        </div>

        <!-- SEARCH AND FILTERS -->
        <div class="transaction-filters">

            <input type="text"
                   id="searchInput"
                   placeholder="⌕ Search transaction...">

            <select id="typeFilter">
                <option value="all">All Types</option>
                <option value="income">Income</option>
                <option value="expense">Expense</option>
            </select>

            <select id="categoryFilter">
                <option value="all">All Categories</option>
                <c:forEach var="category" items="${categories}">
                    <option value="<c:out value='${category.categoryName}'/>">
                        <c:out value="${category.categoryName}"/>
                    </option>
                </c:forEach>
            </select>

        </div>

        <!-- TRANSACTION TABLE -->
        <div class="transaction-table-wrapper">

            <table class="transaction-table" id="transactionTable">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Title</th>
                        <th>Amount</th>
                        <th>Type</th>
                        <th>Date</th>
                        <th>Category</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="transaction" items="${transactions}">

                        <c:set var="typeLower"
                               value="${transaction.type == 'INCOME' ? 'income' : 'expense'}"/>

                        <tr data-type="${typeLower}"
                            data-category="${transaction.category.categoryName}">

                            <td class="transaction-id">
                                #<c:out value="${transaction.transactionId}"/>
                            </td>

                            <td class="transaction-title">
                                <c:out value="${transaction.title}"/>
                            </td>

                            <td class="${typeLower == 'income' ? 'amount-income' : 'amount-expense'}">
                                <c:choose>
                                    <c:when test="${typeLower == 'income'}">
                                        +₹<c:out value="${transaction.amount}"/>
                                    </c:when>
                                    <c:otherwise>
                                        -₹<c:out value="${transaction.amount}"/>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <c:choose>
                                    <c:when test="${typeLower == 'income'}">
                                        <span class="type-badge income-badge">
                                            Income
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="type-badge expense-badge">
                                            Expense
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <td>
                                <c:out value="${transaction.date}"/>
                            </td>

                            <td>
                                <span class="category-badge">
                                    <c:out value="${transaction.category.categoryName}"/>
                                </span>
                            </td>

                            <td class="transaction-actions">

                                <a class="transaction-action-btn edit-transaction-btn"
                                   href="${pageContext.request.contextPath}/transactions?action=edit&id=${transaction.transactionId}">
                                    Edit
                                </a>

                                <form class="delete-transaction-form"
                                      action="${pageContext.request.contextPath}/transactions"
                                      method="post"
                                      onsubmit="return confirm('Are you sure you want to delete this transaction?');">

                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="${transaction.transactionId}">

                                    <button type="submit"
                                            class="transaction-action-btn delete-transaction-btn">
                                        Delete
                                    </button>

                                </form>

                            </td>

                        </tr>

                    </c:forEach>

                    <c:if test="${empty transactions}">
                        <tr>
                            <td colspan="7" class="no-transactions">
                                No transactions available.
                                Click Add Transaction to add one.
                            </td>
                        </tr>
                    </c:if>

                </tbody>
            </table>

            <div id="emptyMessage" class="empty-message">
                No matching transactions found.
            </div>

        </div>
    </section>

    <div class="transaction-footer">
        Personal Expense Tracker &copy; 2026
    </div>

</main>

<!-- SEARCH AND FILTER JAVASCRIPT -->
<script>
const searchInput =
    document.getElementById("searchInput");

const typeFilter =
    document.getElementById("typeFilter");

const categoryFilter =
    document.getElementById("categoryFilter");

const rows = document.querySelectorAll(
    "#transactionTable tbody tr[data-type]"
);

const emptyMessage =
    document.getElementById("emptyMessage");

function filterTransactions() {

    const searchText =
        searchInput.value.toLowerCase().trim();

    const selectedType =
        typeFilter.value;

    const selectedCategory =
        categoryFilter.value;

    let visibleCount = 0;

    rows.forEach(function(row) {

        const rowText =
            row.textContent.toLowerCase();

        const rowType =
            row.dataset.type;

        const rowCategory =
            row.dataset.category;

        const matchesSearch =
            rowText.includes(searchText);

        const matchesType =
            selectedType === "all" ||
            rowType === selectedType;

        const matchesCategory =
            selectedCategory === "all" ||
            rowCategory === selectedCategory;

        if (matchesSearch && matchesType && matchesCategory) {
            row.style.display = "";
            visibleCount++;
        } else {
            row.style.display = "none";
        }

    });

    emptyMessage.style.display =
        (rows.length > 0 && visibleCount === 0)
            ? "block"
            : "none";
}

searchInput.addEventListener("input", filterTransactions);
typeFilter.addEventListener("change", filterTransactions);
categoryFilter.addEventListener("change", filterTransactions);

/* APPLY SAVED APPEARANCE PREFERENCES */
(function applySavedPreferences() {
    try {
        const theme = localStorage.getItem("expenseTracker_theme");
        const compactLayout = localStorage.getItem("expenseTracker_compactLayout");

        document.documentElement.classList.toggle(
            "dark-theme",
            theme === "dark"
        );

        document.documentElement.classList.toggle(
            "compact-layout",
            compactLayout === "true"
        );

    } catch (e) {
        console.log("Could not load saved preferences.");
    }
})();
</script>
<script src="${pageContext.request.contextPath}/js/theme.js?v=1"></script>
</body>
</html>
