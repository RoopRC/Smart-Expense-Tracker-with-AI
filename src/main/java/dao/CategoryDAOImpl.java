
package dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

import entity.Category;
import util.HibernateUtil;

public class CategoryDAOImpl implements CategoryDAO {

    private SessionFactory factory;

    public CategoryDAOImpl() {
        factory = HibernateUtil.getSessionFactory();
    }

    // Insert category
    @Override
    public void saveCategory(Category category) {

        Transaction tx = null;

        try (Session session = factory.openSession()) {

            tx = session.beginTransaction();

            session.persist(category);

            tx.commit();

            System.out.println("Category saved successfully!");

        } catch (Exception e) {

            if (tx != null && tx.isActive()) {
                tx.rollback();
            }

            e.printStackTrace();
        }
    }

    // Get category by ID
    @Override
    public Category getCategoryById(int id) {

        try (Session session = factory.openSession()) {

            return session.get(Category.class, id);

        } catch (Exception e) {

            e.printStackTrace();
            return null;
        }
    }

    // Get all categories
    @Override
    public List<Category> getAllCategories() {

        try (Session session = factory.openSession()) {

            return session.createQuery(
                    "FROM Category", Category.class
            ).list();

        } catch (Exception e) {

            e.printStackTrace();
            return List.of();
        }
    }

    // Update category
    @Override
    public void updateCategory(Category category) {

        Transaction tx = null;

        try (Session session = factory.openSession()) {

            tx = session.beginTransaction();

            session.merge(category);

            tx.commit();

            System.out.println("Category updated successfully!");

        } catch (Exception e) {

            if (tx != null && tx.isActive()) {
                tx.rollback();
            }

            e.printStackTrace();
        }
    }

    // Delete category
    @Override
    public void deleteCategory(int id) {

        Transaction tx = null;

        try (Session session = factory.openSession()) {

            tx = session.beginTransaction();

            Category category = session.get(Category.class, id);

            if (category != null) {

                session.remove(category);

                tx.commit();

                System.out.println("Category deleted successfully!");

            } else {

                tx.rollback();

                System.out.println("Category not found!");
            }

        } catch (Exception e) {

            if (tx != null && tx.isActive()) {
                tx.rollback();
            }

            e.printStackTrace();
        }
    }
}
