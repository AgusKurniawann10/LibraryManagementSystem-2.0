package com.perpus.dao;

import com.perpus.koneksi.Koneksi;
import com.perpus.model.BookCopy;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookCopyDAO {
    
    public boolean addCopy(BookCopy copy) throws SQLException {
        String sql = "INSERT INTO book_copies (id, book_id, location, callNumber, barcode, status) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, copy.getId());
            stmt.setInt(2, copy.getBookId());
            stmt.setString(3, copy.getLocation());
            stmt.setString(4, copy.getCallNumber());
            stmt.setString(5, copy.getBarcode());
            stmt.setString(6, copy.getStatus());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    public List<BookCopy> getCopiesByBookId(int bookId) throws SQLException {
        List<BookCopy> copies = new ArrayList<>();
        String sql = "SELECT bc.*, b.title as book_title FROM book_copies bc " +
                     "JOIN books b ON bc.book_id = b.id WHERE bc.book_id = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, bookId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                BookCopy copy = new BookCopy();
                copy.setId(rs.getString("id"));
                copy.setBookId(rs.getInt("book_id"));
                copy.setLocation(rs.getString("location"));
                copy.setCallNumber(rs.getString("callNumber"));
                copy.setBarcode(rs.getString("barcode"));
                copy.setStatus(rs.getString("status"));
                copy.setBookTitle(rs.getString("book_title"));
                copies.add(copy);
            }
        }
        return copies;
    }
    
    public List<BookCopy> getAllCopies() throws SQLException {
        List<BookCopy> copies = new ArrayList<>();
        String sql = "SELECT bc.*, b.title as book_title FROM book_copies bc " +
                     "JOIN books b ON bc.book_id = b.id ORDER BY bc.id";
        
        try (Connection conn = Koneksi.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                BookCopy copy = new BookCopy();
                copy.setId(rs.getString("id"));
                copy.setBookId(rs.getInt("book_id"));
                copy.setLocation(rs.getString("location"));
                copy.setCallNumber(rs.getString("callNumber"));
                copy.setBarcode(rs.getString("barcode"));
                copy.setStatus(rs.getString("status"));
                copy.setBookTitle(rs.getString("book_title"));
                copies.add(copy);
            }
        }
        return copies;
    }
    
    public BookCopy getCopyById(String id) throws SQLException {
        String sql = "SELECT bc.*, b.title as book_title FROM book_copies bc " +
                     "JOIN books b ON bc.book_id = b.id WHERE bc.id = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, id);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                BookCopy copy = new BookCopy();
                copy.setId(rs.getString("id"));
                copy.setBookId(rs.getInt("book_id"));
                copy.setLocation(rs.getString("location"));
                copy.setCallNumber(rs.getString("callNumber"));
                copy.setBarcode(rs.getString("barcode"));
                copy.setStatus(rs.getString("status"));
                copy.setBookTitle(rs.getString("book_title"));
                return copy;
            }
            return null;
        }
    }
    
    public boolean updateCopyStatus(String copyId, String status) throws SQLException {
        String sql = "UPDATE book_copies SET status = ? WHERE id = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            stmt.setString(2, copyId);
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean updateCopy(BookCopy copy) throws SQLException {
        String sql = "UPDATE book_copies SET location = ?, callNumber = ?, barcode = ?, status = ? WHERE id = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, copy.getLocation());
            stmt.setString(2, copy.getCallNumber());
            stmt.setString(3, copy.getBarcode());
            stmt.setString(4, copy.getStatus());
            stmt.setString(5, copy.getId());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean deleteCopy(String id) throws SQLException {
        String sql = "DELETE FROM book_copies WHERE id = ?";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, id);
            return stmt.executeUpdate() > 0;
        }
    }
    
    public List<BookCopy> getAvailableCopiesByBookId(int bookId) throws SQLException {
        List<BookCopy> copies = new ArrayList<>();
        String sql = "SELECT bc.*, b.title as book_title FROM book_copies bc " +
                     "JOIN books b ON bc.book_id = b.id WHERE bc.book_id = ? AND bc.status = 'Tersedia'";
        
        try (Connection conn = Koneksi.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, bookId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                BookCopy copy = new BookCopy();
                copy.setId(rs.getString("id"));
                copy.setBookId(rs.getInt("book_id"));
                copy.setLocation(rs.getString("location"));
                copy.setCallNumber(rs.getString("callNumber"));
                copy.setBarcode(rs.getString("barcode"));
                copy.setStatus(rs.getString("status"));
                copy.setBookTitle(rs.getString("book_title"));
                copies.add(copy);
            }
        }
        return copies;
    }
    
    public String getNextCopyId() throws SQLException {
        String sql = "SELECT id FROM book_copies ORDER BY id DESC LIMIT 1";
        
        try (Connection conn = Koneksi.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                String lastId = rs.getString("id");
                int number = Integer.parseInt(lastId.substring(1));
                return String.format("C%03d", number + 1);
            }
            return "C001";
        }
    }
}