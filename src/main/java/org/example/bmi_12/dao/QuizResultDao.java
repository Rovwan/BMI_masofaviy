package org.example.bmi_12.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.example.bmi_12.config.DatabaseConfig;
import org.example.bmi_12.entity.QuizResult;
import org.example.bmi_12.entity.User;

import java.util.List;
import java.util.Optional;

public class QuizResultDao {
    public void save(QuizResult quizResult) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            entityManager.getTransaction().begin();
            if (quizResult.getId() == null) {
                entityManager.persist(quizResult);
            } else {
                entityManager.merge(quizResult);
            }
            entityManager.getTransaction().commit();
        } finally {
            entityManager.close();
        }
    }

    public List<QuizResult> findByStudent(User student) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<QuizResult> query = entityManager.createQuery(
                    "SELECT qr FROM QuizResult qr WHERE qr.student.id = :studentId ORDER BY qr.completedAt DESC", QuizResult.class);
            query.setParameter("studentId", student.getId());
            return query.getResultList();
        } finally {
            entityManager.close();
        }
    }

    public Optional<QuizResult> findById(Long id) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            return Optional.ofNullable(entityManager.find(QuizResult.class, id));
        } finally {
            entityManager.close();
        }
    }

    public List<QuizResult> findByQuizId(Long quizId) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<QuizResult> query = entityManager.createQuery(
                    "SELECT qr FROM QuizResult qr WHERE qr.quiz.id = :quizId ORDER BY qr.score DESC", QuizResult.class);
            query.setParameter("quizId", quizId);
            return query.getResultList();
        } finally {
            entityManager.close();
        }
    }

    public List<QuizResult> findAll() {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<QuizResult> query = entityManager.createQuery(
                    "SELECT qr FROM QuizResult qr ORDER BY qr.completedAt DESC", QuizResult.class);
            return query.getResultList();
        } finally {
            entityManager.close();
        }
    }

    // YANGI: Talaba va kurs bo'yicha test natijalarini topish
    public List<QuizResult> findByStudentAndCourse(User student, Long courseId) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<QuizResult> query = entityManager.createQuery(
                    "SELECT qr FROM QuizResult qr WHERE qr.student.id = :studentId AND qr.quiz.course.id = :courseId ORDER BY qr.completedAt DESC", QuizResult.class);
            query.setParameter("studentId", student.getId());
            query.setParameter("courseId", courseId);
            return query.getResultList();
        } finally {
            entityManager.close();
        }
    }
}