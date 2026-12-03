
package servlet;

import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.YearMonth;
import java.time.format.TextStyle;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import entity.Transaction;
import service.ExpenseService;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private ExpenseService expenseService;

    @Override
    public void init() throws ServletException {
        expenseService = new ExpenseService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            // 1. Fetch all transactions
            List<Transaction> transactions =
                    expenseService.getAllTransactions();

            if (transactions == null) {
                transactions = new ArrayList<>();
            }

            request.setAttribute("transactions", transactions);

            // 2. Calculate financial summary
            BigDecimal totalIncome = BigDecimal.ZERO;
            BigDecimal totalExpenses = BigDecimal.ZERO;
            BigDecimal monthlyExpenses = BigDecimal.ZERO;

            YearMonth currentMonth = YearMonth.now();

            for (Transaction transaction : transactions) {

                if (transaction.getAmount() == null) {
                    continue;
                }

                if ("INCOME".equalsIgnoreCase(transaction.getType())) {

                    totalIncome = totalIncome.add(
                            transaction.getAmount());

                } else if ("EXPENSE".equalsIgnoreCase(
                        transaction.getType())) {

                    totalExpenses = totalExpenses.add(
                            transaction.getAmount());

                    if (transaction.getDate() != null &&
                        YearMonth.from(transaction.getDate())
                                .equals(currentMonth)) {

                        monthlyExpenses = monthlyExpenses.add(
                                transaction.getAmount());
                    }
                }
            }

            BigDecimal balance = totalIncome.subtract(totalExpenses);

            request.setAttribute("totalIncome", totalIncome);
            request.setAttribute("totalExpenses", totalExpenses);
            request.setAttribute("balance", balance);
            request.setAttribute("monthlyExpenses", monthlyExpenses);

            // 3. Category-wise expense calculation
            Map<String, BigDecimal> categoryTotals =
                    new LinkedHashMap<>();

            // 4. Monthly income and expense calculation
            List<Map<String, Object>> monthlyTrend =
                    new ArrayList<>();

            for (int i = 5; i >= 0; i--) {

                YearMonth month = currentMonth.minusMonths(i);

                BigDecimal monthIncome = BigDecimal.ZERO;
                BigDecimal monthExpenses = BigDecimal.ZERO;

                for (Transaction transaction : transactions) {

                    if (transaction.getDate() == null ||
                        transaction.getAmount() == null) {
                        continue;
                    }

                    YearMonth transactionMonth =
                            YearMonth.from(transaction.getDate());

                    if (!transactionMonth.equals(month)) {
                        continue;
                    }

                    if ("INCOME".equalsIgnoreCase(transaction.getType())) {

                        monthIncome = monthIncome.add(
                                transaction.getAmount());

                    } else if ("EXPENSE".equalsIgnoreCase(
                            transaction.getType())) {

                        monthExpenses = monthExpenses.add(
                                transaction.getAmount());
                    }
                }

                Map<String, Object> monthData =
                        new LinkedHashMap<>();

                monthData.put("month",
                        month.getMonth().getDisplayName(
                                TextStyle.SHORT, Locale.ENGLISH));

                monthData.put("income", monthIncome);
                monthData.put("expenses", monthExpenses);

                monthlyTrend.add(monthData);
            }

            // 5. Calculate category totals for current month
            for (Transaction transaction : transactions) {

                if (transaction.getDate() == null ||
                    transaction.getAmount() == null) {
                    continue;
                }

                YearMonth transactionMonth =
                        YearMonth.from(transaction.getDate());

                if (!transactionMonth.equals(currentMonth)) {
                    continue;
                }

                if ("EXPENSE".equalsIgnoreCase(transaction.getType())) {

                    String categoryName = "Other";

                    if (transaction.getCategory() != null &&
                        transaction.getCategory().getCategoryName() != null) {

                        categoryName =
                                transaction.getCategory().getCategoryName();
                    }

                    BigDecimal oldAmount =
                            categoryTotals.getOrDefault(
                                    categoryName, BigDecimal.ZERO);

                    categoryTotals.put(
                            categoryName,
                            oldAmount.add(transaction.getAmount()));
                }
            }

            // 6. Prepare category chart data
            List<Map<String, Object>> categoryData =
                    new ArrayList<>();

            String[] chartColors = {
                "#4784f5",
                "#8849f5",
                "#ffae45",
                "#27c99b",
                "#f45b83",
                "#16a6b8"
            };

            int colorIndex = 0;

            for (Map.Entry<String, BigDecimal> entry
                    : categoryTotals.entrySet()) {

                BigDecimal amount = entry.getValue();

                int percentage = 0;

                if (monthlyExpenses.compareTo(BigDecimal.ZERO) > 0) {

                    percentage = amount
                            .multiply(BigDecimal.valueOf(100))
                            .divide(monthlyExpenses, 0,
                                    RoundingMode.HALF_UP)
                            .intValue();
                }

                Map<String, Object> category =
                        new LinkedHashMap<>();

                category.put("name", entry.getKey());
                category.put("amount", amount);
                category.put("percentage", percentage);

                category.put("color",
                        chartColors[colorIndex % chartColors.length]);

                categoryData.add(category);

                colorIndex++;
            }

            // 7. Send chart information to dashboard.jsp
            request.setAttribute("categoryData", categoryData);
            request.setAttribute("monthlyTrend", monthlyTrend);

            request.setAttribute("currentMonth",
                    currentMonth.getMonth().getDisplayName(
                            TextStyle.FULL, Locale.ENGLISH));

            // 8. Open dashboard
            request.getRequestDispatcher("/dashboard.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            throw new ServletException(
                    "Unable to load dashboard", e);
        }
    }

    @Override
    public void destroy() {
        // Hibernate SessionFactory is shared by the application.
        // Do not close it here.
    }
}
