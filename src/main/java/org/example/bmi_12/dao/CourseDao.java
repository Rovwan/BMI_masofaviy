package org.example.bmi_12.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.example.bmi_12.config.DatabaseConfig;
import org.example.bmi_12.entity.Course;
import org.example.bmi_12.entity.User;
import org.example.bmi_12.entity.enums.CourseStatus;

import java.util.List;
import java.util.Optional;

public class CourseDao {
    public void save(Course course) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            entityManager.getTransaction().begin();
            if (course.getId() == null) {
                entityManager.persist(course);
            } else {
                entityManager.merge(course);
            }
            entityManager.getTransaction().commit();
        } catch (Exception e) {
            if (entityManager.getTransaction().isActive()) {
                entityManager.getTransaction().rollback();
            }
            throw e;
        } finally {
            entityManager.close();
        }
    }

    public List<Course> findAll() {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            return entityManager.createQuery(
                    "SELECT DISTINCT c FROM Course c LEFT JOIN FETCH c.teacher LEFT JOIN FETCH c.enrollments",
                    Course.class
            ).getResultList();
        } finally {
            entityManager.close();
        }
    }

    public List<Course> findByStatus(CourseStatus status) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<Course> query = entityManager.createQuery(
                    "SELECT DISTINCT c FROM Course c LEFT JOIN FETCH c.teacher LEFT JOIN FETCH c.enrollments WHERE c.status = :status",
                    Course.class
            );
            query.setParameter("status", status);
            return query.getResultList();
        } finally {
            entityManager.close();
        }
    }

    public List<Course> findByTeacher(User teacher) {
        System.out.println("=== CourseDao.findByTeacher called ===");
        System.out.println("Teacher ID: " + teacher.getId());
        System.out.println("Teacher email: " + teacher.getEmail());

        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<Course> query = entityManager.createQuery(
                    "SELECT DISTINCT c FROM Course c LEFT JOIN FETCH c.teacher LEFT JOIN FETCH c.enrollments WHERE c.teacher.id = :teacherId",
                    Course.class
            );
            query.setParameter("teacherId", teacher.getId());
            List<Course> result = query.getResultList();
            System.out.println("✅ Found " + result.size() + " courses for teacher");

            // Debug uchun kurslarni chiqarish
            for (Course course : result) {
                System.out.println("Course: " + course.getTitle() + ", Status: " + course.getStatus() +
                        ", Enrollments: " + (course.getEnrollments() != null ? course.getEnrollments().size() : 0));
            }

            return result;
        } catch (Exception e) {
            System.err.println("❌ ERROR in CourseDao.findByTeacher: " + e.getMessage());
            e.printStackTrace();
            throw e;
        } finally {
            entityManager.close();
        }
    }

    public Optional<Course> findById(Long id) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<Course> query = entityManager.createQuery(
                    "SELECT DISTINCT c FROM Course c LEFT JOIN FETCH c.teacher LEFT JOIN FETCH c.enrollments WHERE c.id = :id",
                    Course.class
            );
            query.setParameter("id", id);
            List<Course> courses = query.getResultList();
            return courses.isEmpty() ? Optional.empty() : Optional.of(courses.get(0));
        } finally {
            entityManager.close();
        }
    }

    // YANGI: Eager loading bilan kursni topish
    public Optional<Course> findByIdWithEnrollments(Long id) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<Course> query = entityManager.createQuery(
                    "SELECT DISTINCT c FROM Course c LEFT JOIN FETCH c.enrollments WHERE c.id = :id",
                    Course.class
            );
            query.setParameter("id", id);
            List<Course> courses = query.getResultList();
            return courses.isEmpty() ? Optional.empty() : Optional.of(courses.get(0));
        } finally {
            entityManager.close();
        }
    }
}