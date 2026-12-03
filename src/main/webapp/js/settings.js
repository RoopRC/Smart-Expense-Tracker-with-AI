
(function () {
    const settings = {
        theme: localStorage.getItem("expenseTracker_theme") || "light",
        compactLayout: localStorage.getItem("expenseTracker_compactLayout") === "true"
    };

    function applySettings() {
        document.body.classList.toggle(
            "app-dark",
            settings.theme === "dark"
        );

        document.body.classList.toggle(
            "app-compact",
            settings.compactLayout
        );
    }

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", applySettings);
    } else {
        applySettings();
    }
})();
