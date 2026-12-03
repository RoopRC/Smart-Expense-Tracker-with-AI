
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>ExpenseTracker - Settings</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/dashboard.css?v=4">

    <style>
        /* SETTINGS LAYOUT */

        .settings-heading {
            margin: 25px 0;
        }

        .settings-heading h1 {
            color: #172554;
            font-size: 27px;
            margin-bottom: 8px;
        }

        .settings-heading p {
            color: #8794b4;
            font-size: 14px;
        }

        .settings-layout {
            display: grid;
            grid-template-columns: 245px minmax(0, 1fr);
            gap: 22px;
            align-items: start;
        }

        .settings-nav {
            background: white;
            border-radius: 14px;
            padding: 18px 12px;
            box-shadow: 0 4px 18px rgba(30,50,100,.06);
            position: sticky;
            top: 20px;
        }

        .settings-nav h3 {
            font-size: 12px;
            color: #9aa5bd;
            text-transform: uppercase;
            letter-spacing: 1px;
            padding: 5px 12px 12px;
        }

        .settings-nav a {
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
            color: #52617f;
            font-size: 13px;
            font-weight: 600;
            padding: 13px 12px;
            border-radius: 9px;
            margin-bottom: 5px;
            transition: .2s;
        }

        .settings-nav a:hover,
        .settings-nav a.active {
            background: #f0eaff;
            color: #8645f5;
        }

        .settings-nav .nav-icon {
            font-size: 18px;
            width: 23px;
            text-align: center;
        }

        .settings-content {
            display: flex;
            flex-direction: column;
            gap: 20px;
            min-width: 0;
        }

        .settings-card {
            background: white;
            border-radius: 14px;
            padding: 25px;
            box-shadow: 0 4px 18px rgba(30,50,100,.06);
            scroll-margin-top: 20px;
        }

        .settings-card-header {
            display: flex;
            align-items: center;
            gap: 13px;
            padding-bottom: 18px;
            border-bottom: 1px solid #edf0fa;
            margin-bottom: 5px;
        }

        .settings-card-icon {
            width: 43px;
            height: 43px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 21px;
            background: #f0eaff;
        }

        .settings-card-header h2 {
            font-size: 17px;
            color: #172554;
            margin: 0 0 5px;
        }

        .settings-card-header p {
            font-size: 12px;
            color: #8794b4;
            margin: 0;
        }

        .setting-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            padding: 19px 0;
            border-bottom: 1px solid #f0f2f8;
        }

        .setting-item:last-child {
            border-bottom: none;
        }

        .setting-item-info {
            min-width: 0;
        }

        .setting-item-info strong {
            display: block;
            font-size: 14px;
            color: #263657;
            margin-bottom: 6px;
        }

        .setting-item-info small {
            display: block;
            color: #8794b4;
            font-size: 12px;
            line-height: 1.5;
        }

        .setting-input select {
            min-width: 165px;
            padding: 10px 12px;
            border: 1px solid #dce2f0;
            border-radius: 8px;
            background: white;
            color: #263657;
            outline: none;
            cursor: pointer;
        }

        .setting-input select:focus {
            border-color: #8645f5;
        }

        /* TOGGLE */

        .toggle {
            position: relative;
            display: inline-block;
            width: 43px;
            height: 23px;
            flex-shrink: 0;
        }

        .toggle input {
            opacity: 0;
            width: 0;
            height: 0;
        }

        .toggle-slider {
            position: absolute;
            inset: 0;
            cursor: pointer;
            background: #dce2f0;
            border-radius: 30px;
            transition: .3s;
        }

        .toggle-slider:before {
            content: "";
            position: absolute;
            height: 17px;
            width: 17px;
            left: 3px;
            bottom: 3px;
            background: white;
            border-radius: 50%;
            transition: .3s;
        }

        .toggle input:checked + .toggle-slider {
            background: #8645f5;
        }

        .toggle input:checked + .toggle-slider:before {
            transform: translateX(20px);
        }

        /* INFO BOX */

        .settings-info-box {
            display: flex;
            gap: 13px;
            padding: 16px;
            border-radius: 10px;
            background: #f4f6ff;
            color: #52617f;
            font-size: 12px;
            line-height: 1.7;
            margin-top: 15px;
        }

        .settings-info-box span {
            font-size: 20px;
        }

        /* FOOTER */

        .settings-footer {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 15px;
            padding: 18px 0 10px;
            flex-wrap: wrap;
        }

        .settings-footer p {
            font-size: 12px;
            color: #8794b4;
            margin-right: auto;
        }

        .save-settings-btn {
            background: #8645f5;
            color: white;
            border: none;
            border-radius: 9px;
            padding: 13px 23px;
            font-weight: 600;
            cursor: pointer;
        }

        .save-settings-btn:hover {
            background: #7134dc;
        }

        .reset-settings-btn {
            background: white;
            border: 1px solid #dce2f0;
            color: #52617f;
            border-radius: 9px;
            padding: 12px 17px;
            cursor: pointer;
        }

        .settings-message {
            display: none;
            color: #13a47f;
            font-size: 13px;
            font-weight: 600;
            margin-top: 10px;
        }

        .settings-status {
            color: #13a47f;
            font-size: 12px;
            font-weight: 600;
        }

        /* =====================================
           GLOBAL DARK MODE
           ===================================== */

        body.dark-mode,
        body.settings-dark {
            background: #111827 !important;
            color: #e5e7eb;
        }

        body.dark-mode .dashboard-main,
        body.settings-dark .dashboard-main {
            background: #111827 !important;
        }

        /* SIDEBAR - SAME AS TRANSACTIONS */

        body.dark-mode .dashboard-sidebar,
        body.settings-dark .dashboard-sidebar {
            background: #1e293b !important;
            background-image: none !important;
            border-right: 1px solid #334155 !important;
        }

        body.dark-mode .dashboard-sidebar .brand-name,
        body.settings-dark .dashboard-sidebar .brand-name {
            color: #f1f5f9 !important;
        }

        body.dark-mode .dashboard-sidebar .brand-tagline,
        body.settings-dark .dashboard-sidebar .brand-tagline {
            color: #aab9e8 !important;
        }

        body.dark-mode .dashboard-sidebar .sidebar-menu a,
        body.settings-dark .dashboard-sidebar .sidebar-menu a {
            color: #e2e8f0 !important;
        }

        body.dark-mode .dashboard-sidebar .sidebar-menu a:hover,
        body.settings-dark .dashboard-sidebar .sidebar-menu a:hover {
            background: #334155 !important;
            color: white !important;
        }

        body.dark-mode .dashboard-sidebar .sidebar-menu a.active,
        body.settings-dark .dashboard-sidebar .sidebar-menu a.active {
            background: linear-gradient(
                135deg,
                #7838f5,
                #5132c5
            ) !important;
            color: white !important;
            box-shadow: 0 8px 22px rgba(91,58,220,.3);
        }

        body.dark-mode .dashboard-sidebar .sidebar-divider,
        body.settings-dark .dashboard-sidebar .sidebar-divider {
            background: #334155 !important;
        }

        body.dark-mode .dashboard-sidebar .sidebar-promo,
        body.settings-dark .dashboard-sidebar .sidebar-promo {
            background: linear-gradient(
                145deg,
                #243449,
                #17263b
            ) !important;
            border: 1px solid #334155 !important;
        }

        /* SETTINGS DARK MODE */

        body.settings-dark .settings-heading h1,
        body.settings-dark .settings-card-header h2,
        body.settings-dark .setting-item-info strong {
            color: #f3f4f6 !important;
        }

        body.settings-dark .settings-heading p,
        body.settings-dark .settings-card-header p,
        body.settings-dark .setting-item-info small,
        body.settings-dark .settings-footer p {
            color: #9ca3af !important;
        }

        body.settings-dark .settings-card,
        body.settings-dark .settings-nav {
            background: #1f2937 !important;
            box-shadow: 0 4px 18px rgba(0,0,0,.2);
        }

        body.settings-dark .settings-card-header,
        body.settings-dark .setting-item {
            border-color: #374151 !important;
        }

        body.settings-dark .setting-input select,
        body.settings-dark .reset-settings-btn {
            background: #374151 !important;
            color: #f3f4f6 !important;
            border-color: #4b5563 !important;
        }

        body.settings-dark .settings-nav h3 {
            color: #9ca3af !important;
        }

        body.settings-dark .settings-nav a {
            color: #d1d5db !important;
        }

        body.settings-dark .settings-nav a:hover,
        body.settings-dark .settings-nav a.active {
            background: #3b2c5e !important;
            color: #c4a7ff !important;
        }

        body.settings-dark .settings-info-box {
            background: #263449 !important;
            color: #d1d5db !important;
        }

        /* COMPACT LAYOUT */

        body.settings-compact .settings-card {
            padding: 16px;
        }

        body.settings-compact .setting-item {
            padding: 11px 0;
        }

        body.settings-compact .settings-content {
            gap: 12px;
        }

        body.settings-compact .settings-layout {
            gap: 14px;
        }

        body.settings-compact .settings-nav {
            padding: 12px;
        }

        /* RESPONSIVE */

        @media(max-width: 950px) {
            .settings-layout {
                grid-template-columns: 1fr;
            }

            .settings-nav {
                position: static;
                display: flex;
                flex-wrap: wrap;
                gap: 5px;
            }

            .settings-nav h3 {
                width: 100%;
            }

            .settings-nav a {
                margin: 0;
            }
        }

        @media(max-width: 600px) {
            .settings-card {
                padding: 17px;
            }

            .setting-item {
                align-items: flex-start;
                flex-direction: column;
                gap: 12px;
            }

            .setting-input,
            .setting-input select {
                width: 100%;
            }

            .settings-footer button {
                flex: 1;
            }
        }
        
    
