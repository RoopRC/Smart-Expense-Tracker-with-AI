
package dao;

import entity.User;
import util.HibernateUtil;

import org.hibernate.Session;
import org.hibernate.Transaction;

public class UserDAO {

    // Save new user
    public boolean saveUser(User user) {

        Transaction transaction = null;

        try (Session session =
                HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.persist(user);

            transaction.commit();

            return true;

        } catch (Exception e) {

            if (transaction != null && transaction.isActive()) {
                transaction.rollback();
            }

            e.printStackTrace();
            return false;
        }
    }

    // Find user by email
    public User getUserByEmail(String email) {

        try (Session session =
                HibernateUtil.getSessionFactory().openSession()) {

            return session.createQuery(
                    "FROM User WHERE email = :email",
                    User.class)
                    .setParameter("email", email)
                    .uniqueResult();

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    // Check email
    public boolean emailExists(String email) {
        return getUserByEmail(email) != null;
    }

    // Save or update security question and answer
    public boolean updateSecurityDetails(
            String email,
            String question,
            String answerHash) {

        Transaction transaction = null;

        try (Session session =
                HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            User user = session.createQuery(
                    "FROM User WHERE email = :email",
                    User.class)
                    .setParameter("email", email)
                    .uniqueResult();

            if (user == null) {
                transaction.rollback();
                return false;
            }

            user.setSecurityQuestion(question);
            user.setSecurityAnswer(answerHash);

            transaction.commit();

            return true;

        } catch (Exception e) {

            if (transaction != null && transaction.isActive()) {
                transaction.rollback();
            }

            e.printStackTrace();
            return false;
        }
    }

    // Update password
    public boolean updatePassword(
            String email,
            String newPasswordHash) {

        Transaction transaction = null;

        try (Session session =
                HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            User user = session.createQuery(
                    "FROM User WHERE email = :email",
                    User.class)
                    .setParameter("email", email)
                    .uniqueResult();

            if (user == null) {
                transaction.rollback();
                return false;
            }

            user.setPasswordHash(newPasswordHash);

            transaction.commit();

            return true;

        } catch (Exception e) {

            if (transaction != null && transaction.isActive()) {
                transaction.rollback();
            }

            e.printStackTrace();
            return false;
        }
    }
}
