package com.order.management.service;
import java.io.FileOutputStream;
import org.apache.poi.xwpf.usermodel.*;

public class WordDocGenJudgTest {
    public static void main(String[] args) {
        try {
            // Create a new Word document
            XWPFDocument document = new XWPFDocument();
            
            // Create a table with 4 rows and multiple columns
            XWPFTable table = document.createTable(2, 2);
            table.setWidth("100%");
            table.getRow(0).getCell(0).setText("NAMES RUN:");
            table.getRow(0).getCell(1).setText("VIRGINIA GAMBLE / VIRGINA GAMBLE");

            table.getRow(1).getCell(0).setText("Name Comment:");
            table.getRow(1).getCell(1).setText(
                "WE CONDUCTED A JUDGMENT/LIEN SEARCH ON THE NAME VIRGINA GAMBLE BECAUSE WE "
                + "LOCATED THIS PARTICULAR NAME ON ASSIGNMENT OF MORTGAGE BOOK 1303 PAGE 3090. "
                + "SINCE THIS MAY BE AN AKA, FKA, ALIAS ETC. FOR VIRGINA GAMBLE WE WANTED TO RUN "
                + "THIS NAME IN CASE IT IS RELEVANT."
            );

            XWPFParagraph paragraph = document.createParagraph();
            XWPFTable table2 = document.createTable(1, 7);
            table2.setWidth("100%");
            table2.getRow(0).getCell(0).setText("JUDG: X");
            table2.getRow(0).getCell(1).setText("FTL: X");
            table2.getRow(0).getCell(2).setText("STL: X");
            table2.getRow(0).getCell(3).setText("LIENS: X");
            table2.getRow(0).getCell(4).setText("LIS: X");
            table2.getRow(0).getCell(5).setText("UCC: X");
            table2.getRow(0).getCell(6).setText("OTHER: X");

            // Add Judgment Details
            XWPFParagraph paragraph2 = document.createParagraph();
            paragraph2.setAlignment(ParagraphAlignment.CENTER);
            XWPFRun run = paragraph2.createRun();
            run.setBold(true);
            run.setText("JUDGMENT - Details (1)");

            XWPFTable detailsTable = document.createTable(3, 2);
            detailsTable.setWidth("100%");
            detailsTable.getRow(0).getCell(0).setText("Case #: 2022CV4310101317");
            detailsTable.getRow(0).getCell(1).setText("Recorded: 03/31/2022");
            detailsTable.getRow(1).getCell(0).setText("Inst/Book/Page: 10001");
            detailsTable.getRow(1).getCell(1).setText("Amount: 4536$");
            detailsTable.getRow(2).getCell(0).setText("Plaintiff: PECKNEL MUSIC COMPANY");
            detailsTable.getRow(2).getCell(1).setText("Defendant: VIRGINIA DELL GAMBLE");

            // Save the document to a file
            FileOutputStream out = new FileOutputStream("Judgment_Report.docx");
            document.write(out);
            out.close();
            document.close();

            System.out.println("Word document created successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
