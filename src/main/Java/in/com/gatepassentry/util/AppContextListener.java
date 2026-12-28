package in.com.gatepassentry.util;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

/**
 * Starts Hibernate when the app deploys (so the first login is not slow)
 * and closes its connection pool when the app stops.
 */
@WebListener
public class AppContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent e) {
        HibernateUtil.getSessionFactory();      // builds the SessionFactory now
    }

    @Override
    public void contextDestroyed(ServletContextEvent e) {
        HibernateUtil.shutdown();
    }
}