package com.perpus.controller;

import com.perpus.model.User;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

public class BaseServlet extends HttpServlet {
    
    // Method untuk mendapatkan user dari session, jika tidak ada buat dummy
    protected User getCurrentUser(HttpServletRequest request) {
        HttpSession session = request.getSession(true);
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            user = new User();
            user.setId(1);
            user.setUsername("admin");
            user.setNamaLengkap("Administrator");
            user.setRole("admin");
            session.setAttribute("user", user);
        }
        
        return user;
    }
    
    // Cek login - selalu return true sekarang
    protected boolean isLoggedIn(HttpServletRequest request) {
        return true; // Selalu true untuk debugging
    }
}