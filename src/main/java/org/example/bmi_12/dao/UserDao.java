package org.example.bmi_12.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import org.example.bmi_12.config.DatabaseConfig;
import org.example.bmi_12.entity.User;
import org.example.bmi_12.entity.enums.Role;

import java.util.List;
import java.util.Optional;

public class UserDao {
    public void save(User user) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            entityManager.getTransaction().begin();
            if (user.getId() == null) {
                entityManager.persist(user);
            } else {
                entityManager.merge(user);
            }
            entityManager.getTransaction().commit();
            System.out.println("User saved: " + user.getEmail() + ", Role: " + user.getRole());
        } catch (Exception e) {
            System.err.println("ERROR in UserDao.save: " + e.getMessage());
            e.printStackTrace();
            if (entityManager.getTransaction().isActive()) {
                entityManager.getTransaction().rollback();
            }
            throw e;
        } finally {
            entityManager.close();
        }
    }

    public Optional<User> findByEmail(String email) {
        System.out.println("=== UserDao.findByEmail called ===");
        System.out.println("Searching for email: " + email);

        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<User> query = entityManager.createQuery(
                    "SELECT u FROM User u WHERE u.email = :email", User.class);
            query.setParameter("email", email);
            List<User> users = query.getResultList();

            System.out.println("Found " + users.size() + " users");
            if (!users.isEmpty()) {
                User user = users.get(0);
                System.out.println("User details - ID: " + user.getId() +
                        ", Name: " + user.getFirstName() + " " + user.getLastName() +
                        ", Role: " + user.getRole() +
                        ", Password: " + user.getPassword());
            }

            return users.isEmpty() ? Optional.empty() : Optional.of(users.get(0));
        } catch (Exception e) {
            System.err.println("ERROR in UserDao.findByEmail: " + e.getMessage());
            e.printStackTrace();
            return Optional.empty();
        } finally {
            entityManager.close();
        }
    }

    public List<User> findAll() {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            return entityManager.createQuery("SELECT u FROM User u", User.class).getResultList();
        } finally {
            entityManager.close();
        }
    }

    public List<User> findByRole(Role role) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            TypedQuery<User> query = entityManager.createQuery(
                    "SELECT u FROM User u WHERE u.role = :role", User.class);
            query.setParameter("role", role);
            return query.getResultList();
        } finally {
            entityManager.close();
        }
    }

    public Optional<User> findById(Long id) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            return Optional.ofNullable(entityManager.find(User.class, id));
        } finally {
            entityManager.close();
        }
    }

    public boolean verifyPassword(User user, String password) {
        System.out.println("=== Password verification ===");
        System.out.println("Input password: " + password);
        System.out.println("Stored password: " + user.getPassword());

        // Trim qilish va solishtirish
        boolean match = user.getPassword().trim().equals(password.trim());
        System.out.println("Passwords match: " + match);

        return match;
    }
    public void delete(User user) {
        EntityManager entityManager = DatabaseConfig.getEntityManager();
        try {
            entityManager.getTransaction().begin();
            User managedUser = entityManager.merge(user);
            entityManager.remove(managedUser);
            entityManager.getTransaction().commit();
        } catch (Exception e) {
            System.err.println("ERROR in UserDao.delete: " + e.getMessage());
            e.printStackTrace();
            if (entityManager.getTransaction().isActive()) {
                entityManager.getTransaction().rollback();
            }
            throw e;
        } finally {
            entityManager.close();
        }
    }
}