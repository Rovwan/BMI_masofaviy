package org.example.bmi_12.util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Base64;

public class PaymentUtil {

    public static String generateTransactionId() {
        return "TXN-" + System.currentTimeMillis() + "-" + (int)(Math.random() * 10000);
    }

    public static boolean validatePayment(String transactionId, double amount) {
        // Simulate payment validation
        // In real implementation, integrate with payment gateway
        return true;
    }

    public static String hashPaymentData(String data) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashedData = md.digest(data.getBytes());
            return Base64.getEncoder().encodeToString(hashedData);
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("Payment data hashing failed", e);
        }
    }
}