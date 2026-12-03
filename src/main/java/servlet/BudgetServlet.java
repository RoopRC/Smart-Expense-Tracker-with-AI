
package servlet;

import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import dao.CategoryDAO;
import dao.CategoryDAOImpl;
import entity.Budget;
import entity.Category;
import entity.Transaction;
import service.ExpenseService;

@WebServlet("/budgets")
public class BudgetServlet extends HttpServlet {

    private ExpenseService expenseService;
    private CategoryDAO categoryDAO;

    @Override
    public void init() throws ServletException {
        expenseService = new ExpenseService();
        categoryDAO = new CategoryDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {
            List<Budget> budgets = expenseService.getAllBudgets();
            List<Category> categories = expenseService.getAllCategories();
            List<Transaction> transactions =
                    expenseService.getAllTransactions();

            BigDecimal totalBudget = BigDecimal.ZERO;
            BigDecimal totalSpent = BigDecimal.ZERO;

            Map<Integer, BigDecimal> spentMap = new HashMap<>();
            Map<Integer, BigDecimal> remainingMap = new HashMap<>();
            Map<Integer, Integer> percentageMap = new HashMap<>();
            Map<Integer, Boolean> exceededMap = new HashMap<>();

            for (Budget budget : budgets) {

                BigDecimal limit = budget.getMonthlyLimit();

                int categoryId =
                        budget.getCategory().getCategoryId();

                int budgetMonth = budget.getMonth();
                int budgetYear = budget.getYear();

                // Calculate expenses for this category and month
                BigDecimal spent = BigDecimal.ZERO;

                for (Transaction transaction : transactions) {

                    if (transaction.getDate() == null ||
                        transaction.getAmount() == null ||
                        transaction.getCategory() == null) {
                        continue;
                    }

                    if ("EXPENSE".equalsIgnoreCase(
                            transaction.getType())
                            && transaction.getCategory()
                                    .getCategoryId() == categoryId
                            && transaction.getDate().getMonthValue()
                                    == budgetMonth
                            && transaction.getDate().getYear()
                                    == budgetYear) {

                        spent = spent.add(transaction.getAmount());
                    }
                }

                BigDecimal remaining = limit.subtract(spent);

                int percentage = 0;

                if (limit.compareTo(BigDecimal.ZERO) > 0) {
                    percentage = spent
                            .multiply(BigDecimal.valueOf(100))
                            .divide(limit, 0, RoundingMode.HALF_UP)
                            .intValue();
                }

                boolean exceeded = spent.compareTo(limit) > 0;

                int budgetId = budget.getBudgetId();

                spentMap.put(budgetId, spent);
                remainingMap.put(budgetId, remaining);
                percentageMap.put(budgetId, percentage);
                exceededMap.put(budgetId, exceeded);

                totalBudget = totalBudget.add(limit);
                totalSpent = totalSpent.add(spent);
            }

            BigDecimal remainingBudget =
                    totalBudget.subtract(totalSpent);

            request.setAttribute("budgets", budgets);
            request.setAttribute("categories", categories);

            request.setAttribute("totalBudget", totalBudget);
            request.setAttribute("totalSpent", totalSpent);
            request.setAttribute("remainingBudget", remainingBudget);

            request.setAttribute("spentMap", spentMap);
            request.setAttribute("remainingMap", remainingMap);
            request.setAttribute("percentageMap", percentageMap);
            request.setAttribute("exceededMap", exceededMap);

            request.getRequestDispatcher("/budgets.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                    "Unable to load budgets", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {
            BigDecimal limit = new BigDecimal(
                    request.getParameter("monthlyLimit"));

            int month = Integer.parseInt(
                    request.getParameter("month"));

            int year = Integer.parseInt(
                    request.getParameter("year"));

            int categoryId = Integer.parseInt(
                    request.getParameter("categoryId"));

            if (limit.compareTo(BigDecimal.ZERO) <= 0
                    || month < 1 || month > 12
                    || year < 2000) {

                throw new IllegalArgumentException(
                        "Invalid budget details");
            }

            Category category =
                    categoryDAO.getCategoryById(categoryId);

            if (category == null) {
                throw new IllegalArgumentException(
                        "Invalid category selected");
            }

            Budget budget = new Budget(
                    limit, month, year, category);

            expenseService.addBudget(budget);

            response.sendRedirect(
                    request.getContextPath()
                    + "/budgets?success=added");

        } catch (IllegalArgumentException e) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    e.getMessage());

        } catch (Exception e) {

            throw new ServletException(
                    "Unable to save budget", e);
        }
    }
}
