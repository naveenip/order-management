//package com.order.management.utils;
//import java.time.LocalDate;
//import java.time.format.DateTimeFormatter;
//
//public class OrderReferenceNumGenerator {
//    private static int sequence = 1; // Start sequence
//    private static String currentYearMonth = getCurrentYearMonth();
//
//    /**
//     * Generates a 10-digit number in the format YYYYMM0001.
//     * Resets the sequence at the start of a new calendar year.
//     *
//     * @return Generated number as a String.
//     */
//    public static synchronized String generateNumber() {
//        String yearMonth = getCurrentYearMonth();
//
//        // Reset sequence if the year/month changes
//        if (!yearMonth.equals(currentYearMonth)) {
//            currentYearMonth = yearMonth;
//            sequence = 1;
//        }
//
//        // Format the sequence to 4 digits (e.g., 0001)
//        String formattedSequence = String.format("%04d", sequence);
//
//        // Increment the sequence for the next call
//        sequence++;
//
//        // Return the generated number
//        return yearMonth + formattedSequence;
//    }
//
//    /**
//     * Gets the current year and month in the format YYYYMM.
//     *
//     * @return Current year and month as a String.
//     */
//    private static String getCurrentYearMonth() {
//        LocalDate now = LocalDate.now();
//        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMM");
//        return now.format(formatter);
//    }
//
//}