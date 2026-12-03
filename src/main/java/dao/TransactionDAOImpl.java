
package dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;

import entity.Transaction;
import util.HibernateUtil;

public class TransactionDAOImpl implements TransactionDAO {

    private SessionFactory factory;

    public TransactionDAOImpl() {
        factory = HibernateUtil.getSessionFactory();
    }

    // Save transaction
    @Override
    public void saveTransaction(Transaction transaction) {

        org.hibernate.Transaction tx = null;

        try (Session session = factory.openSession()) {

            tx = session.beginTransaction();

            session.persist(transaction);

            tx.commit();

            System.out.println("Transaction saved successfully!");

        } catch (Exception e) {

            if (tx != null && tx.isActive()) {
                tx.rollback();
            }

            e.printStackTrace();
        }
    }

    // Get transaction by ID
    @Override
    public Transaction getTransactionById(int id) {

        try (Session session = factory.openSession()) {

            return session.get(Transaction.class, id);

        } catch (Exception e) {

            e.printStackTrace();
            return null;
        }
    }

    // Get all transactions
    @Override
    public List<Transaction> getAllTransactions() {

        try (Session session = factory.openSession()) {

            return session.createQuery(
                    "FROM Transaction", Transaction.class
            ).list();

        } catch (Exception e) {

            e.printStackTrace();
            return List.of();
        }
    }

    // Update transaction
    @Override
    public void updateTransaction(Transaction transaction) {

        org.hibernate.Transaction tx = null;

        try (Session session = factory.openSession()) {

            tx = session.beginTransaction();

            session.merge(transaction);

            tx.commit();

            System.out.println("Transaction updated successfully!");

        } catch (Exception e) {

            if (tx != null && tx.isActive()) {
                tx.rollback();
            }

            e.printStackTrace();
        }
    }

    // Delete transaction
    @Override
    public void deleteTransaction(int id) {

        org.hibernate.Transaction tx = null;

        try (Session session = factory.openSession()) {

            tx = session.beginTransaction();

            Transaction transaction =
                    session.get(Transaction.class, id);

            if (transaction != null) {

                session.remove(transaction);

                tx.commit();

                System.out.println("Transaction deleted successfully!");

            } else {

                tx.rollback();

                System.out.println("Transaction not found!");
            }

        } catch (Exception e) {

            if (tx != null && tx.isActive()) {
                tx.rollback();
            }

            e.printStackTrace();
        }
    }
}