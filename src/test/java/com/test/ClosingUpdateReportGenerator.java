package com.test;
import org.docx4j.openpackaging.packages.WordprocessingMLPackage;
import org.docx4j.openpackaging.parts.WordprocessingML.MainDocumentPart;
import org.docx4j.wml.*;
import org.docx4j.XmlUtils;
import org.docx4j.model.datastorage.migration.VariablePrepare;

import javax.xml.bind.JAXBElement;
import java.io.File;
import java.util.*;

public class ClosingUpdateReportGenerator {

    public static void main(String[] args) throws Exception {
        String templatePath = "C:/opt/template/corrected_test_template_v2.docx";
        String outputPath   = "C:/opt/reports/test_report.docx";

        // Load template
        WordprocessingMLPackage wordMLPackage = WordprocessingMLPackage.load(new File(templatePath));
        MainDocumentPart mainDocumentPart = wordMLPackage.getMainDocumentPart();

        Map<String, String> variables = new HashMap<>();
        variables.put("clientName", "ABC Client");
        variables.put("orderRefNo", "ORD-12345");
//        variables.put("borrowerName", "John Borrower");
//        variables.put("buyerName", "Jane Buyer");
//        variables.put("address", "123 Test Street, City");
//        variables.put("searchDt", "09/15/2025");

        replacePlaceholders(wordMLPackage, variables);

        // -------------------------------
        // 2. Fill instrument table
        // -------------------------------
        List<Map<String, String>> instruments = new ArrayList<>();
        instruments.add(createRow("Deed", "Book 123/Page 45", "09/01/2025", "Verified"));
        instruments.add(createRow("Mortgage", "Case #5678", "09/05/2025", "Pending"));
        instruments.add(createRow("Lien", "Book 555/Page 222", "09/10/2025", "Released"));

        fillTable(wordMLPackage, instruments, "Instrument Type");

     
        wordMLPackage.save(new File(outputPath));
        System.out.println("Report generated: " + outputPath);
    }

    // Utility to create a row map
    private static Map<String, String> createRow(String instType, String instNo, String recDt, String comments) {
        Map<String, String> row = new HashMap<>();
        row.put("instType", instType != null ? instType : "");
        row.put("instNo", instNo != null ? instNo : "");
        row.put("recDt", recDt != null ? recDt : "");
        row.put("status", comments != null ? comments : "");
        return row;
    }

    // Replace single placeholders in text
    private static void replacePlaceholders(WordprocessingMLPackage wordMLPackage, Map<String, String> variables) throws Exception {
        MainDocumentPart mainDocumentPart = wordMLPackage.getMainDocumentPart();

        VariablePrepare.prepare(wordMLPackage);
        mainDocumentPart.variableReplace(variables);
    }


    // Fill the first table in template
    private static void fillTable(WordprocessingMLPackage wordMLPackage,
    		List<Map<String, String>> items, String tableName) throws Exception {
        MainDocumentPart mainDocumentPart = wordMLPackage.getMainDocumentPart();

        // Get all tables in the document
        List<Object> tables = mainDocumentPart.getJAXBNodesViaXPath("//w:tbl", true);

        if (tables.isEmpty()) {
            System.out.println("No tables found in template!");
            return;
        }

        Tbl targetTable = null;

        // Find the table containing the keyword "Instrument Type"
        for (Object tblObj : tables) {
            Tbl table = (tblObj instanceof JAXBElement) ? (Tbl) ((JAXBElement<?>) tblObj).getValue() : (Tbl) tblObj;
            String tableXml = XmlUtils.marshaltoString(table, true);
            if (tableXml.contains(tableName)) {
                targetTable = table;
                break;
            }
        }

        if (targetTable == null) {
            System.out.println("Could not find table with keyword 'Instrument Type'!");
            return;
        }

        // Defensive: check rows
        if (targetTable.getContent().size() < 2) {
            System.out.println("⚠ Target table does not have a template row!");
            return;
        }

        // Assume row[0] = header, row[1] = template row with placeholders
        Tr templateRow = (Tr) targetTable.getContent().get(2);

        if (items == null || items.isEmpty()) {
            System.out.println("ℹ No data provided, leaving template row untouched.");
            return;
        }

        for (Map<String, String> item : items) {
            Tr newRow = (Tr) XmlUtils.deepCopy(templateRow);

            String xml = XmlUtils.marshaltoString(newRow, true);

            for (Map.Entry<String, String> entry : item.entrySet()) {
                String value = (entry.getValue() == null || entry.getValue().trim().isEmpty()) ? "" : entry.getValue();
                xml = xml.replace(entry.getKey() , value);
            }

            Tr filledRow = (Tr) XmlUtils.unmarshalString(xml);
            targetTable.getContent().add(filledRow);
        }

        // Remove the original template row
        targetTable.getContent().remove(templateRow);
    }
    
    
}
