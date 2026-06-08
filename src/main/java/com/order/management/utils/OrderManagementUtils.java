package com.order.management.utils;

import java.io.File;
import java.math.BigInteger;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.BiConsumer;
import java.util.function.Function;
import java.util.stream.Collectors;

import javax.xml.bind.JAXBElement;

import org.apache.log4j.Logger;
import org.apache.poi.util.StringUtil;
import org.docx4j.TraversalUtil;
import org.docx4j.TraversalUtil.Callback;
import org.docx4j.XmlUtils;
import org.docx4j.jaxb.Context;
import org.docx4j.model.datastorage.migration.VariablePrepare;
import org.docx4j.openpackaging.packages.WordprocessingMLPackage;
import org.docx4j.openpackaging.parts.Part;
import org.docx4j.openpackaging.parts.WordprocessingML.HeaderPart;
import org.docx4j.openpackaging.parts.WordprocessingML.MainDocumentPart;
import org.docx4j.openpackaging.parts.relationships.Namespaces;
import org.docx4j.openpackaging.parts.relationships.RelationshipsPart;
import org.docx4j.org.apache.poi.poifs.property.Child;
import org.docx4j.relationships.Relationship;
import org.docx4j.wml.CTBookmark;
import org.docx4j.wml.CTMarkupRange;
import org.docx4j.wml.ContentAccessor;
import org.docx4j.wml.ObjectFactory;
import org.docx4j.wml.P;
import org.docx4j.wml.Tbl;
import org.docx4j.wml.Text;
import org.docx4j.wml.Tr;

import com.order.management.conroller.AbstractController;
import com.order.management.entity.ClosingUpdate;
import com.order.management.entity.ClosingUpdateInstDtls;
import com.order.management.entity.JudgmentCase;
import com.order.management.entity.Order;
import com.order.management.entity.OrderAdditionalInfo;
import com.order.management.entity.OrderCEDtls;
import com.order.management.entity.OrderCRs;
import com.order.management.entity.OrderChainOfTitle;
import com.order.management.entity.OrderDeedInfo;
import com.order.management.entity.OrderInvoice;
import com.order.management.entity.OrderJudgLiens;
import com.order.management.entity.OrderLegalInfo;
import com.order.management.entity.OrderMortgageInfo;
import com.order.management.entity.OrderPropertyInfo;
import com.order.management.entity.OrderTaxAssesment;
import com.order.management.entity.TaxDetails;

public class OrderManagementUtils {
	
