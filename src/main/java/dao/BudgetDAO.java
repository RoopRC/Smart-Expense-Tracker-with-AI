
package dao;

import java.util.List;
import entity.Budget;

public interface BudgetDAO {

    // Save budget
    void saveBudget(Budget budget);

    // Get budget by ID
    Budget getBudgetById(int id);

    // Get all budgets
    List<Budget> getAllBudgets();

    // Update budget
    void updateBudget(Budget budget);

    // Delete budget
    void deleteBudget(int id);
}