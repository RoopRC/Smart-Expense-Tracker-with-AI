
package servlet;

import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import entity.Transaction;
import entity.Category;
import service.ExpenseService;

@WebServlet("/reports")
public class ReportServlet extends HttpServlet {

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
            // Read selected month from the browser.
            String monthParameter = request.getParameter("month");

            YearMonth selectedMonth;

            if (monthParameter == null || monthParameter.isEmpty()) {
                selectedMonth = YearMonth.now();
            } else {
                selectedMonth = YearMonth.parse(monthParameter);
            }

            int selectedYear = selectedMonth.getYear();

            List<Transaction> allTransactions =
                    expenseService.getAllTransactions();

            List<Category> categories =
                    expenseService.getAllCategories();

            BigDecimal totalIncome = BigDecimal.ZERO;
            BigDecimal totalExpenses = BigDecimal.ZERO;

            // Category-wise expense totals.
            Map<Integer, BigDecimal> categoryTotals = new HashMap<>();

            // Monthly expense trend for the selected year.
            Map<Integer, BigDecimal> monthlyTrend = new HashMap<>();

            for (int month = 1; month <= 12; month++) {
                monthlyTrend.put(month, BigDecimal.ZERO);
            }

            // Filter transactions for the selected month.
            List<Transaction> monthlyTransactions =
                    new java.util.ArrayList<>();

            for (Transaction transaction : allTransactions) {

                if (transaction.getDate() == null ||
                    transaction.getAmount() == null) {
                    continue;
                }

                LocalDate transactionDate = transaction.getDate();

                // Calculate yearly monthly expense trend.
                if (transactionDate.getYear() == selectedYear &&
                    "EXPENSE".equalsIgnoreCase(transaction.getType())) {

                    int monthNumber = transactionDate.getMonthValue();

                    BigDecimal oldValue = monthlyTrend.get(monthNumber);

                    monthlyTrend.put(
                        monthNumber,
                        oldValue.add(transaction.getAmount())
                    );
                }

                // Only selected-month transactions below.
                if (!YearMonth.from(transactionDate).equals(selectedMonth)) {
                    continue;
                }

                monthlyTransactions.add(transaction);

                if ("INCOME".equalsIgnoreCase(transaction.getType())) {

                    totalIncome = totalIncome.add(transaction.getAmount());

                } else if ("EXPENSE".equalsIgnoreCase(transaction.getType())) {

                    totalExpenses = totalExpenses.add(transaction.getAmount());

                    if (transaction.getCategory() != null) {

                        int categoryId =
                                transaction.getCategory().getCategoryId();

                        BigDecimal oldValue = categoryTotals.getOrDefault(
                                categoryId, BigDecimal.ZERO);

                        categoryTotals.put(
                                categoryId,
                                oldValue.add(transaction.getAmount())
                        );
                    }
                }
            }

            // Calculate savings.
            BigDecimal netSavings = totalIncome.subtract(totalExpenses);

            // Calculate savings percentage.
            BigDecimal savingsPercentage = BigDecimal.ZERO;

            if (totalIncome.compareTo(BigDecimal.ZERO) > 0) {
                savingsPercentage = netSavings
                        .multiply(BigDecimal.valueOf(100))
                        .divide(totalIncome, 2,
                                java.math.RoundingMode.HALF_UP);
            }

            // Find maximum category expense for progress bars.
            BigDecimal maximumCategoryExpense = BigDecimal.ZERO;

            for (BigDecimal amount : categoryTotals.values()) {
                if (amount.compareTo(maximumCategoryExpense) > 0) {
                    maximumCategoryExpense = amount;
                }
            }

            Map<Integer, Integer> categoryPercentages = new HashMap<>();

            for (Map.Entry<Integer, BigDecimal> entry
                    : categoryTotals.entrySet()) {

                int percentage = 0;

                if (maximumCategoryExpense.compareTo(BigDecimal.ZERO) > 0) {
                    percentage = entry.getValue()
                            .multiply(BigDecimal.valueOf(100))
                            .divide(maximumCategoryExpense, 0,
                                    java.math.RoundingMode.HALF_UP)
                            .intValue();
                }

                categoryPercentages.put(entry.getKey(), percentage);
            }

            // Send report data to JSP.
            request.setAttribute("selectedMonth", selectedMonth.toString());

            request.setAttribute("categories", categories);
            request.setAttribute("monthlyTransactions", monthlyTransactions);

            request.setAttribute("totalIncome", totalIncome);
            request.setAttribute("totalExpenses", totalExpenses);
            request.setAttribute("netSavings", netSavings);
            request.setAttribute("savingsPercentage", savingsPercentage);

            request.setAttribute("categoryTotals", categoryTotals);
            request.setAttribute("categoryPercentages", categoryPercentages);
            request.setAttribute("monthlyTrend", monthlyTrend);

            request.getRequestDispatcher("/reports.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Unable to generate reports", e);
        }
    }
}