	private static final Logger logger = Logger.getLogger(OrderManagementUtils.class);
	
	
	public static void generateAbstractReport(Order order, String fileName) throws Exception {
		
        File templateFile = new File("/opt/template/general_orders_template.docx");
        WordprocessingMLPackage wordMLPackage = WordprocessingMLPackage.load(templateFile);

        logger.info("Prepare variables for single placeholders");
        Map<String, String> variables = new HashMap<>();
        
        variables.put("title", order.getOrderType().toUpperCase() + " REPORT");
        variables.put("orderType", order.getOrderType());
        variables.put("clientRefNo", order.getCustRefNo());
        variables.put("clientName", order.getClientId());
        variables.put("propRefNo", order.getOrderRefNo());
        variables.put("searchDt", parseDate(order.getReceivedDt()));
        
        variables.put("ownerName", order.getBorrowerName());
        variables.put("buyerName", order.getBuyerName());
        variables.put("addr", order.getAddress());
        variables.put("state", order.getStateName());
        variables.put("county", order.getCountyName());
        variables.put("pType", order.getPropertyType());
        variables.put("parcelId", order.getParcelId() );
        
        OrderPropertyInfo propInfo = order.getOrderPropertyInfo();
        if(propInfo != null) {
            variables.put("subDiv", propInfo.getSubDiv());
            variables.put("acr", String.valueOf(propInfo.getAcres()));
            variables.put("section", propInfo.getSection());
            variables.put("block", propInfo.getBlock());
            variables.put("lot", String.valueOf(propInfo.getLot()) );
            variables.put("plat", propInfo.getPlat() );
            variables.put("pud", propInfo.getPuHoa() );
            variables.put("effDt", parseDate(propInfo.getCertifiedDt()));
        }
        logger.info("Added the property Information");
        
        List<OrderDeedInfo> deedList = order.getOrderDeedInfo();
        AtomicInteger slNo = new AtomicInteger(1);
        repeatSectionByBookmark(wordMLPackage, "deedSection",5, deedList, deed -> {
            Map<String, String> vars = new HashMap<>();
            vars.put("dtype", deed.getDeedType());
            vars.put("vestedin", deed.getVestee());
            vars.put("grantor", deed.getGrantor());
            vars.put("vesting", deed.getVestee());
            vars.put("dcon", "$" + String.valueOf(deed.getConsideration()));
            vars.put("ddt", parseDate(deed.getDt()));
            vars.put("drecdt", parseDate(deed.getRec()));
            vars.put("dbkpg", deed.getBk() +"/" + deed.getPg());
            vars.put("ddoctype", deed.getDocType());
            vars.put("ddocno", deed.getDocId());
            vars.put("isdeed", deed.isDeedAttached()? "YES" : "NO");
            vars.put("feetype", "");
            vars.put("dcomments", deed.getComments());
            vars.put("dslno", String.valueOf(slNo.getAndIncrement()));
            
            return vars;
        });
        logger.info("Added the Deed History");
        
        List<OrderChainOfTitle> titleList = order.getOrderChainOfTitle();
        AtomicInteger cSlNo = new AtomicInteger(1);
        repeatSectionByBookmark(wordMLPackage, "titleSection", 4, titleList, deed -> {
        	Map<String, String> vars = new HashMap<>();
            vars.put("cdeedtype", deed.getDeedType());
            vars.put("cgrantee", deed.getGrantee());
            vars.put("cgrantor", deed.getGrantor());
            vars.put("cvesting", deed.getVestee());
            vars.put("ccon", "$" + String.valueOf(deed.getConsideration()));
            vars.put("cdt", parseDate(deed.getDt()));
            vars.put("crecdt", parseDate(deed.getRec()));
            vars.put("cbkpg", deed.getBk() +"/" + deed.getPg());
            vars.put("cdoctype", deed.getDocType());
            vars.put("cdocno", deed.getDocId());
            vars.put("cisdeed", deed.getDeedAttached());
            vars.put("ccomments", deed.getComments());
            vars.put("cslno", String.valueOf(cSlNo.getAndIncrement()));
            
            return vars;
        });
        logger.info("Added the Chain of Title History");
        
        List<OrderMortgageInfo> mortgageInfoList = order.getOrderMortgageInfo();
        AtomicInteger mSlNo = new AtomicInteger(1);
        repeatSectionByBookmark(wordMLPackage, "mortSection", 4, mortgageInfoList, mortg -> {
            Map<String, String> vars = new HashMap<>();
            vars.put("mtype", mortg.getMortgageType());
            vars.put("mslno", String.valueOf(mSlNo.getAndIncrement()));
            if("Assignment".equalsIgnoreCase(mortg.getMortgageType())) {
            	vars.put("mlabel1", "Mortgagor(s)");
                vars.put("mlabel2", "Assignor");
            } else {
            	vars.put("mlabel1", "Mortgagee(s)");
                vars.put("mlabel2", "Assignee");
            }
            
            vars.put("lender", mortg.getLender());
            vars.put("mortgee", mortg.getMortagee());
            vars.put("mamt", String.valueOf(mortg.getAmount()));
            vars.put("mdt", parseDate(mortg.getDt()));
            vars.put("mrecdt", parseDate(mortg.getRec()));
            vars.put("mmtdt", parseDate(mortg.getMaturityDt()));
            vars.put("mbkpg", mortg.getBk() +"/" + mortg.getPg());
            vars.put("mdoctype", mortg.getDocType());
            vars.put("mdocno", mortg.getDocId());
            vars.put("mcolse", mortg.isClose() ? "YES": "NO");
            vars.put("mopen", mortg.isOpen() ? "YES": "NO");
            vars.put("mtrustee", mortg.getTrustee());
            vars.put("mcomments", mortg.getComments());
            
            return vars;
        });
        logger.info("Added the Mortgage History");
        
        OrderLegalInfo legalInfo = order.getOrderLegalInfo();
        if(legalInfo != null) {
        	variables.put("legalInfo", legalInfo.getLegalInfo());
        }
        logger.info("Added the legal Info");
        
        rebuildJudgmentsCaseDtls(order);
        List<OrderJudgLiens> judgs = order.getOrderJudgLiens();
        repeatSectionByBookmark(wordMLPackage, "judgSection", 3, judgs, j -> {
        	Map<String, String> vars = new HashMap<>();
            vars.put("namesrun", j.getNamesRun());
            vars.put("namescomm", j.getNamesComments());
            vars.put("judg", j.getJudTemp());
            vars.put("ftl", j.getFtlTemp());
            vars.put("stl", j.getStlTemp());
            vars.put("lien", j.getLienTemp());
            vars.put("lis", j.getLisTemp());
            vars.put("ucc", j.getUccTemp());
            vars.put("oth", j.getOtherTemp());
            return vars;
        });
        logger.info("Added the Judgment Section details");
        List<JudgmentCase> cases = new ArrayList<>();
        for(OrderJudgLiens j: judgs) {
        	cases.addAll(j.getJudgCases());
        }
        repeatSectionByBookmark(wordMLPackage, "caseDtlsSection", 3, cases, caseItem -> {
    		Map<String, String> map = new HashMap<>();
    		OrderJudgLiens j = caseItem.getJudgLien();
    		map.put("namesrun", j.getNamesRun());
            map.put("casetype", caseItem.getCaseType());
            map.put("caseslno", String.valueOf(caseItem.getSlNo()));
            map.put("caseno", caseItem.getCaseNo());
            map.put("caserecdt", parseDate(caseItem.getRecordedDt()));
            map.put("casebkpg", caseItem.getCaseBkNo() + "/" + caseItem.getCasePgNo());
            map.put("caseamt", "$" + caseItem.getCaseAmt());
            map.put("casedoctype", caseItem.getCaseDocType());
            map.put("casedocno", caseItem.getDocId());
            map.put("caseplaint ", caseItem.getPlaintiff());
            map.put("casedefen", caseItem.getDependent());
            map.put("casecomm", caseItem.getComments());
            return map;
    	});
        logger.info("Added the Judgment Case details");
        if(judgs.size()>0) {
        	variables.put("judgliencomm", judgs.get(0).getBlockLot());
        	variables.put("judgpicjcomm", judgs.get(0).getPiCjScComments());
        	variables.put("judggencomm", judgs.get(0).getComments());
        	logger.info("Added Judgment comments");
        }
       
        List<Map<String, String>> judgItems = new ArrayList<>();
        for(OrderJudgLiens jud: judgs) {
        	judgItems.add(createNamesRow(jud.getNamesRun(), jud.getBankruptcy(), jud.getBankruptcyRes()));
        }
		fillTable(wordMLPackage, judgItems, "JUDG NAMES RUN");
		logger.info("Judgment names table added");
        
        List<OrderTaxAssesment> taxList = order.getOrderTaxAssesments();
        AtomicInteger tSlNo = new AtomicInteger(1);
        repeatSectionByBookmark(wordMLPackage, "taxSection", 17, taxList, tax -> {
        	Map<String, String> vars = new HashMap<>();
            vars.put("tslno", String.valueOf(tSlNo.getAndIncrement()));
            vars.put("tparcelid", order.getParcelId());
            vars.put("tyear", String.valueOf(tax.getAssessYear()));
            vars.put("tland", "$"+ String.valueOf(tax.getLand()));
            vars.put("tbuilding", "$"+  String.valueOf(tax.getBuilding()));
            vars.put("tassval", "$"+  String.valueOf(tax.getAssessVal()));
            vars.put("tauth", tax.getTaxAuthority());
            vars.put("taccno", tax.getPayAccNo());
            vars.put("tphno", tax.getPayPhoneNo());
            vars.put("tzipcode", tax.getPayZipCode());
            vars.put("tpayaddr", tax.getPayAddr());
            vars.put("tpaybleto", tax.getPayableTo());
            
            vars.put("t1stq", tax.getFirstQuarter());
            vars.put("t2ndq", tax.getSecondQuarter());
            vars.put("t3rdq", tax.getThirdQuarter());
            vars.put("t4thq", tax.getFourthQuarter());
            vars.put("1qstatus", tax.getFirstQuarterStatus());
            vars.put("2qstatus", tax.getSecondQuarterStatus());
            vars.put("3qstatus", tax.getThirdQuarterStatus());
            vars.put("4qstatus", tax.getFourthQuarterStatus());
            vars.put("1qamt", String.valueOf(tax.getFirstQuarterAmt()));
            vars.put("2qamt", String.valueOf(tax.getSecondQuarterAmt()));
            vars.put("3qamt", String.valueOf(tax.getThirdQuarterAmt()));
            vars.put("4qamt", String.valueOf(tax.getFourthQuarterAmt()));
            vars.put("1qdt", parseDate(tax.getFirstQuarterDt()));
            vars.put("2qdt", parseDate(tax.getSecondQuarterDt()));
            vars.put("3qdt", parseDate(tax.getThirdQuarterDt()));
            vars.put("4qdt", parseDate(tax.getFourthQuarterDt()));
            vars.put("1qddt", parseDate(tax.getFirstQuarterDueDt()));
            vars.put("2qddt", parseDate(tax.getSecondQuarterDueDt()));
            vars.put("3qddt", parseDate(tax.getThirdQuarterDueDt()));
            vars.put("4qddt", parseDate(tax.getFourthQuarterDueDt()));
            
            vars.put("tint", "$"+ String.valueOf(tax.getIntrest()));
            vars.put("basetax", "$"+ String.valueOf(tax.getBaseTax()));
            vars.put("tdelinq", tax.getDelinquent());
            vars.put("tdelinqdt", parseDate(tax.getDelinquencyDt()));
            vars.put("twaterchg", tax.getWaterSewerChg());
            vars.put("tstormchg", tax.getStroamSewerChg());
            vars.put("tcomm", tax.getComments());
            vars.put("tisaddltax", tax.isAddlTaxAdded()? "YES": "NO");
            
            return vars;
        });
        logger.info("Added the TAX details");
        
        
        List<OrderCRs> crs = order.getOrderCRs();
        StringBuilder sb = new StringBuilder();
        for(OrderCRs cr: crs) {
        	sb.append(cr.getCrRow());
        	sb.append("\n");
        }
        variables.put("crs", sb.toString());
        logger.info("Added the CR info");
        
        OrderAdditionalInfo addlInfo = order.getOrderAddlInfo();
        variables.put("addlInfo", addlInfo.getAddlInfo());
        logger.info("Aded the additional Info");
        
        replacePlaceholders(wordMLPackage, variables);

        logger.info("Before saving the generated document");
        wordMLPackage.save(new File(fileName));
        logger.info("Closing Update report generated successfully!");
	}
	
