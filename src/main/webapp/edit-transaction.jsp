
<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.util.List,entity.Category" %>
<%@ page import="entity.Transaction" %>
<%
    Transaction transaction = (Transaction) request.getAttribute("transaction");
    List<Category> categories = (List<Category>) request.getAttribute("categories");
    if (transaction == null) {
        response.sendRedirect(request.getContextPath() + "/transactions");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Edit Transaction - ExpenseTracker</title>

    <!-- Reuse the exact dashboard stylesheet -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/dashboard.css?v=3">

    <style>
        /* Edit Transaction page - styled to match Add Transaction */

        .transaction-form-card {
            background: rgba(255,255,255,.96);
            border: 1px solid #e7e7fb;
            border-radius: 19px;
            padding: 30px;
            box-shadow: 0 5px 18px rgba(43,53,113,.055);
        }

        .form-heading {
            margin-bottom: 25px;
        }

        .form-heading h2 {
            font-size: 22px;
            color: #172554;
            margin-bottom: 8px;
        }

        .form-heading p {
            color: #8794b4;
            font-size: 14px;
        }

        .type-selector {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-bottom: 27px;
        }

        .type-option {
            position: relative;
        }

        .type-option input {
            position: absolute;
            opacity: 0;
        }

        .type-option label {
            display: block;
            padding: 16px;
            text-align: center;
            border: 2px solid #e1e7f5;
            border-radius: 13px;
            cursor: pointer;
            color: #71809e;
            font-weight: 700;
            transition: .2s;
        }

        .type-option input:checked + label {
            border-color: #3976ff;
            background: #eff4ff;
            color: #2463eb;
        }

        .type-option input:focus-visible + label {
            outline: 2px solid #2463eb;
            outline-offset: 3px;
        }

        /* Pastel transaction type colors - same as Add Transaction */
        #income + label {
            background: #E8F7EE !important;
            color: #25834D !important;
            border: 2px solid #B9E5C9 !important;
        }

        #income:checked + label {
            background: #D5F1E0 !important;
            color: #176B3A !important;
            border: 2px solid #78C99A !important;
            box-shadow: 0 3px 10px rgba(37,131,77,.10);
        }

        #expense + label {
            background: #FFF0EA !important;
            color: #C5654C !important;
            border: 2px solid #F2C6B8 !important;
        }

        #expense:checked + label {
            background: #FFE2D8 !important;
            color: #AD4933 !important;
            border: 2px solid #EBA18D !important;
            box-shadow: 0 3px 10px rgba(197,101,76,.10);
        }

        #income + label:hover {
            background: #DDF3E5 !important;
        }

        #expense + label:hover {
            background: #FFE8DF !important;
        }

        .type-option label {
            transition: background .2s ease, color .2s ease, border-color .2s ease, box-shadow .2s ease !important;
        }

        #income:focus-visible + label,
        #expense:focus-visible + label {
            outline: 2px solid #8261ec;
            outline-offset: 3px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 22px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            min-width: 0;
        }

        .full-width {
            grid-column: 1 / -1;
        }

        .form-group label {
            font-size: 14px;
            font-weight: 700;
            color: #263657;
            margin-bottom: 10px;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 14px;
            border: 1px solid #e1e7f5;
            border-radius: 10px;
            background: #fff;
            color: #263657;
            font-family: inherit;
            font-size: 14px;
            outline: none;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            border-color: #3976ff;
            box-shadow: 0 0 0 3px rgba(57,118,255,.10);
        }

        .form-group textarea {
            min-height: 110px;
            resize: vertical;
        }

        .hint {
            color: #8794b4;
            font-size: 12px;
            margin-top: 7px;
        }

        .form-actions {
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            margin-top: 28px;
        }

        .form-btn {
            display: inline-block;
            border: none;
            border-radius: 10px;
            padding: 13px 23px;
            font-family: inherit;
            font-size: 13px;
            font-weight: 700;
            text-decoration: none;
            cursor: pointer;
            transition: .2s;
        }

        .cancel-btn {
            background: #edf0fa;
            color: #52617e;
        }

        .cancel-btn:hover {
            background: #dfe4f2;
        }

        .save-btn {
            color: white;
            background: linear-gradient(110deg, #7438f6, #4934bb);
            box-shadow: 0 5px 13px rgba(91,58,220,.2);
        }

        .save-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 18px rgba(91,58,220,.3);
        }

        .footer-note {
            text-align: center;
            color: #8794b4;
            font-size: 11px;
            margin-top: 22px;
            padding-bottom: 10px;
        }

        @media (max-width: 600px) {
            .transaction-form-card {
                padding: 20px;
            }

            .form-grid {
                grid-template-columns: 1fr;
                gap: 18px;
            }

            .full-width {
                grid-column: auto;
            }

            .type-selector {
                gap: 9px;
            }

            .type-option label {
                padding: 13px 8px;
                font-size: 13px;
            }

            .form-actions {
                flex-direction: column-reverse;
            }

            .form-btn {
                width: 100%;
                text-align: center;
            }
        }
    </style>
