package org.example.bmi_12.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;

@WebServlet("/uploads/*")
public class FileServlet extends HttpServlet {

    private static final String UPLOAD_BASE_DIR = "C:/elearning-uploads/";
    private static final String DEFAULT_IMAGES_DIR = "/default-images/";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();
        if (pathInfo == null || pathInfo.equals("/")) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        // Path traversal xavfsizligi
        String safePath = pathInfo.replaceAll("\\.\\.", "");
        File file = new File(UPLOAD_BASE_DIR, safePath);

        // Agar fayl mavjud bo'lmasa, default rasmni ko'rsatish
        if (!file.exists() || !file.isFile()) {
            // Thumbnail uchun default rasm
            if (safePath.contains("thumbnails")) {
                serveDefaultImage("default-course.jpg", resp);
                return;
            }
            // Video uchun default placeholder
            if (safePath.contains("videos")) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        // Content type aniqlash
        String filename = file.getName().toLowerCase();
        String contentType = getServletContext().getMimeType(filename);
        if (contentType == null) {
            contentType = "application/octet-stream";
        }

        resp.setContentType(contentType);
        resp.setContentLength((int) file.length());
        resp.setHeader("Content-Disposition", "inline; filename=\"" + file.getName() + "\"");

        try (FileInputStream fis = new FileInputStream(file);
             OutputStream os = resp.getOutputStream()) {
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }
        }
    }

    private void serveDefaultImage(String imageName, HttpServletResponse resp) throws IOException {
        String imagePath = getServletContext().getRealPath(DEFAULT_IMAGES_DIR + imageName);
        File imageFile = new File(imagePath);

        if (!imageFile.exists()) {
            // Agar default rasm bo'lmasa, simple placeholder yaratish
            resp.setContentType("image/svg+xml");
            String svg = "<svg width=\"400\" height=\"300\" xmlns=\"http://www.w3.org/2000/svg\">" +
                    "<rect width=\"400\" height=\"300\" fill=\"#4e73df\"/>" +
                    "<text x=\"200\" y=\"150\" text-anchor=\"middle\" fill=\"white\" font-size=\"20\" font-family=\"Arial\">KURS RASMI</text>" +
                    "</svg>";
            resp.getOutputStream().write(svg.getBytes());
            return;
        }

        resp.setContentType("image/jpeg");
        resp.setContentLength((int) imageFile.length());

        try (FileInputStream fis = new FileInputStream(imageFile);
             OutputStream os = resp.getOutputStream()) {
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }
        }
    }
}