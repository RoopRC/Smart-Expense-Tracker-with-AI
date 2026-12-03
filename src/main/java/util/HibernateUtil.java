
package util;

import java.sql.Driver;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Enumeration;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

import com.mysql.cj.jdbc.AbandonedConnectionCleanupThread;

public class HibernateUtil {

    private static SessionFactory sessionFactory;

    // Initialize Hibernate
    static {
        try {
            sessionFactory = new Configuration()
                    .configure("hibernate.cfg.xml")
                    .buildSessionFactory();

            System.out.println("Hibernate initialized successfully!");

        } catch (Exception e) {
            System.out.println("Hibernate initialization failed!");
            e.printStackTrace();
        }
    }

    // Get SessionFactory
    public static SessionFactory getSessionFactory() {
        return sessionFactory;
    }

    // Close Hibernate and clean up MySQL resources
    public static void shutdown() {

        // Close Hibernate SessionFactory
        if (sessionFactory != null && !sessionFactory.isClosed()) {
            sessionFactory.close();
            System.out.println("Hibernate SessionFactory closed!");
        }

        // Stop MySQL abandoned connection cleanup thread
        try {
            AbandonedConnectionCleanupThread.checkedShutdown();
            System.out.println("MySQL cleanup thread stopped!");

        } catch (Exception e) {
            System.out.println("Could not stop MySQL cleanup thread!");
            e.printStackTrace();
        }

        // Unregister JDBC drivers loaded by this web application
        ClassLoader appClassLoader = HibernateUtil.class.getClassLoader();

        Enumeration<Driver> drivers = DriverManager.getDrivers();

        while (drivers.hasMoreElements()) {
            Driver driver = drivers.nextElement();

            if (driver.getClass().getClassLoader() == appClassLoader) {
                try {
                    DriverManager.deregisterDriver(driver);
                    System.out.println("JDBC driver deregistered: "
                            + driver.getClass().getName());

                } catch (SQLException e) {
                    System.out.println("Could not deregister JDBC driver!");
                    e.printStackTrace();
                }
            }
        }

        System.out.println("Application shutdown cleanup completed!");
    }
}