</head>

<body class="dashboard-page">

<!-- EXACT SAME FIXED SIDEBAR AS DASHBOARD -->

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

        <a href="#">
            <span>⚙</span>
            <span class="nav-label">Settings</span>
        </a>

        <a href="${pageContext.request.contextPath}/index.jsp">
            <span>⇥</span>
            <span class="nav-label">Logout</span>
        </a>

    </nav>

    <div class="sidebar-promo">
        <div class="promo-illustration">🌱💰</div>

        <h3>Save Today,<br>Secure Tomorrow</h3>

        <a href="${pageContext.request.contextPath}/budgets">
            Stay On Track ✨
        </a>
    </div>

</aside>


<!-- MAIN CONTENT -->

<main class="dashboard-main">


    <!-- Page banner -->
    <section class="welcome-banner">

        <div>
            <h1>Edit Transaction ✏️</h1>
            <p>Update your income and expenses to keep your records accurate.</p>
        </div>

        <div class="welcome-date">
            💰 &nbsp; Manage Your Money
        </div>

    </section>


    <!-- Transaction form -->
    <section class="transaction-form-card">

        <div class="form-heading">
            <h2>Transaction Details</h2>
            <p>Update the details below and save your changes.</p>
        </div>

        <form id="transactionForm"
              action="${pageContext.request.contextPath}/transactions"
              method="post">

            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" value="<%= transaction.getTransactionId() %>">

            <!-- Transaction type -->
            <div class="type-selector">

                <div class="type-option">

                    <input type="radio"
                           name="type"
                           id="income"
                           value="INCOME"
                           <%= "INCOME".equalsIgnoreCase(transaction.getType()) ? "checked" : "" %>
                           required>

                    <label for="income">+ Income</label>

                </div>

                <div class="type-option">

                    <input type="radio"
                           name="type"
                           id="expense"
                           value="EXPENSE"
                           <%= "EXPENSE".equalsIgnoreCase(transaction.getType()) ? "checked" : "" %>>

                    <label for="expense">− Expense</label>

                </div>

            </div>


            <div class="form-grid">

                <!-- Title -->
                <div class="form-group full-width">

                    <label for="title">Transaction Title *</label>

                    <input type="text"
                           id="title"
                           name="title"
                           placeholder="e.g. Grocery shopping, Monthly salary"
                           maxlength="100"
                           value="<%= transaction.getTitle() %>"
                           required>

                </div>


                <!-- Amount -->
                <div class="form-group">

                    <label for="amount">Amount (₹) *</label>

                    <input type="number"
                           id="amount"
                           name="amount"
                           placeholder="Enter amount"
                           min="0.01"
                           step="0.01"
                           value="<%= transaction.getAmount() %>"
                           required>

                    <span class="hint">
                        Enter an amount greater than zero.
                    </span>

                </div>


                <!-- Category -->
                <div class="form-group">

                    <label for="categoryId">Category *</label>

                    <select id="categoryId"
                            name="categoryId"
                            required>

                        <option value="">-- Select Category --</option>

                        <%
                            if (categories != null) {
                                for (Category category : categories) {
                        %>

                            <option value="<%= category.getCategoryId() %>"
                                <%= transaction.getCategory() != null && transaction.getCategory().getCategoryId() == category.getCategoryId() ? "selected" : "" %>>
                                <%= category.getCategoryName() %>
                            </option>

                        <%
                                }
                            }
                        %>

                    </select>

                </div>


                <!-- Date -->
                <div class="form-group">

                    <label for="date">Transaction Date *</label>

                    <input type="date"
                           id="date"
                           name="date"
                           value="<%= transaction.getDate() %>"
                           required>

                </div>


                <!-- Notes -->
                <div class="form-group full-width">

                    <label for="notes">Notes (Optional)</label>

                    <textarea id="notes"
                              name="notes"
                              placeholder="Add any additional details..."
                              maxlength="255"><%= transaction.getNotes() != null ? transaction.getNotes() : "" %></textarea>

                </div>

            </div>


            <!-- Buttons -->
            <div class="form-actions">

                <a href="${pageContext.request.contextPath}/transactions"
                   class="form-btn cancel-btn">
                    Cancel
                </a>

                <button type="submit"
                        class="form-btn save-btn">
                    Update Transaction
                </button>

            </div>

        </form>

    </section>


    <p class="footer-note">
        Personal Expense Tracker © 2026
    </p>

</main>


<script src="${pageContext.request.contextPath}/js/theme.js?v=1"></script>
</body>
</html>
