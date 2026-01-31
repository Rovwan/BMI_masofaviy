package org.example.bmi_12.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.example.bmi_12.config.DatabaseConfig;
import org.example.bmi_12.entity.Payment;
import org.example.bmi_12.entity.User;

import java.util.List;
import java.util.Optional;

public class PaymentDao {
    public void save(Payment payment) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            entityManager.getTransaction().begin();
            if (payment.getId() == null) {
                entityManager.persist(payment);
            } else {
                entityManager.merge(payment);
            }
            entityManager.getTransaction().commit();
        } finally {
            entityManager.close();
        }
    }

    public List<Payment> findByStudent(User student) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<Payment> query = entityManager.createQuery(
                    "SELECT p FROM Payment p WHERE p.student = :student ORDER BY p.createdAt DESC",
                    Payment.class);
            query.setParameter("student", student);
            return query.getResultList();
        } finally {
            entityManager.close();
        }
    }

    public Optional<Payment> findByTransactionId(String transactionId) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<Payment> query = entityManager.createQuery(
                    "SELECT p FROM Payment p WHERE p.transactionId = :transactionId",
                    Payment.class);
            query.setParameter("transactionId", transactionId);
            List<Payment> payments = query.getResultList();
            return payments.isEmpty() ? Optional.empty() : Optional.of(payments.get(0));
        } finally {
            entityManager.close();
        }
    }
}