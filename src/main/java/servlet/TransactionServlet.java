package servlet;

import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import entity.Category;
import entity.Transaction;
import service.ExpenseService;

@WebServlet("/transactions")
public class TransactionServlet extends HttpServlet {

    private ExpenseService expenseService;

    @Override
    public void init() throws ServletException {
        expenseService = new ExpenseService();
    }

    // DISPLAY TRANSACTIONS OR OPEN EDIT PAGE
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("edit".equals(action)) {

            try {
                int id = Integer.parseInt(request.getParameter("id"));

                Transaction transaction =
                        expenseService.getTransactionById(id);

                if (transaction == null) {
                    response.sendError(
                            HttpServletResponse.SC_NOT_FOUND,
                            "Transaction not found");
                    return;
                }

                request.setAttribute("transaction", transaction);
                request.setAttribute(
                        "categories",
                        expenseService.getAllCategories());

                request.getRequestDispatcher("/edit-transaction.jsp")
                       .forward(request, response);

            } catch (NumberFormatException e) {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid transaction ID");
            }

            return;
        }

        request.setAttribute(
                "transactions",
                expenseService.getAllTransactions());

        request.setAttribute(
                "categories",
                expenseService.getAllCategories());

        request.getRequestDispatcher("/transactions.jsp")
               .forward(request, response);
    }

    // ADD, UPDATE OR DELETE TRANSACTIONS
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {

            if ("add".equals(action)) {

                Transaction transaction =
                        createTransactionFromRequest(request);

                expenseService.addTransaction(transaction);

                response.sendRedirect(
                        request.getContextPath()
                        + "/transactions?success=added");

            } else if ("update".equals(action)) {

                int id = Integer.parseInt(
                        request.getParameter("id"));

                Transaction existing =
                        expenseService.getTransactionById(id);

                if (existing == null) {
                    response.sendError(
                            HttpServletResponse.SC_NOT_FOUND,
                            "Transaction not found");
                    return;
                }

                Transaction updated =
                        createTransactionFromRequest(request);

                existing.setTitle(updated.getTitle());
                existing.setAmount(updated.getAmount());
                existing.setType(updated.getType());
                existing.setDate(updated.getDate());
                existing.setNotes(updated.getNotes());
                existing.setCategory(updated.getCategory());

                expenseService.updateTransaction(existing);

                response.sendRedirect(
                        request.getContextPath()
                        + "/transactions?success=updated");

            } else if ("delete".equals(action)) {

                int id = Integer.parseInt(
                        request.getParameter("id"));

                expenseService.deleteTransaction(id);

                response.sendRedirect(
                        request.getContextPath()
                        + "/transactions?success=deleted");

            } else {

                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid action");
            }

        } catch (NumberFormatException |
                 DateTimeParseException e) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Please enter valid transaction details");

        } catch (IllegalArgumentException e) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    e.getMessage());

        } catch (Exception e) {

            throw new ServletException(
                    "Unable to process transaction", e);
        }
    }

    // READ AND VALIDATE FORM DATA
    private Transaction createTransactionFromRequest(
            HttpServletRequest request) {

        String title = request.getParameter("title");

        if (title == null || title.trim().isEmpty()) {
            throw new IllegalArgumentException(
                    "Transaction title is required");
        }

        String amountValue = request.getParameter("amount");

        if (amountValue == null || amountValue.trim().isEmpty()) {
            throw new IllegalArgumentException(
                    "Transaction amount is required");
        }

        BigDecimal amount = new BigDecimal(amountValue.trim());

        String type = request.getParameter("type");

        if (type == null ||
                (!"INCOME".equalsIgnoreCase(type) &&
                 !"EXPENSE".equalsIgnoreCase(type))) {

            throw new IllegalArgumentException(
                    "Please select a valid transaction type");
        }

        String dateValue = request.getParameter("date");

        if (dateValue == null || dateValue.trim().isEmpty()) {
            throw new IllegalArgumentException(
                    "Transaction date is required");
        }

        LocalDate date = LocalDate.parse(dateValue);

        String notes = request.getParameter("notes");

        String categoryValue = request.getParameter("categoryId");

        if (categoryValue == null || categoryValue.trim().isEmpty()) {
            throw new IllegalArgumentException(
                    "Please select a category");
        }

        int categoryId = Integer.parseInt(categoryValue);

        Category category = expenseService.getAllCategories()
                .stream()
                .filter(c -> c.getCategoryId() == categoryId)
                .findFirst()
                .orElse(null);

        if (category == null) {
            throw new IllegalArgumentException(
                    "Invalid category selected");
        }

        return new Transaction(
                title.trim(),
                amount,
                type.toUpperCase(),
                date,
                notes,
                category);
    }
}