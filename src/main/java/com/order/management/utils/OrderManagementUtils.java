package com.order.management.utils;

import java.io.File;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.xml.bind.JAXBElement;

import org.apache.log4j.Logger;
import org.docx4j.XmlUtils;
import org.docx4j.model.datastorage.migration.VariablePrepare;
import org.docx4j.openpackaging.packages.WordprocessingMLPackage;
import org.docx4j.openpackaging.parts.WordprocessingML.MainDocumentPart;
import org.docx4j.wml.Tbl;
import org.docx4j.wml.Tr;

import com.order.management.conroller.AbstractController;
import com.order.management.entity.ClosingUpdate;
import com.order.management.entity.ClosingUpdateInstDtls;
import com.order.management.entity.Order;

public class OrderManagementUtils {
	
	private static final Logger logger = Logger.getLogger(AbstractController.class);
	
	public static void generateClosingUpdateReport(Order order, String fileName) throws Exception {
		
        File templateFile = new File("/opt/template/closing_update_template.docx");
        WordprocessingMLPackage wordMLPackage = WordprocessingMLPackage.load(templateFile);

        logger.info("Prepare variables for single placeholders");
        Map<String, String> variables = new HashMap<>();
        List<Map<String, String>> items = new ArrayList<>();
        
        variables.put("clientName", order.getClientId());
        variables.put("orderRefNo", order.getOrderRefNo());
        variables.put("borrowerName", order.getBorrowerName());
        variables.put("buyerName", order.getBuyerName());
        variables.put("address", order.getAddress());
        variables.put("searchDt", "");
        
        ClosingUpdate clud = order.getClosingUpdate();
        if(clud != null) {
        	variables.put("landRecPriorDt", parseDate(clud.getLandRecordEffPriorDt()) );
            variables.put("landRecCurrDt", parseDate(clud.getLandRecordEffCurrDt()));
            variables.put("genComments", clud.getGeneralComments());
            
            List<ClosingUpdateInstDtls> instDtls =  clud.getInstrDtls();
            if(!instDtls.isEmpty()) {
            	for(ClosingUpdateInstDtls inst: instDtls) {
            		items.add(createRow(inst.getInstType(), inst.getInstNo(),
            				parseDate(inst.getRecDt()), inst.getComments()));
            	}
            }
        }

        replacePlaceholders(wordMLPackage, variables);

        fillTable(wordMLPackage, items, "Instrument Type");

        logger.info("Before saving the generated document");
        wordMLPackage.save(new File(fileName));
        logger.info("Closing Update report generated successfully!");
	}
	
	// Utility to create a row
    private static Map<String, String> createRow(String item, String qty, String price, String comments) {
        Map<String, String> row = new HashMap<>();
        row.put("instType", item);
        row.put("instNo", qty);
        row.put("recDt", price);
        row.put("comments", comments);
        return row;
    }

    // Replace simple placeholders in paragraphs
    private static void replacePlaceholders(WordprocessingMLPackage wordMLPackage, Map<String, String> variables) throws Exception {
        MainDocumentPart mainDocumentPart = wordMLPackage.getMainDocumentPart();

        VariablePrepare.prepare(wordMLPackage);
        mainDocumentPart.variableReplace(variables);
    }

    // Fill a table with multiple rows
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
        Tr templateRow = (Tr) targetTable.getContent().get(1);

        if (items == null || items.isEmpty()) {
            System.out.println("ℹ No data provided, leaving template row untouched.");
            return;
        }

        for (Map<String, String> item : items) {
            Tr newRow = (Tr) XmlUtils.deepCopy(templateRow);

            String xml = XmlUtils.marshaltoString(newRow, true);

            for (Map.Entry<String, String> entry : item.entrySet()) {
                String value = (entry.getValue() == null || entry.getValue().trim().isEmpty()) ? "" : entry.getValue();
                xml = xml.replace( entry.getKey(), value);
            }

            Tr filledRow = (Tr) XmlUtils.unmarshalString(xml);
            targetTable.getContent().add(filledRow);
        }

        // Remove the original template row
        targetTable.getContent().remove(templateRow);
    }

    
    public static String parseDate(Date date) {
    	if (date == null) {
            return "";
        }
    	String DATE_PATTERN = "MM/dd/yyyy";
        SimpleDateFormat sdf = new SimpleDateFormat(DATE_PATTERN);
        return sdf.format(date);
    }

}
