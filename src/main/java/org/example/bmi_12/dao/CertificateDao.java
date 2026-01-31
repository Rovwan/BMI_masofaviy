package org.example.bmi_12.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.example.bmi_12.config.DatabaseConfig;
import org.example.bmi_12.entity.Certificate;
import org.example.bmi_12.entity.User;

import java.util.List;
import java.util.Optional;

public class CertificateDao {
    public void save(Certificate certificate) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            entityManager.getTransaction().begin();
            if (certificate.getId() == null) {
                entityManager.persist(certificate);
            } else {
                entityManager.merge(certificate);
            }
            entityManager.getTransaction().commit();
        } finally {
            entityManager.close();
        }
    }

    public List<Certificate> findByStudent(User student) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<Certificate> query = entityManager.createQuery(
                    "SELECT c FROM Certificate c WHERE c.student = :student ORDER BY c.issuedAt DESC",
                    Certificate.class);
            query.setParameter("student", student);
            return query.getResultList();
        } finally {
            entityManager.close();
        }
    }

    public Optional<Certificate> findByStudentAndCourse(User student, Long courseId) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<Certificate> query = entityManager.createQuery(
                    "SELECT c FROM Certificate c WHERE c.student = :student AND c.course.id = :courseId",
                    Certificate.class);
            query.setParameter("student", student);
            query.setParameter("courseId", courseId);
            List<Certificate> certificates = query.getResultList();
            return certificates.isEmpty() ? Optional.empty() : Optional.of(certificates.get(0));
        } finally {
            entityManager.close();
        }
    }
}