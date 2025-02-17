package com.order.management.service;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

import org.apache.poi.openxml4j.exceptions.InvalidFormatException;
import org.apache.poi.xwpf.usermodel.Borders;
import org.apache.poi.xwpf.usermodel.ParagraphAlignment;
import org.apache.poi.xwpf.usermodel.TableRowAlign;
import org.apache.poi.xwpf.usermodel.XWPFDocument;
import org.apache.poi.xwpf.usermodel.XWPFParagraph;
import org.apache.poi.xwpf.usermodel.XWPFRun;
import org.apache.poi.xwpf.usermodel.XWPFTable;
import org.apache.poi.xwpf.usermodel.XWPFTableCell;
import org.apache.poi.xwpf.usermodel.XWPFTableRow;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.CTTcPr;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.STMerge;

import com.order.management.entity.Order;

public class WordDocumentWriterTest {

    public static void main(String[] args) {
        // File path for the output Word document
//        String filePath = "C:/reports/output.docx";
    	String file = "C:/reports/invoice.docx";
	    Path filePath = Paths.get(file);
	    
	    
	    if (Files.exists(filePath)) {
	    	System.out.println("file exists");
	    }
        
        LocalDate today = LocalDate.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MMMM dd, yyyy");
        String formattedDate = today.format(formatter);

		// Create a new Word document
		try (XWPFDocument document = new XWPFDocument();
				FileOutputStream out = new FileOutputStream(file)) {

			XWPFParagraph logoAndHeading = document.createParagraph();
			logoAndHeading.setAlignment(ParagraphAlignment.LEFT);

			XWPFRun logoRun = logoAndHeading.createRun();
			String imagePath = "C:/reports/logo.png"; // Specify the path to your image
			FileInputStream imageStream = new FileInputStream(imagePath);
			try {
				logoRun.addPicture(imageStream,
						XWPFDocument.PICTURE_TYPE_PNG,
						imagePath,
						100 * 9525,
						100 * 9525);
			} catch (InvalidFormatException e) {
				e.printStackTrace();
			} 

			imageStream.close();

			logoRun.addTab();
			logoRun.addTab();
			XWPFRun titleRun = logoAndHeading.createRun();
			titleRun.setText("INVOICE");
			titleRun.setBold(true);
			titleRun.setFontSize(25);
			titleRun.setColor("ebba34");

			//Add a date & Invoice No
			XWPFParagraph dateSec = document.createParagraph();
			dateSec.setAlignment(ParagraphAlignment.RIGHT);

			XWPFRun dateSecRun = dateSec.createRun();
			dateSecRun.setText("Date: " + formattedDate);
			dateSecRun.addBreak();
			dateSecRun.setText("Invoice No: 323INV001");
			dateSecRun.setFontSize(12);

			// Add TO address
			XWPFParagraph subtitle = document.createParagraph();
			subtitle.setAlignment(ParagraphAlignment.LEFT);

			XWPFRun subtitleRun = subtitle.createRun();
			subtitleRun.setText("TO,");
			subtitleRun.addBreak();
			subtitleRun.setText("AVENUE 365 LENDER SERVICES, LLC");
			subtitleRun.addBreak();
			subtitleRun.setText("One Oxford Valley | 2300 East Lincoln Highway | Suite 700");
			subtitleRun.addBreak();
			subtitleRun.setText("Langhorne, PA 19047");
			subtitleRun.setFontSize(12);
			subtitleRun.addBreak();


			// Add a table
			XWPFTable table = document.createTable();
			table.setTableAlignment(TableRowAlign.CENTER);
			XWPFTableRow row1 = table.getRow(0);
			row1.getCell(0).setText("Invoice Attached");
			row1.addNewTableCell().setText("Exemptions (if any)");
			row1.addNewTableCell().setText("Payment Status");
			row1.addNewTableCell().setText("Total Additional Cost");
			row1.addNewTableCell().setText("Fee Approval from Client");
			row1.addNewTableCell().setText("Search Cost");
			row1.addNewTableCell().setText("Other Cost");
			row1.addNewTableCell().setText("Total Charges");
			
			for (XWPFTableCell cell : row1.getTableCells()) {
				XWPFParagraph paragraph = cell.getParagraphs().get(0);
				XWPFRun run = paragraph.createRun();
				run.setBold(true);
				run.setText(cell.getText()); 
				for (int i = 0; i < paragraph.getRuns().size(); i++) {
					paragraph.removeRun(0);
				}
				paragraph.addRun(run);
			}

			XWPFTableRow row2 = table.createRow();
			row2.getCell(0).setText("Data 1");
			row2.getCell(1).setText("Data 2");
			row2.getCell(2).setText("Data 3");
			row2.getCell(3).setText("Data 1");
			row2.getCell(4).setText("Data 2");
			row2.getCell(5).setText("Data 3");

			// Add a footer text
			XWPFParagraph paragraph = document.createParagraph();
			paragraph.setAlignment(ParagraphAlignment.CENTER);
			XWPFRun footerParaRun = paragraph.createRun();
			footerParaRun.addBreak();
			footerParaRun.addBreak();
			footerParaRun.addBreak();
			footerParaRun.addBreak();
			footerParaRun.setText("Make all checks payable to 'GN² Solutions");
			footerParaRun.addBreak();
			footerParaRun.setText("Thank you for your business!");
			footerParaRun.addBreak();
			footerParaRun.setText("Now accepting payments via: Check, ACH, Wire, Credit Card, & Paymints.io");
			footerParaRun.addBreak();
			footerParaRun.setText("All payments are due within 15 days or are subject to eighteen percent per annum interest and costs of collection.");
			footerParaRun.addBreak();
			footerParaRun.setText("All returned checks are subject to a thirty-dollar bank fee.");
			footerParaRun.addBreak();
			footerParaRun.setText("GN² Solutions");
			footerParaRun.addBreak();
			footerParaRun.setText("117 RPC Layout, Bangalore, Karnataka, India-560040. +91-(974) 314-8933 Ph:  Fax:  E-mail: orders@gn2solutions.com");
			footerParaRun.setFontSize(10);

			// Save the document
			document.write(out);
			System.out.println("document written successfully");

		} catch (IOException e) {
			e.printStackTrace();
		}
      
    }
    
