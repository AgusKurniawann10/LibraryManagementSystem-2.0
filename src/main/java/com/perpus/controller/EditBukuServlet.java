package com.perpus.controller;

import com.perpus.dao.BookDAO;
import com.perpus.dao.BookCopyDAO;
import com.perpus.model.Book;
import com.perpus.model.BookCopy;
import com.perpus.model.User;
import com.perpus.util.FileUploadUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

@WebServlet("/books/edit")
public class EditBukuServlet extends HttpServlet {

    private BookDAO bookDAO = new BookDAO();
    private BookCopyDAO copyDAO = new BookCopyDAO();

    private void createDummySession(HttpServletRequest request) {
        HttpSession session = request.getSession(true);
        if (session.getAttribute("user") == null) {
            User dummyUser = new User();
            dummyUser.setId(1);
            dummyUser.setUsername("admin");
            dummyUser.setNamaLengkap("Administrator");
            session.setAttribute("user", dummyUser);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        createDummySession(request);

        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/books/data?error=ID buku tidak ditemukan");
            return;
        }

        try {
            int id = Integer.parseInt(idParam);
            Book book = bookDAO.getBookById(id);
            if (book != null) {
                List<BookCopy> copies = copyDAO.getCopiesByBookId(id);
                book.setCopies(copies);
                request.setAttribute("book", book);
                request.getRequestDispatcher("/books/editBuku.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/books/data?error=Buku tidak ditemukan");
            }
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/books/data?error=" + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        createDummySession(request);

        try {
            Map<String, Object> params = FileUploadUtil.parseMultipartRequest(request, "uploads/covers");

            // Update data buku utama
            Book book = new Book();
            book.setId(Integer.parseInt((String) params.get("id")));
            book.setTitle((String) params.get("title"));
            book.setAuthor((String) params.get("author"));
            book.setCoAuthor((String) params.get("coAuthor"));
            book.setEdition((String) params.get("edition"));
            book.setIsbn((String) params.get("isbn"));
            // Cover
            String coverPath = (String) params.get("cover");
            if (coverPath != null && !coverPath.isEmpty()) {
                book.setCover(coverPath);
            } else {
                book.setCover((String) params.get("existingCover"));
            }
            book.setKetersediaan(Integer.parseInt((String) params.get("ketersediaan")));
            book.setTahun(Integer.parseInt((String) params.get("tahun")));
            book.setTipe((String) params.get("tipe"));
            book.setBahasa((String) params.get("bahasa"));
            book.setSeri((String) params.get("seri"));
            book.setNoPanggil((String) params.get("noPanggil"));
            book.setType((String) params.get("type"));
            book.setDeskripsi((String) params.get("deskripsi"));
            book.setPenerbit((String) params.get("penerbit"));
            book.setKlasifikasi((String) params.get("klasifikasi"));
            book.setTipeIsi((String) params.get("tipeIsi"));
            book.setTipeMedia((String) params.get("tipeMedia"));
            book.setTipePembawa((String) params.get("tipePembawa"));
            book.setSubjek((String) params.get("subjek"));
            book.setInfoDetailSpesifik((String) params.get("infoDetailSpesifik"));
            book.setPernyataan((String) params.get("pernyataan"));
            book.setTanggungJawab((String) params.get("tanggungJawab"));
            book.setVersiLain((String) params.get("versiLain"));
            String lampiranPath = (String) params.get("lampiranBerkas");
            if (lampiranPath != null && !lampiranPath.isEmpty()) {
                book.setLampiranBerkas(lampiranPath);
            } else {
                book.setLampiranBerkas((String) params.get("existingLampiran"));
            }

            boolean updated = bookDAO.updateBook(book);
            if (updated) {
                // Update data copies
                String[] copyIds = request.getParameterValues("copyId");
                if (copyIds != null) {
                    for (String copyId : copyIds) {
                        String location = request.getParameter("location_" + copyId);
                        String callNumber = request.getParameter("callNumber_" + copyId);
                        String barcode = request.getParameter("barcode_" + copyId);
                        String status = request.getParameter("status_" + copyId);

                        BookCopy copy = new BookCopy();
                        copy.setId(copyId);
                        copy.setBookId(book.getId());
                        copy.setLocation(location);
                        copy.setCallNumber(callNumber);
                        copy.setBarcode(barcode);
                        copy.setStatus(status);

                        copyDAO.updateCopy(copy);
                    }
                }
                response.sendRedirect(request.getContextPath() + "/books/data?success=Buku berhasil diupdate");
            } else {
                request.setAttribute("error", "Gagal mengupdate buku");
                request.setAttribute("book", book);
                request.getRequestDispatcher("/books/editBuku.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Terjadi kesalahan: " + e.getMessage());
            try {
                String idParam = request.getParameter("id");
                if (idParam != null) {
                    Book book = bookDAO.getBookById(Integer.parseInt(idParam));
                    request.setAttribute("book", book);
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            request.getRequestDispatcher("/books/editBuku.jsp").forward(request, response);
        }
    }
}