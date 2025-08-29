package com.CareerPathway.CareerPathway.util;

import com.itextpdf.io.image.ImageDataFactory;
import com.itextpdf.kernel.colors.ColorConstants;
import com.itextpdf.kernel.colors.DeviceRgb;
import com.itextpdf.kernel.geom.PageSize;
import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.kernel.pdf.canvas.draw.SolidLine;
import com.itextpdf.layout.Document;
import com.itextpdf.layout.borders.Border;
import com.itextpdf.layout.element.*;
import com.itextpdf.layout.properties.HorizontalAlignment;
import com.itextpdf.layout.properties.TextAlignment;

import java.io.File;
import java.io.FileNotFoundException;
import java.net.MalformedURLException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

public class PdfCertificateGenerator {

    private static final DeviceRgb PRIMARY_COLOR = new DeviceRgb(41, 128, 185);
    private static final DeviceRgb SECONDARY_COLOR = new DeviceRgb(52, 73, 94);

    public static String generateCertificate(String employeeFirstName, String employeeLastName, String careerPathName, String outputPath) throws FileNotFoundException, MalformedURLException {
        File directory = new File(outputPath).getParentFile();
        if (!directory.exists() && !directory.mkdirs()) {
            throw new RuntimeException("Failed to create directory: " + directory.getAbsolutePath());
        }

        PdfWriter writer = new PdfWriter(outputPath);
        PdfDocument pdfDoc = new PdfDocument(writer);
        Document document = new Document(pdfDoc, PageSize.A4.rotate());
        document.setMargins(30, 30, 30, 30);

        // Filigranes multiples
        // Premier filigrane
        Paragraph watermark1 = new Paragraph("NextStep")
                .setFontSize(100)
                .setFontColor(new DeviceRgb(240, 240, 240))
                .setTextAlignment(TextAlignment.CENTER)
                .setRotationAngle(Math.PI / 4)
                .setFixedPosition(0, 0, PageSize.A4.rotate().getWidth());
        document.add(watermark1);

        // Deuxième filigrane
        Paragraph watermark2 = new Paragraph("NextStep")
                .setFontSize(80)
                .setFontColor(new DeviceRgb(240, 240, 240))
                .setTextAlignment(TextAlignment.CENTER)
                .setRotationAngle(-Math.PI / 4)
                .setFixedPosition(200, 200, PageSize.A4.rotate().getWidth());
        document.add(watermark2);

        // Troisième filigrane
        Paragraph watermark3 = new Paragraph("NextStep")
                .setFontSize(90)
                .setFontColor(new DeviceRgb(240, 240, 240))
                .setTextAlignment(TextAlignment.CENTER)
                .setRotationAngle(Math.PI / 6)
                .setFixedPosition(400, 100, PageSize.A4.rotate().getWidth());
        document.add(watermark3);

        // Quatrième filigrane
        Paragraph watermark4 = new Paragraph("NextStep")
                .setFontSize(70)
                .setFontColor(new DeviceRgb(240, 240, 240))
                .setTextAlignment(TextAlignment.CENTER)
                .setRotationAngle(-Math.PI / 6)
                .setFixedPosition(100, 300, PageSize.A4.rotate().getWidth());
        document.add(watermark4);

        // -------- HEADER --------
        Table headerTable = new Table(2).useAllAvailableWidth();
        headerTable.setMarginBottom(20);

        Image logo = new Image(ImageDataFactory.create("src/main/resources/static/logo.png"));
        logo.setWidth(60);

        Cell logoCell = new Cell().add(logo)
                .setBorder(Border.NO_BORDER)
                .setHorizontalAlignment(HorizontalAlignment.LEFT);

        Cell titleCell = new Cell().add(new Paragraph("NextStep by InnuCloud")
                        .setFontSize(16)
                        .setBold()
                        .setFontColor(PRIMARY_COLOR)
                        .setTextAlignment(TextAlignment.RIGHT))
                .setVerticalAlignment(com.itextpdf.layout.properties.VerticalAlignment.MIDDLE)
                .setBorder(Border.NO_BORDER);

        headerTable.addCell(logoCell);
        headerTable.addCell(titleCell);
        document.add(headerTable);

        // -------- TITRE --------
        Paragraph title = new Paragraph("Certificate of Achievement")
                .setFontSize(32)
                .setBold()
                .setFontColor(PRIMARY_COLOR)
                .setTextAlignment(TextAlignment.CENTER)
                .setMarginBottom(20);
        document.add(title);

        // -------- SÉPARATEUR --------
        Table line = new Table(1).setWidth(400).setHorizontalAlignment(HorizontalAlignment.CENTER);
        line.addCell(new Cell().setHeight(2).setBackgroundColor(PRIMARY_COLOR).setBorder(Border.NO_BORDER));
        document.add(line);

        // -------- NOM DU COLLABORATEUR --------
        Paragraph name = new Paragraph(employeeLastName + " " + employeeFirstName)
                .setFontSize(26)
                .setBold()
                .setFontColor(SECONDARY_COLOR)
                .setTextAlignment(TextAlignment.CENTER)
                .setMarginTop(25)
                .setMarginBottom(15);
        document.add(name);

        // -------- MESSAGE --------
        Paragraph message = new Paragraph("has successfully completed the")
                .setFontSize(16)
                .setFontColor(SECONDARY_COLOR)
                .setTextAlignment(TextAlignment.CENTER)
                .setMarginBottom(8);
        document.add(message);

        Paragraph careerPath = new Paragraph(careerPathName)
                .setFontSize(20)
                .setBold()
                .setFontColor(PRIMARY_COLOR)
                .setTextAlignment(TextAlignment.CENTER)
                .setMarginBottom(15);
        document.add(careerPath);

        // -------- DATE --------
        String currentDate = LocalDate.now().format(DateTimeFormatter.ofPattern("MMMM dd, yyyy"));
        Paragraph date = new Paragraph("Issued on: " + currentDate)
                .setFontSize(14)
                .setFontColor(SECONDARY_COLOR)
                .setTextAlignment(TextAlignment.CENTER)
                .setMarginBottom(25);
        document.add(date);

        // -------- SIGNATURE --------
        Table signatureTable = new Table(1).setWidth(250).setHorizontalAlignment(HorizontalAlignment.RIGHT);
        signatureTable.addCell(new Cell().setBorder(Border.NO_BORDER)
                .add(new Paragraph("________________________")
                        .setFontSize(14)
                        .setMarginTop(30)
                        .setFontColor(SECONDARY_COLOR)
                        .setTextAlignment(TextAlignment.CENTER)));
        signatureTable.addCell(new Cell().setBorder(Border.NO_BORDER)
                .add(new Paragraph("Authorized Signature")
                        .setFontSize(12)
                        .setFontColor(SECONDARY_COLOR)
                        .setTextAlignment(TextAlignment.CENTER)));
        document.add(signatureTable);

        // -------- FOOTER --------
        LineSeparator separator = new LineSeparator(new SolidLine(1f));
        separator.setMarginTop(60);
        document.add(separator);

        Paragraph footer = new Paragraph("NextStep by InnuCloud - Empowering Careers - www.nextstep.innucloud.com")
                .setFontSize(10)
                .setFontColor(SECONDARY_COLOR)
                .setTextAlignment(TextAlignment.CENTER)
                .setMarginTop(8);
        document.add(footer);

        document.close();
        return outputPath;
    }
}
