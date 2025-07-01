package com.order.management.service;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

public class PasswordEncoderUtil {
    public static void main(String[] args) {
    	BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        String rawPassword = "TestUser1#2025";  // Plain text password
        String encodedPassword = encoder.encode(rawPassword);

        System.out.println("Encoded Password:" + encodedPassword);
        boolean  b = encoder.matches(rawPassword, 
        		"$2a$10$YKgveNWkJTO5vJd/AuJPwOi1Vl9dtxkFw4KeRIx3M2CRSoY8f7a3O");
        
        System.out.println("Match res:"+b);
    }
}
