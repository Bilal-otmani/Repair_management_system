package ma.aabs.repair_management_system.repair.service.impl;

import com.lowagie.text.*;
import com.lowagie.text.Font;
import com.lowagie.text.Image;
import com.lowagie.text.Rectangle;
import com.lowagie.text.pdf.PdfPCell;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;
import ma.aabs.repair_management_system.repair.dao.entities.Facture;
import ma.aabs.repair_management_system.repair.dao.entities.Payment;
import org.springframework.stereotype.Component;

import java.awt.*;
import java.io.ByteArrayOutputStream;
import java.time.format.DateTimeFormatter;

@Component
public class InvoicePdfTemplate {

    private static final Color BRAND_RED = new Color(220, 38, 38); // Red-600
    private static final Color SLATE_900 = new Color(15, 23, 42);
    private static final Color SLATE_500 = new Color(100, 116, 139);
    private static final Color SLATE_100 = new Color(241, 245, 249);
    private static final Color EMERALD_700 = new Color(4, 120, 87);

    public byte[] generate(Facture facture) throws DocumentException {
        try (ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            Document document = new Document(PageSize.A4, 40, 40, 40, 40);
            PdfWriter.getInstance(document, out);
            document.open();

            // Fonts
            Font h1Font = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 28, SLATE_900);
            Font h2Font = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 14, SLATE_900);
            Font labelFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 9, SLATE_500);
            Font textFont = FontFactory.getFont(FontFactory.HELVETICA, 10, SLATE_900);
            Font boldText = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 10, SLATE_900);
            Font smallFont = FontFactory.getFont(FontFactory.HELVETICA, 8, SLATE_500);
            Font whiteFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 10, Color.WHITE);

            // Header Section (Logo & Title)
            PdfPTable headerTable = new PdfPTable(2);
            headerTable.setWidthPercentage(100);
            
            // Logo
            try {
                Image logo = Image.getInstance("src/main/resources/static/images/logo.png");
                logo.scaleToFit(100, 50);
                PdfPCell logoCell = new PdfPCell(logo);
                logoCell.setBorder(Rectangle.NO_BORDER);
                headerTable.addCell(logoCell);
            } catch (Exception e) {
                PdfPCell logoPlaceholder = new PdfPCell(new Phrase("REPMAN", h2Font));
                logoPlaceholder.setBorder(Rectangle.NO_BORDER);
                headerTable.addCell(logoPlaceholder);
            }

            // Title
            PdfPCell titleCell = new PdfPCell(new Phrase("INVOICE", h1Font));
            titleCell.setBorder(Rectangle.NO_BORDER);
            titleCell.setHorizontalAlignment(Element.ALIGN_RIGHT);
            headerTable.addCell(titleCell);
            document.add(headerTable);

            document.add(new Paragraph("\n"));

            // Info Table (Dates & IDs)
            PdfPTable infoTable = new PdfPTable(2);
            infoTable.setWidthPercentage(100);
            
            // Left: Store/Repair Info
            PdfPCell leftInfo = new PdfPCell();
            leftInfo.setBorder(Rectangle.NO_BORDER);
            leftInfo.addElement(new Phrase("INVOICE ID", labelFont));
            leftInfo.addElement(new Phrase("#" + facture.getId().substring(0, 8).toUpperCase(), boldText));
            leftInfo.addElement(new Phrase("\nDATE", labelFont));
            leftInfo.addElement(new Phrase(facture.getDate().format(DateTimeFormatter.ofPattern("dd MMM yyyy")), textFont));
            infoTable.addCell(leftInfo);

            // Right: Client Info
            PdfPCell rightInfo = new PdfPCell();
            rightInfo.setBorder(Rectangle.NO_BORDER);
            rightInfo.setHorizontalAlignment(Element.ALIGN_RIGHT);
            Paragraph clientPara = new Paragraph();
            clientPara.setAlignment(Element.ALIGN_RIGHT);
            clientPara.add(new Phrase("BILL TO\n", labelFont));
            clientPara.add(new Phrase(facture.getRepair().getClient().getName().toUpperCase() + "\n", boldText));
            clientPara.add(new Phrase(facture.getRepair().getClient().getPhoneNumber() + "\n", textFont));
            if (facture.getRepair().getClient().getAddress() != null) {
                clientPara.add(new Phrase(facture.getRepair().getClient().getAddress(), smallFont));
            }
            rightInfo.addElement(clientPara);
            infoTable.addCell(rightInfo);
            document.add(infoTable);

            document.add(new Paragraph("\n\n"));

            // Items Table
            PdfPTable itemsTable = new PdfPTable(3);
            itemsTable.setWidthPercentage(100);
            itemsTable.setWidths(new float[]{4, 4, 2});
            
            addHeaderCell(itemsTable, "DEVICE / SERVICE", Element.ALIGN_LEFT);
            addHeaderCell(itemsTable, "ISSUE REPORTED", Element.ALIGN_LEFT);
            addHeaderCell(itemsTable, "PRICE (DH)", Element.ALIGN_RIGHT);

            facture.getRepair().getRepairDevices().forEach(item -> {
                addItemCell(itemsTable, item.getDeviceName(), textFont, Element.ALIGN_LEFT);
                addItemCell(itemsTable, item.getIssue(), textFont, Element.ALIGN_LEFT);
                addItemCell(itemsTable, String.format("%.2f", item.getPrice()), boldText, Element.ALIGN_RIGHT);
            });
            document.add(itemsTable);

            document.add(new Paragraph("\n"));

            // Payments History
            if (facture.getRepair().getPayments() != null && !facture.getRepair().getPayments().isEmpty()) {
                document.add(new Phrase("PAYMENT HISTORY", labelFont));
                PdfPTable payTable = new PdfPTable(3);
                payTable.setWidthPercentage(100);
                payTable.setSpacingBefore(5);
                payTable.setWidths(new float[]{3, 5, 2});

                for (Payment p : facture.getRepair().getPayments()) {
                    String type = p.isDiscount() ? "Discount" : "Payment";
                    Color rowColor = p.isDiscount() ? BRAND_RED : EMERALD_700;
                    Font payFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 9, rowColor);
                    
                    PdfPCell c1 = new PdfPCell(new Phrase(p.getCreatedAt().format(DateTimeFormatter.ofPattern("dd/MM/yy")), smallFont));
                    PdfPCell c2 = new PdfPCell(new Phrase(p.getNote() != null ? p.getNote() : type, smallFont));
                    PdfPCell c3 = new PdfPCell(new Phrase(String.format("%.2f", p.getAmount()), payFont));
                    
                    c1.setBorder(Rectangle.BOTTOM); c1.setBorderColor(SLATE_100); c1.setPadding(5);
                    c2.setBorder(Rectangle.BOTTOM); c2.setBorderColor(SLATE_100); c2.setPadding(5);
                    c3.setBorder(Rectangle.BOTTOM); c3.setBorderColor(SLATE_100); c3.setPadding(5);
                    c3.setHorizontalAlignment(Element.ALIGN_RIGHT);
                    
                    payTable.addCell(c1); payTable.addCell(c2); payTable.addCell(c3);
                }
                document.add(payTable);
            }

            document.add(new Paragraph("\n"));

            // Summary Table
            PdfPTable summaryTable = new PdfPTable(2);
            summaryTable.setWidthPercentage(40);
            summaryTable.setHorizontalAlignment(Element.ALIGN_RIGHT);
            
            double totalFixed = facture.getRepair().getRepairDevices().stream().mapToDouble(d -> d.getPrice()).sum();
            double totalPaid = facture.getRepair().getPayments().stream().filter(p -> !p.isDiscount()).mapToDouble(p -> p.getAmount()).sum();
            double totalDiscount = facture.getRepair().getPayments().stream().filter(p -> p.isDiscount()).mapToDouble(p -> -p.getAmount()).sum();
            
            addSummaryRow(summaryTable, "Subtotal", String.format("%.2f DH", totalFixed), textFont);
            if (totalDiscount > 0) {
                addSummaryRow(summaryTable, "Discount", String.format("-%.2f DH", totalDiscount), FontFactory.getFont(FontFactory.HELVETICA, 10, BRAND_RED));
            }
            
            PdfPCell totalLabel = new PdfPCell(new Phrase("TOTAL PAID", whiteFont));
            totalLabel.setBackgroundColor(SLATE_900);
            totalLabel.setPadding(8);
            totalLabel.setBorder(Rectangle.NO_BORDER);
            summaryTable.addCell(totalLabel);

            PdfPCell totalValue = new PdfPCell(new Phrase(String.format("%.2f DH", totalPaid), whiteFont));
            totalValue.setBackgroundColor(SLATE_900);
            totalValue.setPadding(8);
            totalValue.setBorder(Rectangle.NO_BORDER);
            totalValue.setHorizontalAlignment(Element.ALIGN_RIGHT);
            summaryTable.addCell(totalValue);

            document.add(summaryTable);

            // Footer
            Paragraph footer = new Paragraph("\n\nThank you for choosing REPMAN for your repair needs!", smallFont);
            footer.setAlignment(Element.ALIGN_CENTER);
            document.add(footer);

            document.close();
            return out.toByteArray();
        } catch (Exception e) {
            throw new RuntimeException("Error generating PDF template", e);
        }
    }

    private void addHeaderCell(PdfPTable table, String text, int align) {
        PdfPCell cell = new PdfPCell(new Phrase(text, FontFactory.getFont(FontFactory.HELVETICA_BOLD, 9, Color.WHITE)));
        cell.setBackgroundColor(SLATE_900);
        cell.setPadding(8);
        cell.setBorder(Rectangle.NO_BORDER);
        cell.setHorizontalAlignment(align);
        table.addCell(cell);
    }

    private void addItemCell(PdfPTable table, String text, Font font, int align) {
        PdfPCell cell = new PdfPCell(new Phrase(text, font));
        cell.setPadding(8);
        cell.setBorder(Rectangle.BOTTOM);
        cell.setBorderColor(SLATE_100);
        cell.setHorizontalAlignment(align);
        table.addCell(cell);
    }

    private void addSummaryRow(PdfPTable table, String label, String value, Font valueFont) {
        PdfPCell cellLabel = new PdfPCell(new Phrase(label, FontFactory.getFont(FontFactory.HELVETICA, 10, SLATE_500)));
        cellLabel.setBorder(Rectangle.NO_BORDER);
        cellLabel.setPadding(5);
        table.addCell(cellLabel);

        PdfPCell cellValue = new PdfPCell(new Phrase(value, valueFont));
        cellValue.setBorder(Rectangle.NO_BORDER);
        cellValue.setPadding(5);
        cellValue.setHorizontalAlignment(Element.ALIGN_RIGHT);
        table.addCell(cellValue);
    }
}
