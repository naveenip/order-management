package com.order.management.service;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

public class PasswordEncoderUtil {
    public static void main(String[] args) {
    	BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        String rawPassword = "naveen#2025";  // Plain text password
        String encodedPassword = encoder.encode(rawPassword);

        System.out.println("Encoded Password:" + encodedPassword);
        boolean  b = encoder.matches(rawPassword, 
        		"$2a$10$GRsOgF481WQUVnA4u5kpPeKYquesbrqZFiEMbdG01q4EZb4e0v2I2");
        
        System.out.println("Match res:"+b);
    }
}
