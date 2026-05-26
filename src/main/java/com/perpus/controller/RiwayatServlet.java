package com.perpus.controller;

import com.perpus.dao.BorrowingDAO;
import com.perpus.model.Borrowing;
import com.perpus.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/history/riwayat")
public class RiwayatServlet extends HttpServlet {
    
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
            List<Borrowing> histories = borrowingDAO.getBorrowingHistory();
            request.setAttribute("histories", histories);
            request.getRequestDispatcher("/history/riwayat.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(500);
        }
    }
}