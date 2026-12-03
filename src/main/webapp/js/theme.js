
(function () {
    const THEME_KEY = "expenseTracker_theme";
    const COMPACT_KEY = "expenseTracker_compactLayout";

    function applyTheme() {
        const theme = localStorage.getItem(THEME_KEY) || "light";
        const compact = localStorage.getItem(COMPACT_KEY) === "true";

        document.body.classList.toggle("dark-mode", theme === "dark");
        document.body.classList.toggle("settings-dark", theme === "dark");
        document.body.classList.toggle("settings-compact", compact);

        document.documentElement.setAttribute("data-theme", theme);
    }

    // Apply theme immediately when the page loads.
    applyTheme();

    // Keep theme synchronized if changed in another browser tab.
    window.addEventListener("storage", function (event) {
        if (event.key === THEME_KEY || event.key === COMPACT_KEY) {
            applyTheme();
        }
    });

})();
