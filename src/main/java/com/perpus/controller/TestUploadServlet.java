package com.perpus.controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.IOException;

@WebServlet("/testUpload")
@MultipartConfig
public class TestUploadServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Tampilkan form upload sederhana
        response.setContentType("text/html");
        response.getWriter().write("""
            <html>
            <body>
                <h2>Test Upload File</h2>
                <form action="testUpload" method="post" enctype="multipart/form-data">
                    <input type="file" name="file" required />
                    <button type="submit">Upload</button>
                </form>
            </body>
            </html>
        """);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        System.out.println("TestUploadServlet doPost called");
        Part filePart = request.getPart("file");
        String fileName = filePart.getSubmittedFileName();
        System.out.println("File received: " + fileName);
        response.setContentType("text/html");
        response.getWriter().write("<h3>Upload berhasil! File: " + fileName + "</h3>");
    }
}