    public static void createAbstractDoc(String filePath, String formattedDate) {
    	try (XWPFDocument document = new XWPFDocument();
    			FileOutputStream out = new FileOutputStream(filePath)) {


    		XWPFParagraph logoAndHeading = document.createParagraph();
    		logoAndHeading.setAlignment(ParagraphAlignment.LEFT);

    		// Add logo 
    		XWPFRun logoRun = logoAndHeading.createRun();
    		String imagePath = "C:/reports/logo.png"; // Specify the path to your image
    		FileInputStream imageStream = new FileInputStream(imagePath);
    		try {
    			logoRun.addPicture(imageStream,
    					XWPFDocument.PICTURE_TYPE_PNG,
    					imagePath,
    					100 * 9525,  // Width in EMU (1 pt = 12700 EMU, 1 pixel ~ 9525 EMU)
    					100 * 9525);
    		} catch (InvalidFormatException e) {
    			// TODO Auto-generated catch block
    			e.printStackTrace();
    		} // Height in EMU

    		imageStream.close();

    		logoRun.addTab();
    		logoRun.addTab();
    		XWPFRun titleRun = logoAndHeading.createRun();
    		titleRun.setText("INVOICE");
    		titleRun.setBold(true);
    		titleRun.setFontSize(25);
    		titleRun.setColor("ebba34");

    		//Add a date & Invoice No
    		XWPFParagraph dateSec = document.createParagraph();
    		dateSec.setAlignment(ParagraphAlignment.RIGHT);

    		XWPFRun dateSecRun = dateSec.createRun();
    		dateSecRun.setText("Date: " + formattedDate);
    		dateSecRun.addBreak();
    		dateSecRun.setText("Invoice No: 323INV001");
    		dateSecRun.setFontSize(12);

    		// Add TO address
    		XWPFParagraph subtitle = document.createParagraph();
    		subtitle.setAlignment(ParagraphAlignment.LEFT);

    		subtitle.setBorderTop(Borders.SINGLE);
    		subtitle.setBorderBottom(Borders.SINGLE);
    		subtitle.setBorderLeft(Borders.SINGLE);
    		subtitle.setBorderRight(Borders.SINGLE);

    		XWPFRun subtitleRun = subtitle.createRun();
    		subtitleRun.setText("TO,");
    		subtitleRun.addBreak();
    		subtitleRun.setText("AVENUE 365 LENDER SERVICES, LLC");
    		subtitleRun.addBreak();
    		subtitleRun.setText("One Oxford Valley | 2300 East Lincoln Highway | Suite 700");
    		subtitleRun.addBreak();
    		subtitleRun.setText("Langhorne, PA 19047");
    		subtitleRun.setFontSize(12);
    		subtitleRun.addBreak();

    		//    	            addClientInformation(document, null);
    		addKeyValuePair(document, "Client ID:", "12332", false);
    		addKeyValuePair(document, "Ref. No:", "REF101901", false);
    		document.createParagraph().setSpacingAfter(200);

    		addPropertyInfoSection(document, null);
    		document.createParagraph().setSpacingAfter(200);

    		// Add a table
    		XWPFTable table = document.createTable();
    		table.setTableAlignment(TableRowAlign.CENTER);
    		XWPFTableRow row1 = table.getRow(0);
    		row1.getCell(0).setText("Header 1");
    		row1.addNewTableCell().setText("Header 2");
    		row1.addNewTableCell().setText("Header 3");

    		XWPFTableRow row2 = table.createRow();
    		row2.getCell(0).setText("Data 1");
    		row2.getCell(1).setText("Data 2");
    		row2.getCell(2).setText("Data 3");

    		// Add a footer text
    		XWPFParagraph paragraph = document.createParagraph();
    		paragraph.setAlignment(ParagraphAlignment.CENTER);
    		XWPFRun footerParaRun = paragraph.createRun();
    		footerParaRun.addBreak();
    		footerParaRun.addBreak();
    		footerParaRun.addBreak();
    		footerParaRun.addBreak();
    		footerParaRun.setText("Make all checks payable to 'GN² Solutions");
    		footerParaRun.addBreak();
    		footerParaRun.setText("Thank you for your business!");
    		footerParaRun.addBreak();
    		footerParaRun.setText("Now accepting payments via: Check, ACH, Wire, Credit Card, & Paymints.io");
    		footerParaRun.addBreak();
    		footerParaRun.setText("All payments are due within 15 days or are subject to eighteen percent per annum interest and costs of collection.");
    		footerParaRun.addBreak();
    		footerParaRun.setText("All returned checks are subject to a thirty-dollar bank fee.");
    		footerParaRun.addBreak();
    		footerParaRun.setText("GN² Solutions");
    		footerParaRun.addBreak();
    		footerParaRun.setText("117 RPC Layout, Bangalore, Karnataka, India-560040. +91-(974) 314-8933 Ph:  Fax:  E-mail: orders@gn2solutions.com");
    		footerParaRun.setFontSize(10);

    		// Save the document
    		document.write(out);
    		System.out.println("Word document written successfully: " + filePath);

    	} catch (IOException e) {
    		e.printStackTrace();
    	}
    }
    
