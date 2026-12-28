package in.com.gatepassentry.dao;

import org.hibernate.Session;
import org.hibernate.Transaction;

import in.com.gatepassentry.model.*;
import in.com.gatepassentry.util.HibernateUtil;

public class ResidentDAO {

    public Resident findByEmail(String email) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.createQuery("from Resident where email = :e", Resident.class)
                    .setParameter("e", email)
                    .uniqueResult();
        }
    }

    /** Returns the resident row, creating an empty (incomplete) one on first login. */
    public Resident findOrCreate(String name, String email) {
        Resident r = findByEmail(email);
        if (r == null) {
            r = new Resident(name, email);
            save(r);
        }
        return r;
    }

    public void save(Resident r) {
        Transaction tx = null;
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            tx = s.beginTransaction();
            s.persist(r);
            tx.commit();
        } catch (RuntimeException e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    public void update(Resident r) {
        Transaction tx = null;
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            tx = s.beginTransaction();
            s.merge(r);
            tx.commit();
        } catch (RuntimeException e) {
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    /** True if a resident with a completed profile lives in this flat. */
    public boolean activeFlatExists(String flat) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Long n = s.createQuery(
                    "select count(r) from Resident r where r.flatNumber = :f and r.profileCompleted = true",
                    Long.class)
                    .setParameter("f", flat)
                    .uniqueResult();
            return n != null && n > 0;
        }
    }

    /** True if another resident already owns this flat number. */
    public boolean flatTakenByOther(String flat, String myEmail) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            Long n = s.createQuery(
                    "select count(r) from Resident r where r.flatNumber = :f and r.email <> :e",
                    Long.class)
                    .setParameter("f", flat)
                    .setParameter("e", myEmail)
                    .uniqueResult();
            return n != null && n > 0;
        }
    }
}