package org.example.bmi_12.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.example.bmi_12.config.DatabaseConfig;
import org.example.bmi_12.entity.Quiz;

import java.util.List;
import java.util.Optional;

public class QuizDao {
    public void save(Quiz quiz) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            entityManager.getTransaction().begin();
            if (quiz.getId() == null) {
                entityManager.persist(quiz);
            } else {
                entityManager.merge(quiz);
            }
            entityManager.getTransaction().commit();
        } finally {
            entityManager.close();
        }
    }

    public Optional<Quiz> findById(Long id) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            return Optional.ofNullable(entityManager.find(Quiz.class, id));
        } finally {
            entityManager.close();
        }
    }

    // YANGI METOD: Kurs ID bo'yicha testlarni topish
    public List<Quiz> findByCourseId(Long courseId) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<Quiz> query = entityManager.createQuery(
                    "SELECT q FROM Quiz q WHERE q.course.id = :courseId ORDER BY q.createdAt DESC", Quiz.class);
            query.setParameter("courseId", courseId);
            return query.getResultList();
        } finally {
            entityManager.close();
        }
    }
}