/* =====================================
   SETTINGS MENU - FULL WIDTH HORIZONTAL
===================================== */

.settings-layout {
    display: flex !important;
    flex-direction: column !important;
    width: 100% !important;
    gap: 22px !important;
    align-items: stretch !important;
}

/* Horizontal navigation tiles */
.settings-nav {
    position: static !important;
    width: 100% !important;
    box-sizing: border-box;
    display: grid !important;
    grid-template-columns: repeat(3, minmax(0, 1fr)) !important;
    align-items: stretch !important;
    gap: 12px !important;
    padding: 14px !important;
    margin: 0 !important;
    border-radius: 14px !important;
}

.settings-nav h3 {
    display: none !important;
}

.settings-nav a {
    flex: none !important;
    display: flex !important;
    justify-content: center !important;
    align-items: center !important;
    gap: 9px !important;
    min-width: 0 !important;
    padding: 15px 10px !important;
    margin: 0 !important;
    white-space: nowrap !important;
    text-align: center !important;
    border-radius: 10px !important;
    border: 1px solid transparent !important;
    transition: transform .18s ease, box-shadow .18s ease, border-color .18s ease !important;
}

/* Light pastel tile colors */
.settings-nav a:nth-of-type(1) {
    background: #eaf4ff !important;
    color: #35658f !important;
    border-color: #d5e9fb !important;
}
.settings-nav a:nth-of-type(2) {
    background: #f2eaff !important;
    color: #7851a9 !important;
    border-color: #e4d8fb !important;
}
.settings-nav a:nth-of-type(3) {
    background: #fff4e6 !important;
    color: #a16b32 !important;
    border-color: #f7e3c8 !important;
}


