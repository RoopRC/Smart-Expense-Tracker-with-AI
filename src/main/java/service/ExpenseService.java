package service;

import java.math.BigDecimal;
import java.time.YearMonth;
import java.util.List;

import dao.CategoryDAO;
import dao.CategoryDAOImpl;
import dao.TransactionDAO;
import dao.TransactionDAOImpl;
import dao.BudgetDAO;
import dao.BudgetDAOImpl;

import entity.Category;
import entity.Transaction;
import entity.Budget;

public class ExpenseService {

    private CategoryDAO categoryDAO;
    private TransactionDAO transactionDAO;
    private BudgetDAO budgetDAO;

    public ExpenseService() {
        categoryDAO = new CategoryDAOImpl();
        transactionDAO = new TransactionDAOImpl();
        budgetDAO = new BudgetDAOImpl();
    }

    // ADD TRANSACTION
    public void addTransaction(Transaction transaction) {
        validateTransaction(transaction);
        transactionDAO.saveTransaction(transaction);
    }

    // GET TRANSACTION BY ID
    public Transaction getTransactionById(int id) {
        return transactionDAO.getTransactionById(id);
    }

    // GET ALL TRANSACTIONS
    public List<Transaction> getAllTransactions() {
        return transactionDAO.getAllTransactions();
    }

    // UPDATE TRANSACTION
    public void updateTransaction(Transaction transaction) {
        validateTransaction(transaction);

        if (transaction.getTransactionId() <= 0) {
            throw new IllegalArgumentException(
                    "Invalid transaction ID");
        }

        transactionDAO.updateTransaction(transaction);
    }

    // DELETE TRANSACTION
    public void deleteTransaction(int id) {
        if (id <= 0) {
            throw new IllegalArgumentException(
                    "Invalid transaction ID");
        }

        transactionDAO.deleteTransaction(id);
    }

    // VALIDATE TRANSACTION DETAILS
    private void validateTransaction(Transaction transaction) {

        if (transaction == null) {
            throw new IllegalArgumentException(
                    "Transaction cannot be empty");
        }

        if (transaction.getTitle() == null ||
                transaction.getTitle().trim().isEmpty()) {
            throw new IllegalArgumentException(
                    "Transaction title is required");
        }

        if (transaction.getAmount() == null ||
                transaction.getAmount().compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException(
                    "Amount must be greater than zero");
        }

        if (!"INCOME".equalsIgnoreCase(transaction.getType()) &&
                !"EXPENSE".equalsIgnoreCase(transaction.getType())) {
            throw new IllegalArgumentException(
                    "Type must be INCOME or EXPENSE");
        }

        if (transaction.getDate() == null) {
            throw new IllegalArgumentException(
                    "Transaction date is required");
        }

        if (transaction.getCategory() == null) {
            throw new IllegalArgumentException(
                    "Please select a category");
        }
    }

    // GET ALL CATEGORIES
    public List<Category> getAllCategories() {
        return categoryDAO.getAllCategories();
    }

    // ADD CATEGORY
    public void addCategory(Category category) {
        categoryDAO.saveCategory(category);
    }

    // ADD BUDGET
    public void addBudget(Budget budget) {
        budgetDAO.saveBudget(budget);
    }

    // GET ALL BUDGETS
    public List<Budget> getAllBudgets() {
        return budgetDAO.getAllBudgets();
    }

    /** Returns the sum of all recorded income transactions. */
    public BigDecimal getTotalIncome() {
        return sumTransactions("INCOME", null);
    }

    /** Returns the sum of all recorded expense transactions. */
    public BigDecimal getTotalExpenses() {
        return sumTransactions("EXPENSE", null);
    }

    /** Returns total income minus total expenses. */
    public BigDecimal getBalance() {
        return getTotalIncome().subtract(getTotalExpenses());
    }

    /** Returns the sum of expense transactions in the current month. */
    public BigDecimal getMonthlyExpenses() {
        return sumTransactions("EXPENSE", YearMonth.now());
    }

    private BigDecimal sumTransactions(String type, YearMonth monthFilter) {
        List<Transaction> transactions = getAllTransactions();
        if (transactions == null) {
            return BigDecimal.ZERO;
        }
        BigDecimal total = BigDecimal.ZERO;
        for (Transaction transaction : transactions) {
            if (transaction.getAmount() == null ||
                    !type.equalsIgnoreCase(transaction.getType())) {
                continue;
            }
            if (monthFilter != null && (transaction.getDate() == null ||
                    !YearMonth.from(transaction.getDate()).equals(monthFilter))) {
                continue;
            }
            total = total.add(transaction.getAmount());
        }
        return total;
    }
}