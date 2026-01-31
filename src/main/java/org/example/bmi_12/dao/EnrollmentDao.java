package org.example.bmi_12.dao;



import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.example.bmi_12.config.DatabaseConfig;
import org.example.bmi_12.entity.Enrollment;
import org.example.bmi_12.entity.User;

import java.util.List;
import java.util.Optional;

public class EnrollmentDao {
    public void save(Enrollment enrollment) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            entityManager.getTransaction().begin();
            if (enrollment.getId() == null) {
                entityManager.persist(enrollment);
            } else {
                entityManager.merge(enrollment);
            }
            entityManager.getTransaction().commit();
        } finally {
            entityManager.close();
        }
    }

    public List<Enrollment> findByStudent(User student) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<Enrollment> query = entityManager.createQuery(
                    "SELECT e FROM Enrollment e WHERE e.student = :student", Enrollment.class);
            query.setParameter("student", student);
            return query.getResultList();
        } finally {
            entityManager.close();
        }
    }

    public Optional<Enrollment> findByStudentAndCourse(User student, Long courseId) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<Enrollment> query = entityManager.createQuery(
                    "SELECT e FROM Enrollment e WHERE e.student = :student AND e.course.id = :courseId", Enrollment.class);
            query.setParameter("student", student);
            query.setParameter("courseId", courseId);
            List<Enrollment> enrollments = query.getResultList();
            return enrollments.isEmpty() ? Optional.empty() : Optional.of(enrollments.get(0));
        } finally {
            entityManager.close();
        }
    }
}