.settings-nav a:hover {
    transform: translateY(-2px) !important;
    box-shadow: 0 5px 13px rgba(30, 50, 100, .08) !important;
}

.settings-nav a.active {
    box-shadow: inset 0 0 0 2px rgba(105, 90, 160, .16) !important;
    filter: saturate(1.05) !important;
}

/* Dark-mode navigation tiles stay soft but readable */
body.settings-dark .settings-nav a:nth-of-type(1) {
    background: #23384c !important;
    color: #b9ddff !important;
    border-color: #36536d !important;
}
body.settings-dark .settings-nav a:nth-of-type(2) {
    background: #332849 !important;
    color: #d7c4ff !important;
    border-color: #4d3b69 !important;
}
body.settings-dark .settings-nav a:nth-of-type(3) {
    background: #443528 !important;
    color: #ffe0b7 !important;
    border-color: #6a5136 !important;
}

body.settings-dark .settings-nav a:hover,
body.settings-dark .settings-nav a.active {
    filter: brightness(1.12) !important;
    box-shadow: inset 0 0 0 2px rgba(255,255,255,.1) !important;
}

/* Full-width settings content and cards */
.settings-content {
    width: 100% !important;
    max-width: 100% !important;
    min-width: 0 !important;
}
.settings-card {
    width: 100%;
    box-sizing: border-box;
}

