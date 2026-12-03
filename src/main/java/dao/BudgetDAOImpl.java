package dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

import entity.Budget;
import util.HibernateUtil;

public class BudgetDAOImpl implements BudgetDAO {

    private final SessionFactory factory;

    public BudgetDAOImpl() {
        factory = HibernateUtil.getSessionFactory();

        if (factory == null || factory.isClosed()) {
            throw new IllegalStateException("Hibernate SessionFactory is not available.");
        }
    }

    /**
     * Save a budget. If the same category already has a budget for the same
     * month and year, update its amount instead of inserting a duplicate.
     */
    @Override
    public void saveBudget(Budget budget) {

        if (budget == null || budget.getCategory() == null) {
            throw new IllegalArgumentException("Budget and category are required.");
        }

        Transaction tx = null;

        try (Session session = factory.openSession()) {
            tx = session.beginTransaction();

            Budget existing = session.createQuery(
                    "FROM Budget b WHERE b.category.categoryId = :categoryId "
                    + "AND b.month = :month AND b.year = :year",
                    Budget.class)
                .setParameter("categoryId", budget.getCategory().getCategoryId())
                .setParameter("month", budget.getMonth())
                .setParameter("year", budget.getYear())
                .uniqueResult();

            if (existing != null) {
                existing.setMonthlyLimit(budget.getMonthlyLimit());
                // Hibernate tracks the managed entity; no persist/merge needed.
                System.out.println("Existing budget updated successfully!");
            } else {
                session.persist(budget);
                System.out.println("New budget saved successfully!");
            }

            tx.commit();

        } catch (Exception e) {
            rollbackSafely(tx, e);
            throw new RuntimeException("Unable to save budget to database.", e);
        }
    }

    @Override
    public Budget getBudgetById(int id) {
        try (Session session = factory.openSession()) {
            return session.get(Budget.class, id);
        } catch (Exception e) {
            throw new RuntimeException("Unable to retrieve budget with ID " + id, e);
        }
    }

    @Override
    public List<Budget> getAllBudgets() {
        try (Session session = factory.openSession()) {
            return session.createQuery("FROM Budget", Budget.class).list();
        } catch (Exception e) {
            throw new RuntimeException("Unable to retrieve budgets.", e);
        }
    }

    @Override
    public void updateBudget(Budget budget) {
        if (budget == null) {
            throw new IllegalArgumentException("Budget cannot be null.");
        }

        Transaction tx = null;

        try (Session session = factory.openSession()) {
            tx = session.beginTransaction();
            session.merge(budget);
            tx.commit();
            System.out.println("Budget updated successfully!");
        } catch (Exception e) {
            rollbackSafely(tx, e);
            throw new RuntimeException("Unable to update budget.", e);
        }
    }

    @Override
    public void deleteBudget(int id) {
        Transaction tx = null;

        try (Session session = factory.openSession()) {
            tx = session.beginTransaction();

            Budget budget = session.get(Budget.class, id);
            if (budget != null) {
                session.remove(budget);
                System.out.println("Budget deleted successfully!");
            } else {
                System.out.println("Budget not found!");
            }

            // Commit either way so the transaction is closed cleanly.
            tx.commit();

        } catch (Exception e) {
            rollbackSafely(tx, e);
            throw new RuntimeException("Unable to delete budget with ID " + id, e);
        }
    }

    /**
     * Roll back only while the transaction is active. This is called while
     * the session is still within the try/catch flow, and rollback errors
     * are attached to the original exception rather than hiding it.
     */
    private void rollbackSafely(Transaction tx, Exception original) {
        if (tx != null && tx.isActive()) {
            try {
                tx.rollback();
            } catch (Exception rollbackError) {
                original.addSuppressed(rollbackError);
            }
        }
    }
}
