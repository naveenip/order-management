package com.test;
import org.docx4j.openpackaging.packages.WordprocessingMLPackage;
import org.docx4j.openpackaging.parts.WordprocessingML.MainDocumentPart;
import org.docx4j.wml.Tbl;
import org.docx4j.wml.Tr;
import org.docx4j.model.datastorage.migration.VariablePrepare;
import org.docx4j.XmlUtils;

import java.io.File;
import java.util.*;

public class InvoiceGenerator2 {

    public static void main(String[] args) throws Exception {

        // Load the template
        File templateFile = new File("/opt/template/closing_update_template.docx");
        WordprocessingMLPackage wordMLPackage = WordprocessingMLPackage.load(templateFile);

        // Prepare variables for single placeholders
        Map<String, String> variables = new HashMap<>();
        variables.put("customerName", "Naveen Kumar");
        variables.put("invoiceDate", "24-Aug-2025");
        variables.put("invoiceNumber", "INV-2025-001");

        // Replace placeholders like ${customerName}
        replacePlaceholders(wordMLPackage, variables);

        // Prepare table data (rows)
        List<Map<String, String>> items = new ArrayList<>();
        items.add(createRow("Laptop", "1", "₹75,000"));
        items.add(createRow("Mouse", "2", "₹2,000"));
        items.add(createRow("Keyboard", "1", "₹4,000"));

        // Fill the table
        fillTable(wordMLPackage, items);

        // Save generated document
        wordMLPackage.save(new File("/opt/reports/generated_invoice.docx"));
        System.out.println("Invoice generated successfully!");
    }

    // Utility to create a row
    private static Map<String, String> createRow(String item, String qty, String price) {
        Map<String, String> row = new HashMap<>();
        row.put("item", item);
        row.put("qty", qty);
        row.put("price", price);
        return row;
    }

    // Replace simple placeholders in paragraphs
    private static void replacePlaceholders(WordprocessingMLPackage wordMLPackage, Map<String, String> variables) throws Exception {
        MainDocumentPart mainDocumentPart = wordMLPackage.getMainDocumentPart();

        // Prepare variables (fixes issues with split runs like ${na}{me})
        VariablePrepare.prepare(wordMLPackage);

        // Replace placeholders in the document
        mainDocumentPart.variableReplace(variables);
    }

    // Fill a table with multiple rows
    private static void fillTable(WordprocessingMLPackage wordMLPackage, List<Map<String, String>> items) throws Exception {
        MainDocumentPart mainDocumentPart = wordMLPackage.getMainDocumentPart();

        // Get the first table in the document
        List<Object> tables = mainDocumentPart.getJAXBNodesViaXPath("//w:tbl", true);

        if (tables.isEmpty()) {
            System.out.println("No table found in template!");
            return;
        }

        Tbl table = (Tbl) tables.get(0);

        // Assume the second row (index 1) is the template row (row 0 = header)
        Tr templateRow = (Tr) table.getContent().get(1);

        for (Map<String, String> item : items) {
            // Deep copy template row
            Tr newRow = (Tr) XmlUtils.deepCopy(templateRow);

            // Convert row to XML string
            String xml = XmlUtils.marshaltoString(newRow, true);

            // Replace placeholders like ${item}, ${qty}, ${price}
            for (Map.Entry<String, String> entry : item.entrySet()) {
                xml = xml.replace("${" + entry.getKey() + "}", entry.getValue());
            }

            // Convert back to Tr and add to table
            Tr filledRow = (Tr) XmlUtils.unmarshalString(xml);
            table.getContent().add(filledRow);
        }

        // Remove the template row
        table.getContent().remove(templateRow);
    }
}
