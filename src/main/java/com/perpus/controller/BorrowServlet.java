package com.perpus.controller;

import com.perpus.dao.BookCopyDAO;
import com.perpus.dao.BookDAO;
import com.perpus.dao.BorrowingDAO;
import com.perpus.dao.StudentDAO;
import com.perpus.model.Book;
import com.perpus.model.BookCopy;
import com.perpus.model.Borrowing;
import com.perpus.model.Student;
import com.perpus.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Date;
import java.util.List;

@WebServlet("/borrowings/peminjaman")
public class BorrowServlet extends HttpServlet {
    
    private BookCopyDAO copyDAO = new BookCopyDAO();
    private BookDAO bookDAO = new BookDAO();
    private StudentDAO studentDAO = new StudentDAO();
    private BorrowingDAO borrowingDAO = new BorrowingDAO();
    
    private void createDummySession(HttpServletRequest request) {
        HttpSession session = request.getSession(true);
        if (session.getAttribute("user") == null) {
            User dummyUser = new User();
            dummyUser.setId(1);
            dummyUser.setUsername("admin");
            dummyUser.setNamaLengkap("Administrator");
            dummyUser.setRole("admin");
            session.setAttribute("user", dummyUser);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        createDummySession(request);
        
        try {
            List<Book> books = bookDAO.getAllBooks();
            request.setAttribute("books", books);
            request.getRequestDispatcher("/borrowings/peminjaman.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(500);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        createDummySession(request);
        
        String[] selectedCopies = request.getParameterValues("selectedCopies");
        String nis = request.getParameter("nis");
        
        if (selectedCopies == null || selectedCopies.length == 0 || nis == null || nis.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/borrowings/peminjaman?error=Pilih minimal satu buku dan masukkan NIS siswa");
            return;
        }
        
        try {
            Student student = studentDAO.getStudentByNis(nis);
            if (student == null) {
                response.sendRedirect(request.getContextPath() + "/borrowings/peminjaman?error=Siswa dengan NIS " + nis + " tidak ditemukan");
                return;
            }
            
            for (String copyId : selectedCopies) {
                if (!borrowingDAO.isBookCopyAvailable(copyId)) {
                    response.sendRedirect(request.getContextPath() + "/borrowings/peminjaman?error=Copy buku " + copyId + " sudah dipinjam");
                    return;
                }
                
                Borrowing borrowing = new Borrowing();
                borrowing.setCopyId(copyId);
                borrowing.setStudentNis(nis);
                borrowing.setBorrowDate(new Date());
                borrowing.setDueDate(new Date(System.currentTimeMillis() + (7 * 24 * 60 * 60 * 1000L)));
                borrowing.setStatus("Dipinjam");
                
                borrowingDAO.borrowBook(borrowing);
                copyDAO.updateCopyStatus(copyId, "Dipinjam");
            }
            
            response.sendRedirect(request.getContextPath() + "/history/riwayat?success=Peminjaman berhasil");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/borrowings/peminjaman?error=Terjadi kesalahan: " + e.getMessage());
        }
    }
}

// Servlet untuk mendapatkan copies by bookId (API) - PISAHKAN KE FILE TERPISAH
@WebServlet("/api/getCopiesByBook")
class GetCopiesByBookServlet extends HttpServlet {
    private BookCopyDAO copyDAO = new BookCopyDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String bookIdParam = request.getParameter("bookId");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        if (bookIdParam != null) {
            try {
                int bookId = Integer.parseInt(bookIdParam);
                List<BookCopy> copies = copyDAO.getCopiesByBookId(bookId);
                
                // Buat JSON manual tanpa Gson
                StringBuilder json = new StringBuilder("[");
                for (int i = 0; i < copies.size(); i++) {
                    BookCopy copy = copies.get(i);
                    if (i > 0) json.append(",");
                    json.append("{")
                        .append("\"id\":\"").append(escapeJson(copy.getId())).append("\",")
                        .append("\"bookId\":").append(copy.getBookId()).append(",")
                        .append("\"location\":\"").append(escapeJson(copy.getLocation())).append("\",")
                        .append("\"callNumber\":\"").append(escapeJson(copy.getCallNumber())).append("\",")
                        .append("\"barcode\":\"").append(escapeJson(copy.getBarcode())).append("\",")
                        .append("\"status\":\"").append(escapeJson(copy.getStatus())).append("\",")
                        .append("\"bookTitle\":\"").append(escapeJson(copy.getBookTitle())).append("\"")
                        .append("}");
                }
                json.append("]");
                response.getWriter().write(json.toString());
            } catch (Exception e) {
                response.setStatus(500);
                response.getWriter().write("{\"error\":\"" + escapeJson(e.getMessage()) + "\"}");
            }
        } else {
            response.setStatus(400);
            response.getWriter().write("{\"error\":\"bookId parameter required\"}");
        }
    }
    
    private String escapeJson(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", "\\n")
                .replace("\r", "\\r");
    }
}