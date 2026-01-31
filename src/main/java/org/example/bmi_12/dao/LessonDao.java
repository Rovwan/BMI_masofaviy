package org.example.bmi_12.dao;



import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.example.bmi_12.config.DatabaseConfig;
import org.example.bmi_12.entity.Lesson;

import java.util.List;
import java.util.Optional;

public class LessonDao {
    public void save(Lesson lesson) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            entityManager.getTransaction().begin();
            if (lesson.getId() == null) {
                entityManager.persist(lesson);
            } else {
                entityManager.merge(lesson);
            }
            entityManager.getTransaction().commit();
        } finally {
            entityManager.close();
        }
    }

    public List<Lesson> findByCourseId(Long courseId) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<Lesson> query = entityManager.createQuery(
                    "SELECT l FROM Lesson l WHERE l.course.id = :courseId ORDER BY l.orderNumber", Lesson.class);
            query.setParameter("courseId", courseId);
            return query.getResultList();
        } finally {
            entityManager.close();
        }
    }

    public Optional<Lesson> findById(Long id) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            return Optional.ofNullable(entityManager.find(Lesson.class, id));
        } finally {
            entityManager.close();
        }
    }
}
