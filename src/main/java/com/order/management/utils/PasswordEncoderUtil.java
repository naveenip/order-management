package com.order.management.utils;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

public class PasswordEncoderUtil {
    public static void main(String[] args) {
    	BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
    	
        String rawPassword = "Naveen@2026";  // Plain text password
        String encodedPassword = encoder.encode(rawPassword);

        System.out.println("Encoded Password:" + encodedPassword);
        boolean  b = encoder.matches(rawPassword, 
        		"$2a$10$NXQkTxQXy16.6Qc6HgwDreewKhux5EaoiiiM7h9ToRbQ.Yu/qo/Ia");
        
        System.out.println("Match res:"+b);
    }
}