	public static void generateClosingUpdateReport(Order order, String fileName) throws Exception {
		
        File templateFile = new File("/opt/template/closing_update_template.docx");
        WordprocessingMLPackage wordMLPackage = WordprocessingMLPackage.load(templateFile);

        logger.info("Prepare variables for single placeholders");
        Map<String, String> variables = new HashMap<>();
        List<Map<String, String>> items = new ArrayList<>();
        
        variables.put("title", order.getOrderType().toUpperCase() + " REPORT");
        variables.put("clientName", order.getClientId());
        variables.put("clientRefNo", order.getCustRefNo());
        variables.put("orderRefNo", order.getOrderRefNo());
        variables.put("borrowerName", order.getBorrowerName());
        variables.put("buyerName", order.getBuyerName());
        variables.put("address", order.getAddress());
        variables.put("parcelId", order.getParcelId());
        variables.put("taxYear", String.valueOf(LocalDate.now().getYear()));
        TaxDetails taxDtls = order.getTaxDtls();
        variables.put("totTaxDue", taxDtls.getTotTaxDue().toString());
        variables.put("totTaxPaid", taxDtls.getTotTaxPaid().toString());
        variables.put("taxComments", order.getTaxDtls()!=null ? order.getTaxDtls().getGenComments():"N/A" );
        
        ClosingUpdate clud = order.getClosingUpdate();
        if(clud != null) {
        	variables.put("searchDt", parseDate(clud.getSearchDt()));
        	variables.put("landRecPriorDt", parseDate(clud.getLandRecordEffPriorDt()) );
            variables.put("landRecCurrDt", parseDate(clud.getLandRecordEffCurrDt()));
            variables.put("judgPriorDt", parseDate(clud.getJudgLienPriorDt()) );
            variables.put("judgCurrDt", parseDate(clud.getJudgLienCurrDt()));
            variables.put("probatesPriorDt", parseDate(clud.getProbatesPriorDt()) );
            variables.put("probatesCurrDt", parseDate(clud.getProbatesCurrDt()));
            variables.put("uccPriorDt", parseDate(clud.getUccPriorDt()) );
            variables.put("uccCurrDt", parseDate(clud.getUccCurrDt()));
            variables.put("otherPriorDt", parseDate(clud.getOtherTypePriorDt()));
            variables.put("otherCurrDt", parseDate(clud.getOtherTypeCurrDt()));
            variables.put("landRecUnverRecDt", parseDate(clud.getLandRecordEffUnverifiedDt()));
            variables.put("judgUnverRecDt", parseDate(clud.getJudgLienUnverifiedDt()));
            
            variables.put("genComments", clud.getGeneralComments());
            
            List<ClosingUpdateInstDtls> instDtls =  clud.getInstrDtls();
            instDtls.sort(Comparator.comparing(ClosingUpdateInstDtls::getRecDt)); //Sorting to display oldest instrument first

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
	
	
	public static void generateOrderInvoice(Order order, String fileName) throws Exception {
		
        File templateFile = new File("/opt/template/gn_invoice_template.docx");
        WordprocessingMLPackage wordMLPackage = WordprocessingMLPackage.load(templateFile);

        logger.info("Prepare variables for single placeholders");
        Map<String, String> variables = new HashMap<>();
        OrderInvoice invoice = order.getOrderInvoice();
        
        variables.put("invGenDt", parseDate(new Date()));
        variables.put("invNo", invoice.getInvNo());
        variables.put("addr", order.getAddress());
        variables.put("mobNo", "N/A");
        variables.put("custRefNo", order.getCustRefNo());
        variables.put("orderRefNo", order.getOrderRefNo());
        variables.put("orderType", order.getOrderType());
        variables.put("searchCost", "$" + invoice.getSearchCost());
        variables.put("feeApproval", "$" + invoice.getFeeApproval());
        variables.put("otherCost", "$" + invoice.getOtherCost());
        variables.put("totChg", "$" + invoice.getTotChg() );
        variables.put("ownerName",  order.getBorrowerName());
        variables.put("ownerAddr",  order.getAddress());
        

        replacePlaceholders(wordMLPackage, variables);

        logger.info("Before saving the generated invioce document");
        wordMLPackage.save(new File(fileName));
        logger.info("Invoice generated successfully!");
	}
	
	
	public static void generateOrderCe(Order order, OrderCEDtls ce,
			String fileName, String template) throws Exception {
		
        File templateFile = new File(template);
        WordprocessingMLPackage wordMLPackage = WordprocessingMLPackage.load(templateFile);

        logger.info("Prepare variables for single placeholders");
        Map<String, String> variables = new HashMap<>();
        
        variables.put("currDt", parseDate(new Date()));
        variables.put("ceName", ce.getLaName());
        variables.put("orderRefNo", order.getOrderRefNo());
        variables.put("productType", ce.getProductType());
        
        if(ce.isNoAddr()) {
        	variables.put("addr", "");
            variables.put("state", "");
            variables.put("county", "");
            variables.put("parcelId", "" );
            variables.put("ownerName",  "");
        } else {
        	variables.put("addr", order.getAddress());
            variables.put("state", order.getStateName());
            variables.put("county", order.getCountyName());
            variables.put("parcelId", order.getParcelId() );
            variables.put("ownerName",  order.getBorrowerName());
        }
        
        variables.put("splReq",  ce.getSplRequirement());
        replacePlaceholders(wordMLPackage, variables);

        logger.info("Before saving the generated CE document");
        wordMLPackage.save(new File(fileName));
        logger.info("CE generated successfully!");
	}
	
	
	
    private static Map<String, String> createRow(String item, String qty, String price, String comments) {
        Map<String, String> row = new HashMap<>();
        row.put("instType", item);
        row.put("instNo", qty);
        row.put("recDt", price);
        row.put("comments", comments);
        return row;
    }
    
    private static Map<String, String> createNamesRow(String run, String ssn, String results) {
        Map<String, String> row = new HashMap<>();
        row.put("nr", run);
        row.put("nssn", ssn);
        row.put("nres", results);
        return row;
    }

    // Replace simple place holders in paragraphs
    private static void replacePlaceholders(WordprocessingMLPackage wordMLPackage, Map<String, String> variables) throws Exception {
        
        Map<String, String> safeVariables = new HashMap<>();
        for (Map.Entry<String, String> entry : variables.entrySet()) {
        	String val = entry.getValue();
            safeVariables.put(entry.getKey(), StringUtil.isBlank(val) ? "N/A" : val);
        }

        VariablePrepare.prepare(wordMLPackage);
        MainDocumentPart mainPart = wordMLPackage.getMainDocumentPart();
        mainPart.variableReplace(safeVariables);
        
        RelationshipsPart relPart = mainPart.getRelationshipsPart();
        List<Relationship> headers = wordMLPackage.getMainDocumentPart().getRelationshipsPart().getRelationshipsByType(Namespaces.HEADER);
        for (Relationship rel : headers) {
            Part part = relPart.getPart(rel);
            if (part instanceof HeaderPart) {
                ((HeaderPart) part).variableReplace(safeVariables);
            }
        }
    }

    private static void fillTable(WordprocessingMLPackage wordMLPackage,
    		List<Map<String, String>> items, String tableName) throws Exception {
        MainDocumentPart mainDocumentPart = wordMLPackage.getMainDocumentPart();

        // Get all tables in the document
        List<Object> tables = mainDocumentPart.getJAXBNodesViaXPath("//w:tbl", true);

        if (tables.isEmpty()) {
            logger.info("No tables found in template!");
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
            logger.info("Could not find table with keyword :: "+ tableName);
            return;
        }

        // Defensive: check rows
        if (targetTable.getContent().size() < 2) {
            logger.info("⚠ Target table does not have a template row!");
            return;
        }

        // Assume row[0] = header, row[1] = template row with placeholders
        Tr templateRow = (Tr) targetTable.getContent().get(1);

        if (items == null || items.isEmpty()) {
            logger.info("ℹ No data provided, leaving template row untouched.");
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
    
    
    public static <T> void repeatSectionByBookmark(WordprocessingMLPackage wordMLPackage,
            String bookmarkName,
            int contentLen,
            List<T> dataList,
            Function<T, Map<String, String>> mapFunction) throws Exception {

    	CTBookmark start = findBookmark(wordMLPackage, bookmarkName);
    	if (start == null) {
    		throw new RuntimeException("Bookmark not found: " + bookmarkName);
    	}

    	CTMarkupRange end = findBookmarkEnd(wordMLPackage, start.getId());
    	if (end == null) {
    		throw new RuntimeException("Bookmark end not found for: " + bookmarkName);
    	}

    	P startP = (P) getParentParagraph(start);
    	ContentAccessor contentParent = null;
    	Object parent = ((org.jvnet.jaxb2_commons.ppp.Child) startP).getParent();
    	parent = XmlUtils.unwrap(parent); // <-- Important
    	if (parent instanceof ContentAccessor) {
    	    contentParent = (ContentAccessor) parent;
    	} else {
    	    logger.warn("Parent is not a ContentAccessor, but a " + parent.getClass().getName());
    	}
    	
        List<Object> parentContent = contentParent.getContent();
    	List<Object> mainContent = wordMLPackage.getMainDocumentPart().getContent();
    	int startIndex = parentContent.indexOf(startP);
    	int endIndex = startIndex + contentLen;

    	if (startIndex == -1 || endIndex == -1 || startIndex > endIndex) {
    		throw new RuntimeException("Invalid bookmark position for: " + bookmarkName);
    	}

    	logger.info("Extract template block (content between start and end)");
    	List<Object> templateContent = new ArrayList<>();
    	for (int i = startIndex + 1; i < endIndex; i++) {
    		templateContent.add(mainContent.get(i));
    	}

    	for (int i = endIndex - 1; i > startIndex; i--) {
    		mainContent.remove(i);
    	}

    	int insertIndex = startIndex + 1;
    	for (T item : dataList) {
    		Map<String, String> vars = mapFunction.apply(item);

    		for (Object block : templateContent) {
    			Object cloned = XmlUtils.deepCopy(block);
    			replaceVariables(cloned, vars);
    			mainContent.add(insertIndex++, cloned);
    		}
    	}
    }
    
//    public static <T> void repeatSectionByBookmark(
//            WordprocessingMLPackage wordMLPackage,
//            String bookmarkName,
//            List<T> dataList,
//            int contentLen,
//            Function<T, Map<String, String>> mapFunction,
//            BiConsumer<T, ContentAccessor> childHandler) throws Exception {
//
//        // 1️⃣ Find bookmark start & end dynamically
//        CTBookmark start = findBookmark(wordMLPackage, bookmarkName);
//        if (start == null) {
//            throw new RuntimeException("Bookmark not found: " + bookmarkName);
//        }
//
//        CTMarkupRange end = findBookmarkEnd(wordMLPackage, start.getId());
//        if (end == null) {
//            throw new RuntimeException("Bookmark end not found for: " + bookmarkName);
//        }
//
//        P startP = (P) getParentParagraph(start);
//        P endP = (P) getParentParagraph(end);
//        ContentAccessor contentParent = (ContentAccessor) XmlUtils.unwrap(((org.jvnet.jaxb2_commons.ppp.Child) startP).getParent());
//        List<Object> parentContent = contentParent.getContent();
//
//        int startIndex = parentContent.indexOf(startP);
////        int endIndex = parentContent.indexOf(endP);
////        int endIndex = findEndIndex(contentParent, end.getId());
//        int endIndex = startIndex + contentLen;
//
//        if (startIndex == -1 || endIndex == -1 || startIndex >= endIndex) {
//            throw new RuntimeException("Invalid bookmark position for: " + bookmarkName);
//        }
//
//        // 2️⃣ Extract the content between start and end
//        List<Object> templateContent = new ArrayList<>(parentContent.subList(startIndex + 1, endIndex));
//
//        // 3️⃣ Remove original content (between start & end)
//        for (int i = endIndex - 1; i > startIndex; i--) {
//            parentContent.remove(i);
//        }
//
//        int insertIndex = startIndex + 1;
//
//        // 4️⃣ Repeat for each item in list
//        for (T item : dataList) {
//            Map<String, String> vars = mapFunction.apply(item);
//
//            for (Object block : templateContent) {
//                Object cloned = XmlUtils.deepCopy(block);
//                replaceVariables(cloned, vars);
//                parentContent.add(insertIndex++, cloned);
//
//                // Handle child sections (nested bookmarks)
//                if (childHandler != null && cloned instanceof ContentAccessor) {
//                    childHandler.accept(item, (ContentAccessor) cloned);
//                }
//            }
//        }
//    }
//
//
//		
//    private static int findIndexOfParagraph(List<Object> content, P target) {
//        for (int i = 0; i < content.size(); i++) {
//            Object obj = XmlUtils.unwrap(content.get(i));
//            if (obj == target) { // same object reference
//                return i;
//            }
//        }
//        return -1;
//    }
    
    private static CTBookmark findBookmark(WordprocessingMLPackage pkg, String name) {
    	final CTBookmark[] found = new CTBookmark[1];
    	new TraversalUtil(pkg.getMainDocumentPart().getContent(), new TraversalUtil.CallbackImpl() {
    		@Override
    		public List<Object> apply(Object o) {
    			if (o instanceof CTBookmark) {
    				CTBookmark bm = (CTBookmark) o;
    				if (name.equals(bm.getName())) {
    					found[0] = bm;
    				}
    			}
    			return null;
    		}
    	});
    	return found[0];
    }
		
    private static CTMarkupRange findBookmarkEnd(WordprocessingMLPackage pkg, BigInteger bookmarkId) {
    	final CTMarkupRange[] found = new CTMarkupRange[1];
    	new TraversalUtil(pkg.getMainDocumentPart().getContent(), new TraversalUtil.CallbackImpl() {
    		@Override
    		public List<Object> apply(Object o) {
    			if (o instanceof CTMarkupRange) {
    				CTMarkupRange end = (CTMarkupRange) o;
    				if (bookmarkId.equals(end.getId())) {
    					found[0] = end;
    				}
    			}
    			return null;
    		}
    	});
    	return found[0];
    }
		
    private static Object getParentParagraph(Object node) {
        Object parent = node;

        while (parent != null && !(parent instanceof P)) {
            if (parent instanceof org.jvnet.jaxb2_commons.ppp.Child) {
                Object p = ((org.jvnet.jaxb2_commons.ppp.Child) parent).getParent();
                parent = XmlUtils.unwrap(p);
            } else {
                break;
            }
        }
        return parent;
    }
    
    // Replace placeholders in a paragraph or run
    public static void replacePlaceholders(Object obj, Map<String, String> vars) {

        final List<Text> texts = new ArrayList<>();

        // Use TraversalUtil to collect all Text elements
        new TraversalUtil(obj, new Callback() {
            public List<Object> apply(Object o) {
                if (o instanceof Text) {
                    texts.add((Text) o);
                }
                return null;
            }

            public boolean shouldTraverse(Object o) {
                return true;
            }

            public void walkJAXBElements(Object parent) {
            }

			@Override
			public List<Object> getChildren(Object o) {
				// TODO Auto-generated method stub
				return null;
			}
        });

        // Replace placeholders in each Text
        for (Text t : texts) {
            String value = t.getValue();
            for (String key : vars.keySet()) {
                if (value.contains("${" + key + "}")) {
                    value = value.replace("${" + key + "}", vars.get(key));
                }
            }
            t.setValue(value);
        }
    }
    
    private static void replaceVariables(Object node, Map<String, String> vars) {
        new TraversalUtil(node, new TraversalUtil.CallbackImpl() {
            @Override
            public List<Object> apply(Object o) {
                if (o instanceof Text) {
                    Text text = (Text) o;
                    String val = text.getValue();
                    for (Map.Entry<String, String> e : vars.entrySet()) {
                        if (val.contains(e.getKey())) {
                        	String replacingVal = e.getValue();
                            text.setValue(val.replace(e.getKey(), StringUtil.isBlank(replacingVal) ? "N/A" : replacingVal));
                        }
                    }
                }
                return null;
            }
        });
    }
    
    private static int findEndIndex(ContentAccessor parent, BigInteger bookmarkId) {
        List<Object> content = parent.getContent();
        for (int i = 0; i < content.size(); i++) {
            if (containsBookmarkEndRecursive(content.get(i), bookmarkId)) {
                return i;
            }
        }
        return -1;
    }

    private static boolean containsBookmarkEndRecursive(Object obj, BigInteger bookmarkId) {
        obj = XmlUtils.unwrap(obj);

        if (obj instanceof CTMarkupRange) {
            CTMarkupRange end = (CTMarkupRange) obj;
            return end.getId().equals(bookmarkId);
        }

        if (obj instanceof ContentAccessor) {
            for (Object child : ((ContentAccessor) obj).getContent()) {
                if (containsBookmarkEndRecursive(child, bookmarkId)) {
                    return true;
                }
            }
        }
        return false;
    }

    
    public static void rebuildJudgmentsCaseDtls(Order order) {
    	List<String> caseTypes = Arrays.asList(
                "JUDGMENT", "FORECLOSURE CASE", "LIEN", "FEDERAL TAX LIEN",
                "STATE TAX LIEN", "STATEMENT OF LIEN", "LIS PENDENS",
                "UNIFORM COMMERCIAL CODE(UCC)", "OTHERS"
        );
    	
		try {
			List<OrderJudgLiens> judgLiens = order.getOrderJudgLiens();
			if(judgLiens.size()>0) {
				for(OrderJudgLiens j: judgLiens) {
					List<JudgmentCase> cases = j.getJudgCases();
					cases.sort(Comparator.comparing(JudgmentCase::getRecordedDt)); //Sorting to display oldest case first
					Map<String, Integer> caseTypeMap = caseTypes.stream()
			                .collect(Collectors.toMap(caseType -> caseType, caseType -> 0));
					AtomicInteger caseSlNo = new AtomicInteger(1);
					for(JudgmentCase c: cases) {
						String caseType = c.getCaseType();
						c.setSlNo(caseSlNo.get());
						if(caseTypes.contains(caseType)) {
							caseTypeMap.put(caseType, caseTypeMap.get(c.getCaseType())+1);
						}
					}
					j.setJudTemp(getCaseCalVal(caseTypeMap, "JUDGMENT",  "FORECLOSURE CASE", j.getJud()));
					j.setLienTemp(getCaseCalVal(caseTypeMap, "LIEN", "STATEMENT OF LIEN", j.getLiens()));
					
					j.setFtlTemp(getCaseCalVal(caseTypeMap, "FEDERAL TAX LIEN", "X", j.getFtl()));
					j.setStlTemp(getCaseCalVal(caseTypeMap, "STATE TAX LIEN", "X", j.getStl()));
					j.setLisTemp(getCaseCalVal(caseTypeMap, "LIS PENDENS", "X", j.getLis()));
					j.setUccTemp(getCaseCalVal(caseTypeMap, "UNIFORM COMMERCIAL CODE(UCC)", "X", j.getUcc()));
					j.setOtherTemp(getCaseCalVal(caseTypeMap, "OTHERS", "X", j.getOther()));
				}
			}
			logger.info("Judgment case details counts are calculated with the predefined counts");
		} catch (Exception e) {
			logger.error("Exception while setting up the judg case details");
			e.printStackTrace();
		}
	}

	private static String getCaseCalVal(Map<String, Integer> caseTypeMap, String type1, String type2,  String caseCount) {
		if(isNumeric(caseCount)) {
			int count = caseTypeMap.getOrDefault(type1,0) + caseTypeMap.getOrDefault(type2,0) + Integer.parseInt(caseCount);
			return String.valueOf(count);
		} else {
			return caseCount;
		}
	}
	
	private static boolean isNumeric(String str) {
	    if (str == null || str.trim().isEmpty()) return false;
	    try {
	        Integer.parseInt(str.trim());
	        return true;
	    } catch (NumberFormatException e) {
	        return false;
	    }
	}


}