    private static void addClientInformation(XWPFDocument document, Order order) {
   	    XWPFTable table = document.createTable(3, 2);
        table.setWidth("100%");

        XWPFTableRow titleRow = table.getRow(0);
        XWPFTableCell titleCell = titleRow.getCell(0);
        titleCell.setText("Client Information");
        CTTcPr titleCellPr = titleCell.getCTTc().addNewTcPr();
        titleCellPr.addNewShd().setFill("D9D9D9"); // Gray background

        // Merge the header cell across both columns
        titleRow.getCell(1).getCTTc().addNewTcPr().addNewVMerge().setVal(STMerge.CONTINUE);
        titleCellPr.addNewGridSpan().setVal(BigInteger.valueOf(2)); // Spans 2 columns

        XWPFTableRow nameRow = table.getRow(1);
        nameRow.getCell(0).setText("Name:");
        nameRow.getCell(1).setText("CL100003");

        XWPFTableRow refRow = table.getRow(2);
        refRow.getCell(0).setText("Ref. No.:");
        refRow.getCell(1).setText("100003");
   }
    
    private static void addKeyValuePair(XWPFDocument document, String key, String value, boolean isBold) {
		XWPFParagraph paragraph = document.createParagraph();
		paragraph.setSpacingAfter(0); 
        paragraph.setSpacingBefore(0);
		XWPFRun run = paragraph.createRun();
		run.setText(key);
		run.setBold(true);

		if (value!=null && !value.isEmpty()) {
			run = paragraph.createRun();
			run.setText(" " + value);
			run.setBold(isBold);
		}
	} 
    
    
    private static void addPropertyInfoSection(XWPFDocument document, Order order) {
   	 XWPFTable table = document.createTable(7, 4);
        table.setWidth("100%");

        XWPFTableRow titleRow = table.getRow(0);
        XWPFTableCell titleCell = titleRow.getCell(0);
        titleCell.setText("Property Information");
        CTTcPr titleCellPr = titleCell.getCTTc().addNewTcPr();
        titleCellPr.addNewShd().setFill("D9D9D9"); // Gray background
        titleRow.getCell(1).getCTTc().addNewTcPr().addNewVMerge().setVal(STMerge.CONTINUE);
        titleCellPr.addNewGridSpan().setVal(BigInteger.valueOf(4)); // Spans 4 columns

        XWPFParagraph titleParagraph = titleCell.getParagraphs().get(0);
        XWPFRun titleRun = titleParagraph.createRun();
        titleRun.setBold(true);
        titleRun.setFontSize(11);
        titleRun.setFontFamily("Arial");

        // Second Row: Borrower/Owner
        XWPFTableRow ownerRow = table.getRow(1);
        ownerRow.getCell(0).setText("Borrower/Owner Name(s):");
        ownerRow.getCell(1).setText("Sachin Bansal");
        ownerRow.getCell(2).setText("Address:");
        ownerRow.getCell(3).setText("#817, AAAA  BBB  CC London");

        XWPFTableRow propertyTypeRow = table.getRow(2);
        propertyTypeRow.getCell(0).setText("Property Type:");
        propertyTypeRow.getCell(1).setText("Resedential");
        propertyTypeRow.getCell(2).setText("Address Searched:");
        propertyTypeRow.getCell(3).setText("#817, AAAA  BBB  CC London");
        
        XWPFTableRow stateRow = table.getRow(3);
        stateRow.getCell(0).setText("State:");
        stateRow.getCell(1).setText("London");
        stateRow.getCell(2).setText("County:");
        stateRow.getCell(3).setText("Universal Kingdom");

        XWPFTableRow sectionRow = table.getRow(4);
        sectionRow.getCell(0).setText("Section:");
        sectionRow.getCell(1).setText("B");
        sectionRow.getCell(2).setText("Block/Square:");
        sectionRow.getCell(3).setText("102");
//        sectionRow.addNewTableCell().setText(propInfo.getPlat());

        XWPFTableRow parcelRow = table.getRow(5);
        parcelRow.getCell(0).setText("Parcel ID:");
        parcelRow.getCell(1).setText("P10001");
        parcelRow.getCell(2).setText("Subdivision:");
        parcelRow.getCell(3).setText("A SUBDIV");

        // Ninth Row: PUD/HOA Details
        XWPFTableRow pudRow = table.getRow(6);
        pudRow.getCell(0).setText("PUD/HOA:");
        pudRow.getCell(1).setText("PUA HOA UUUAUAU  AUUAUA UAUAU UAUUAU UAUUA");
        CTTcPr cellPr = pudRow.getCell(1).getCTTc().addNewTcPr();
        cellPr.addNewGridSpan().setVal(BigInteger.valueOf(3)); // Merge 3 cells (1st + 2nd + 3rd columns)
        
   } 
}
