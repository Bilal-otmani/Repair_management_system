package ma.aabs.repair_management_system.repair.service.impl;

import com.lowagie.text.*;
import com.lowagie.text.Font;
import com.lowagie.text.Rectangle;
import com.lowagie.text.pdf.PdfPCell;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;
import ma.aabs.repair_management_system.repair.dao.entities.Facture;
import org.springframework.stereotype.Component;

import java.awt.*;
import java.io.ByteArrayOutputStream;

@Component
public class InvoicePdfTemplate {

    public byte[] generate(Facture facture) throws DocumentException {
        try (ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            Document document = new Document(PageSize.A4);
            PdfWriter.getInstance(document, out);
            document.open();

            // Fonts
            Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 24, Color.BLACK);
            Font subTitleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 12, Color.GRAY);
            Font labelFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 10, Color.DARK_GRAY);
            Font textFont = FontFactory.getFont(FontFactory.HELVETICA, 10, Color.BLACK);

            // Header
            Paragraph title = new Paragraph("INVOICE", titleFont);
            title.setAlignment(Element.ALIGN_RIGHT);
            document.add(title);
            
            document.add(new Paragraph("ID: #" + facture.getId().substring(0, 8).toUpperCase(), subTitleFont));
            document.add(new Paragraph("Date: " + facture.getDate().toLocalDate(), textFont));
            document.add(Chunk.NEWLINE);

            // Details Table
            PdfPTable detailsTable = new PdfPTable(2);
            detailsTable.setWidthPercentage(100);
            
            PdfPCell clientCell = new PdfPCell(new Phrase("CLIENT DETAILS", labelFont));
            clientCell.setBorder(Rectangle.NO_BORDER);
            detailsTable.addCell(clientCell);

            PdfPCell refCell = new PdfPCell(new Phrase("REPAIR REFERENCE", labelFont));
            refCell.setBorder(Rectangle.NO_BORDER);
            detailsTable.addCell(refCell);

            detailsTable.addCell(createNoBorderCell(facture.getRepair().getClient().getName() + "\n" + facture.getRepair().getClient().getPhoneNumber(), textFont));
            String techName = facture.getRepair().getRepairer() == null
                    ? "N/A"
                    : facture.getRepair().getRepairer().getFirstName() + " " + facture.getRepair().getRepairer().getLastName();
            detailsTable.addCell(createNoBorderCell("Tracking: #" + facture.getRepair().getTrackingCode().substring(0, 8).toUpperCase() + "\nTech: " + techName, textFont));
            
            document.add(detailsTable);
            document.add(Chunk.NEWLINE);

            // Items Table
            PdfPTable itemsTable = new PdfPTable(3);
            itemsTable.setWidthPercentage(100);
            itemsTable.setWidths(new float[]{3, 4, 1.5f});
            
            addHeaderCell(itemsTable, "DEVICE");
            addHeaderCell(itemsTable, "ISSUE");
            addHeaderCell(itemsTable, "PRICE");

            facture.getRepair().getRepairDevices().forEach(item -> {
                itemsTable.addCell(new Phrase(item.getDeviceName(), textFont));
                itemsTable.addCell(new Phrase(item.getIssue(), textFont));
                PdfPCell pCell = new PdfPCell(new Phrase(String.format("%.2f DH", item.getPrice()), textFont));
                pCell.setHorizontalAlignment(Element.ALIGN_RIGHT);
                itemsTable.addCell(pCell);
            });

            document.add(itemsTable);
            document.add(Chunk.NEWLINE);

            // Total
            Paragraph total = new Paragraph("TOTAL: " + String.format("%.2f DH", facture.getTotalAmount()), titleFont);
            total.setAlignment(Element.ALIGN_RIGHT);
            document.add(total);

            document.close();
            return out.toByteArray();
        } catch (Exception e) {
            throw new RuntimeException("Error generating PDF template", e);
        }
    }

    private PdfPCell createNoBorderCell(String text, Font font) {
        PdfPCell cell = new PdfPCell(new Phrase(text, font));
        cell.setBorder(Rectangle.NO_BORDER);
        cell.setPaddingBottom(10);
        return cell;
    }

    private void addHeaderCell(PdfPTable table, String text) {
        PdfPCell cell = new PdfPCell(new Phrase(text, FontFactory.getFont(FontFactory.HELVETICA_BOLD, 10, Color.WHITE)));
        cell.setBackgroundColor(new Color(255, 0, 0)); // Brand Red
        cell.setPadding(8);
        table.addCell(cell);
    }
}
