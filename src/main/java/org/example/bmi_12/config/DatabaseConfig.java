package org.example.bmi_12.config;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class DatabaseConfig {
    private static EntityManagerFactory entityManagerFactory;

    static {
        try {
            System.out.println("=== INITIALIZING DATABASE CONNECTION ===");
            entityManagerFactory = Persistence.createEntityManagerFactory("elearning");

            // Test connection
            EntityManager em = getEntityManager();
            if (em != null) {
                em.close();
                System.out.println("✅ Database connection initialized successfully!");
            }
        } catch (Exception e) {
            System.err.println("❌ Database connection failed: " + e.getMessage());
            e.printStackTrace();
            throw new RuntimeException("Database connection failed", e);
        }
    }

    public static EntityManager getEntityManager() {
        try {
            if (entityManagerFactory == null) {
                throw new RuntimeException("EntityManagerFactory is not initialized");
            }
            EntityManager em = entityManagerFactory.createEntityManager();
            return em;
        } catch (Exception e) {
            System.err.println("ERROR creating EntityManager: " + e.getMessage());
            e.printStackTrace();
            throw e;
        }
    }

    public static void close() {
        if (entityManagerFactory != null && entityManagerFactory.isOpen()) {
            entityManagerFactory.close();
            System.out.println("Database connection closed!");
        }
    }
}