/* Responsive: keep 4 in one line when space allows, wrap to 2 columns on narrow screens */
@media (max-width: 750px) {
    .settings-nav {
        grid-template-columns: repeat(2, minmax(0, 1fr)) !important;
    }
}
@media (max-width: 420px) {
    .settings-nav a {
        white-space: normal !important;
        font-size: 12px !important;
        padding: 12px 8px !important;
    }
}

    
        /* Settings hero: match the Financial Reports blue-to-purple gradient */
        .settings-heading {
            margin: 0 0 28px !important;
            min-height: 155px;
            box-sizing: border-box;
            padding: 38px 36px;
            border-radius: 20px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            background: linear-gradient(110deg, #0f478f 0%, #1b55bd 55%, #842ce3 100%) !important;
        }
        .settings-heading h1 {
            color: #ffffff !important;
            font-size: 38px !important;
            line-height: 1.2;
        }
        .settings-heading p {
            color: #ffffff !important;
            font-size: 16px !important;
            margin: 8px 0 0;
        }
        @media (max-width: 768px) {
            .settings-heading {
                min-height: 130px;
                padding: 28px 22px;
            }
            .settings-heading h1 {
                font-size: 30px !important;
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
            <span>⌂</span>
            <span class="nav-label">Dashboard</span>
        </a>

        <a href="${pageContext.request.contextPath}/transactions">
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

        <a href="${pageContext.request.contextPath}/settings.jsp"
           class="active">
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

    <div class="settings-heading">
        <h1>Settings ⚙️</h1>
        <p>Manage your preferences and customize your ExpenseTracker.</p>
    </div>

    <form id="settingsForm">

        <div class="settings-layout">

            <!-- SETTINGS NAVIGATION -->

            <nav class="settings-nav">

                <a href="#general" class="active">
                    <span class="nav-icon">🌍</span> General
                </a>

                <a href="#appearance">
                    <span class="nav-icon">🎨</span> Appearance
                </a>

                <a href="#data">
                    <span class="nav-icon">💾</span> Data & Privacy
                </a>

            </nav>

            <div class="settings-content">

                <!-- GENERAL SETTINGS -->

                <section class="settings-card" id="general">

                    <div class="settings-card-header">
                        <div class="settings-card-icon">🌍</div>
                        <div>
                            <h2>General Preferences</h2>
                            <p>Manage your basic application preferences.</p>
                        </div>
                    </div>

                    <div class="setting-item">

                        <div class="setting-item-info">
                            <strong>Currency</strong>
                            <small>Choose the currency used when displaying amounts.</small>
                        </div>

                        <div class="setting-input">
                            <select id="currency">
                                <option value="INR">₹ INR - Indian Rupee</option>
                                <option value="USD">$ USD - US Dollar</option>
                                <option value="EUR">€ EUR - Euro</option>
                                <option value="GBP">£ GBP - British Pound</option>
                                <option value="JPY">¥ JPY - Japanese Yen</option>
                            </select>
                        </div>

                    </div>

                    <div class="setting-item">

                        <div class="setting-item-info">
                            <strong>Date Format</strong>
                            <small>Choose how transaction dates should be displayed.</small>
                        </div>

                        <div class="setting-input">
                            <select id="dateFormat">
                                <option value="yyyy-mm-dd">YYYY-MM-DD</option>
                                <option value="dd-mm-yyyy">DD-MM-YYYY</option>
                                <option value="mm-dd-yyyy">MM-DD-YYYY</option>
                            </select>
                        </div>

                    </div>

                </section>

                <!-- APPEARANCE SETTINGS -->

                <section class="settings-card" id="appearance">

                    <div class="settings-card-header">
                        <div class="settings-card-icon">🎨</div>
                        <div>
                            <h2>Appearance</h2>
                            <p>Customize how your application looks.</p>
                        </div>
                    </div>

                    <div class="setting-item">

                        <div class="setting-item-info">
                            <strong>Display Theme</strong>
                            <small>Select your preferred application theme.</small>
                        </div>

                        <div class="setting-input">
                            <select id="theme">
                                <option value="light">☀ Light Mode</option>
                                <option value="dark">🌙 Dark Mode</option>
                            </select>
                        </div>

                    </div>

                    <div class="setting-item">

                        <div class="setting-item-info">
                            <strong>Compact Layout</strong>
                            <small>Use a more compact spacing for content.</small>
                        </div>

                        <label class="toggle">
                            <input type="checkbox" id="compactLayout">
                            <span class="toggle-slider"></span>
                        </label>

                    </div>

                    <div class="settings-info-box">
                        <span>💡</span>
                        <div>
                            Your selected theme is saved in this browser.
                            It will be applied across pages that load the
                            shared theme.js file.
                        </div>
                    </div>

                </section>

                <!-- DATA AND PRIVACY -->

                <section class="settings-card" id="data">

                    <div class="settings-card-header">
                        <div class="settings-card-icon">💾</div>
                        <div>
                            <h2>Data & Privacy</h2>
                            <p>Information about your stored financial records.</p>
                        </div>
                    </div>

                    <div class="setting-item">

                        <div class="setting-item-info">
                            <strong>Application Type</strong>
                            <small>Your current ExpenseTracker configuration.</small>
                        </div>

                        <span style="font-size:13px;color:#52617f;">
                            Single User
                        </span>

                    </div>

                    <div class="setting-item">

                        <div class="setting-item-info">
                            <strong>Financial Records</strong>
                            <small>Transactions, categories and budgets are stored in your database.</small>
                        </div>

                        <span class="settings-status">
                            ● Database
                        </span>

                    </div>

                    <div class="settings-info-box">
                        <span>🔒</span>
                        <div>
                            Your financial records are not modified by saving
                            these preferences. No transaction or budget data
                            will be deleted from this Settings page.
                        </div>
                    </div>

                </section>

                <!-- SAVE AND RESET -->

                <div class="settings-footer">

                    <p>Your preferences are saved in this browser.</p>

                    <button type="button"
                            class="reset-settings-btn"
                            id="resetSettings">
                        Reset Preferences
                    </button>

                    <button type="submit" class="save-settings-btn">
                        💾 Save Changes
                    </button>

                </div>

                <div id="settingsMessage"
                     class="settings-message"
                     aria-live="polite">
                    ✓ Your preferences have been saved successfully!
                </div>

            </div>

        </div>

    </form>

</main>

<!-- SETTINGS JAVASCRIPT -->

<script>

document.addEventListener("DOMContentLoaded", function () {

    const settingIds = [
        "currency",
        "dateFormat",
        "theme",
        "compactLayout"
    ];

    const form = document.getElementById("settingsForm");
    const message = document.getElementById("settingsMessage");

    const defaults = {
        currency: "INR",
        dateFormat: "yyyy-mm-dd",
        theme: "light",
        compactLayout: false
    };

    /* APPLY THEME */

    function applyAppearance() {

        const darkMode =
            document.getElementById("theme").value === "dark";

        const compact =
            document.getElementById("compactLayout").checked;

        document.body.classList.toggle("dark-mode", darkMode);

        document.body.classList.toggle("settings-dark", darkMode);

        document.body.classList.toggle("settings-compact", compact);

        document.documentElement.setAttribute(
            "data-theme",
            darkMode ? "dark" : "light"
        );
    }

    /* LOAD SAVED SETTINGS */

    function loadSettings() {

        settingIds.forEach(function (id) {

            const element = document.getElementById(id);

            const savedValue =
                localStorage.getItem("expenseTracker_" + id);

            if (savedValue !== null) {

                if (element.type === "checkbox") {
                    element.checked = savedValue === "true";
                } else {
                    element.value = savedValue;
                }

            } else {

                const defaultValue = defaults[id];

                if (element.type === "checkbox") {
                    element.checked = defaultValue;
                } else {
                    element.value = defaultValue;
                }

            }

        });

        applyAppearance();
    }

    /* SAVE SETTINGS */

    function saveSettings() {

        settingIds.forEach(function (id) {

            const element = document.getElementById(id);

            const value = element.type === "checkbox"
                ? element.checked
                : element.value;

            localStorage.setItem(
                "expenseTracker_" + id,
                value
            );

        });

        applyAppearance();
    }

    /* SHOW MESSAGE */

    function showMessage(text) {

        message.textContent = text;
        message.style.display = "block";

        clearTimeout(window.settingsMessageTimer);

        window.settingsMessageTimer = setTimeout(function () {
            message.style.display = "none";
        }, 3500);
    }

    /* SAVE BUTTON */

    form.addEventListener("submit", function (event) {

        event.preventDefault();

        saveSettings();

        showMessage(
            "✓ Your preferences have been saved successfully!"
        );

    });

    /* RESET BUTTON */

    document.getElementById("resetSettings")
        .addEventListener("click", function () {

            if (!confirm("Reset all Settings preferences to their defaults?")) {
                return;
            }

            settingIds.forEach(function (id) {

                localStorage.removeItem("expenseTracker_" + id);

            });

            form.reset();

            loadSettings();

            showMessage("✓ Preferences have been reset.");

        });

    /* LIVE THEME PREVIEW */

    document.getElementById("theme")
        .addEventListener("change", applyAppearance);

    document.getElementById("compactLayout")
        .addEventListener("change", applyAppearance);

    /* SETTINGS NAVIGATION */

    const navLinks = document.querySelectorAll(".settings-nav a");

    navLinks.forEach(function (link) {

        link.addEventListener("click", function () {

            navLinks.forEach(function (item) {
                item.classList.remove("active");
            });

            link.classList.add("active");

        });

    });

    /* INITIALIZE */

    loadSettings();

});

</script>

<!-- GLOBAL THEME SCRIPT -->

<script src="${pageContext.request.contextPath}/js/theme.js?v=1"></script>
</body>
</html>
