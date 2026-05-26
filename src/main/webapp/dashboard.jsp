<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard - Perpustakaan SMK Islam Insan Mulia</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f4f6f9; }
        .sidebar { position: fixed; left: 0; top: 0; height: 100%; width: 260px; background: linear-gradient(135deg, #1a252f 0%, #2c3e50 100%); color: white; z-index: 1000; }
        .sidebar-header { padding: 20px; text-align: center; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .sidebar-header h4 { margin: 0; font-size: 1.2rem; }
        .sidebar-header p { font-size: 0.8rem; opacity: 0.8; margin: 5px 0 0; }
        .sidebar-menu { padding: 20px 0; }
        .sidebar-menu .menu-item { padding: 12px 25px; display: flex; align-items: center; gap: 12px; color: white; text-decoration: none; transition: all 0.3s; }
        .sidebar-menu .menu-item:hover { background: rgba(255,255,255,0.1); padding-left: 30px; }
        .sidebar-menu .menu-item i { width: 25px; font-size: 1.1rem; }
        .main-content { margin-left: 260px; padding: 20px; }
        .top-navbar { background: white; padding: 15px 25px; border-radius: 10px; margin-bottom: 25px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); display: flex; justify-content: space-between; align-items: center; }
        .page-title { font-size: 1.5rem; font-weight: bold; color: #333; }
        .stats-card { background: white; border-radius: 10px; padding: 20px; margin-bottom: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); transition: transform 0.3s; }
        .stats-card:hover { transform: translateY(-5px); box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        .stats-icon { width: 60px; height: 60px; border-radius: 10px; display: flex; align-items: center; justify-content: center; font-size: 2rem; margin-bottom: 15px; }
        .stats-number { font-size: 2rem; font-weight: bold; margin-bottom: 5px; }
        .stats-label { color: #666; font-size: 0.9rem; }
        .bg-primary-gradient { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .bg-success-gradient { background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%); color: white; }
        .bg-warning-gradient { background: linear-gradient(135deg, #f6d365 0%, #fda085 100%); color: white; }
        .logout-btn { background: #dc3545; color: white; border: none; padding: 8px 20px; border-radius: 5px; cursor: pointer; }
        .logout-btn:hover { background: #c82333; }
        @media (max-width: 768px) { .sidebar { left: -260px; } .main-content { margin-left: 0; } }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="sidebar-header"><h4>📚 Perpustakaan</h4><p>SMK Islam Insan Mulia</p></div>
        <div class="sidebar-menu">
            <a href="${pageContext.request.contextPath}/dashboard" class="menu-item"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a>
            <a href="${pageContext.request.contextPath}/books/data" class="menu-item"><i class="fas fa-book"></i><span>Data Buku</span></a>
            <a href="${pageContext.request.contextPath}/books/tambah" class="menu-item"><i class="fas fa-plus-circle"></i><span>Tambah Buku</span></a>
            <a href="${pageContext.request.contextPath}/students/data" class="menu-item"><i class="fas fa-users"></i><span>Data Siswa</span></a>
            <a href="${pageContext.request.contextPath}/students/tambah" class="menu-item"><i class="fas fa-user-plus"></i><span>Tambah Siswa</span></a>
            <a href="${pageContext.request.contextPath}/borrowings/peminjaman" class="menu-item"><i class="fas fa-hand-holding-heart"></i><span>Peminjaman</span></a>
            <a href="${pageContext.request.contextPath}/borrowings/pengembalian" class="menu-item"><i class="fas fa-undo-alt"></i><span>Pengembalian</span></a>
            <a href="${pageContext.request.contextPath}/history/riwayat" class="menu-item"><i class="fas fa-history"></i><span>Riwayat</span></a>
            <a href="${pageContext.request.contextPath}/logout" class="menu-item" onclick="return confirm('Yakin ingin logout?')"><i class="fas fa-sign-out-alt"></i><span>Logout</span></a>
        </div>
    </div>
    
    <div class="main-content">
        <div class="top-navbar">
            <div class="page-title"><i class="fas fa-tachometer-alt me-2"></i>Dashboard</div>
            <div>
                <span class="me-3">Welcome, ${sessionScope.user.namaLengkap}</span>
                <button class="logout-btn" onclick="if(confirm('Yakin ingin logout?')) window.location.href='${pageContext.request.contextPath}/logout'"><i class="fas fa-sign-out-alt"></i> Logout</button>
            </div>
        </div>
        
        <div class="row">
            <div class="col-md-4"><div class="stats-card"><div class="stats-icon bg-primary-gradient"><i class="fas fa-book"></i></div><div class="stats-number">${totalBooks}</div><div class="stats-label">Total Buku</div></div></div>
            <div class="col-md-4"><div class="stats-card"><div class="stats-icon bg-success-gradient"><i class="fas fa-users"></i></div><div class="stats-number">${totalStudents}</div><div class="stats-label">Total Siswa</div></div></div>
            <div class="col-md-4"><div class="stats-card"><div class="stats-icon bg-warning-gradient"><i class="fas fa-book-reader"></i></div><div class="stats-number">${activeBorrowings}</div><div class="stats-label">Peminjaman Aktif</div></div></div>
        </div>
        
        <div class="row mt-4">
            <div class="col-12"><div class="stats-card"><h5><i class="fas fa-info-circle me-2"></i>Informasi Sistem</h5><hr><p><strong>Nama Sekolah:</strong> SMK Islam Insan Mulia</p><p><strong>Versi Aplikasi:</strong> 1.0</p><p><strong>Waktu Real-time:</strong> <span id="realtime"></span></p></div></div>
        </div>
    </div>
    
    <script>
        function updateTime() { document.getElementById('realtime').innerHTML = new Date().toLocaleString('id-ID'); }
        updateTime();
        setInterval(updateTime, 1000);
    </script>
</body>
</html>