<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Import Excel Siswa - Perpustakaan SMK Islam Insan Mulia</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f6f9;
        }
        
        /* Sidebar styling */
        .sidebar {
            position: fixed;
            left: 0;
            top: 0;
            height: 100%;
            width: 260px;
            background: linear-gradient(135deg, #1a252f 0%, #2c3e50 100%);
            color: white;
            transition: all 0.3s;
            z-index: 1000;
            overflow-y: auto;
        }
        
        .sidebar-header {
            padding: 20px;
            text-align: center;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }
        
        .sidebar-header h4 {
            margin: 0;
            font-size: 1.2rem;
        }
        
        .sidebar-header p {
            font-size: 0.8rem;
            opacity: 0.8;
            margin: 5px 0 0;
        }
        
        .sidebar-menu {
            padding: 20px 0;
        }
        
        .sidebar-menu .menu-item {
            padding: 12px 25px;
            display: flex;
            align-items: center;
            gap: 12px;
            color: white;
            text-decoration: none;
            transition: all 0.3s;
        }
        
        .sidebar-menu .menu-item:hover {
            background: rgba(255,255,255,0.1);
            padding-left: 30px;
        }
        
        .sidebar-menu .menu-item i {
            width: 25px;
            font-size: 1.1rem;
        }
        
        .main-content {
            margin-left: 260px;
            padding: 20px;
            min-height: 100vh;
        }
        
        .top-navbar {
            background: white;
            padding: 15px 25px;
            border-radius: 10px;
            margin-bottom: 25px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .page-title {
            font-size: 1.5rem;
            font-weight: bold;
            color: #333;
        }
        
        .btn-back {
            background: #6c757d;
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 5px;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
        }
        
        .btn-back:hover {
            background: #5a6268;
            transform: translateY(-2px);
            color: white;
        }
        
        .upload-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            overflow: hidden;
        }
        
        .upload-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            font-size: 1.2rem;
            font-weight: bold;
        }
        
        .upload-body {
            padding: 30px;
        }
        
        .dropzone {
            border: 2px dashed #cbd5e1;
            border-radius: 10px;
            padding: 40px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
            background-color: #f8fafc;
            margin-bottom: 20px;
        }
        
        .dropzone:hover {
            border-color: #667eea;
            background-color: #f1f5f9;
        }
        
        .dropzone i {
            font-size: 48px;
            color: #94a3b8;
            margin-bottom: 15px;
        }
        
        .dropzone p {
            margin: 0;
            color: #475569;
        }
        
        .format-info {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin-top: 20px;
        }
        
        .format-info table {
            margin-bottom: 0;
        }
        
        @media (max-width: 768px) {
            .sidebar {
                left: -260px;
            }
            .main-content {
                margin-left: 0;
            }
        }
        
        .btn-upload {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 10px 25px;
            font-weight: bold;
        }
        
        .btn-upload:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .alert {
            border-radius: 8px;
        }
    </style>
</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar">
        <div class="sidebar-header">
            <h4>📚 Perpustakaan</h4>
            <p>SMK Islam Insan Mulia</p>
        </div>
        <div class="sidebar-menu">
            <a href="${pageContext.request.contextPath}/dashboard" class="menu-item">
                <i class="fas fa-tachometer-alt"></i> Dashboard
            </a>
            <a href="${pageContext.request.contextPath}/books/data" class="menu-item">
                <i class="fas fa-book"></i> Data Buku
            </a>
            <a href="${pageContext.request.contextPath}/books/tambah" class="menu-item">
                <i class="fas fa-plus-circle"></i> Tambah Buku
            </a>
            <a href="${pageContext.request.contextPath}/students/data" class="menu-item">
                <i class="fas fa-users"></i> Data Siswa
            </a>
            <a href="${pageContext.request.contextPath}/students/tambah" class="menu-item">
                <i class="fas fa-user-plus"></i> Tambah Siswa
            </a>
            <a href="${pageContext.request.contextPath}/borrowings/peminjaman" class="menu-item">
                <i class="fas fa-hand-holding-heart"></i> Peminjaman
            </a>
            <a href="${pageContext.request.contextPath}/borrowings/pengembalian" class="menu-item">
                <i class="fas fa-undo-alt"></i> Pengembalian
            </a>
            <a href="${pageContext.request.contextPath}/history/riwayat" class="menu-item">
                <i class="fas fa-history"></i> Riwayat
            </a>
            <a href="${pageContext.request.contextPath}/logout" class="menu-item" onclick="return confirm('Yakin ingin logout?')">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
        </div>
    </div>
    
    <!-- Main Content -->
    <div class="main-content">
        <div class="top-navbar">
            <div class="page-title">
                <i class="fas fa-file-excel me-2"></i>Import Data Siswa
            </div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'">
                <i class="fas fa-arrow-left"></i> Kembali ke Dashboard
            </button>
        </div>
        
        <div class="upload-card">
            <div class="upload-header">
                <i class="fas fa-cloud-upload-alt me-2"></i> Import Data Siswa dari Excel
            </div>
            <div class="upload-body">
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="fas fa-exclamation-circle me-2"></i> ${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                <c:if test="${not empty success}">
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="fas fa-check-circle me-2"></i> ${success}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                
                <form action="${pageContext.request.contextPath}/students/import" method="post" enctype="multipart/form-data" id="uploadForm">
                    <div class="dropzone" onclick="document.getElementById('excelFile').click()">
                        <i class="fas fa-file-excel"></i>
                        <p>Klik atau drag file Excel ke sini</p>
                        <small class="text-muted">Support .xlsx, .xls</small>
                        <input type="file" id="excelFile" name="excelFile" accept=".xlsx,.xls" style="display: none;" onchange="document.getElementById('uploadForm').submit()">
                    </div>
                    
                    <div class="text-center">
                        <button type="submit" class="btn btn-primary btn-upload">
                            <i class="fas fa-upload me-2"></i> Upload & Import
                        </button>
                        <a href="${pageContext.request.contextPath}/students/data" class="btn btn-secondary ms-2">
                            <i class="fas fa-arrow-left me-1"></i> Kembali
                        </a>
                    </div>
                </form>
                
                <div class="format-info">
                    <h6><i class="fas fa-info-circle me-2"></i> Panduan Format Excel</h6>
                    <div class="table-responsive">
                        <table class="table table-bordered table-sm mt-2">
                            <thead class="table-light">
                                <tr>
                                    <th>Kolom A (NIS)</th>
                                    <th>Kolom B (Nama Lengkap)</th>
                                    <th>Kolom C (Jurusan)</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td><code>2024001</code></td>
                                    <td>Budi Santoso</td>
                                    <td>RPL</td>
                                </tr>
                                <tr>
                                    <td><code>2024002</code></td>
                                    <td>Ani Wijaya</td>
                                    <td>TKJ</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <p class="small text-muted mb-0">
                        <i class="fas fa-lightbulb"></i> Baris pertama akan diabaikan sebagai header.<br>
                        <i class="fas fa-lightbulb"></i> NIS yang sudah terdaftar akan dilewati (tidak duplikat).<br>
                        <i class="fas fa-lightbulb"></i> Pastikan file berekstensi .xlsx atau .xls.
                    </p>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Optional: Drag and drop enhancement (simple)
        const dropzone = document.querySelector('.dropzone');
        if (dropzone) {
            dropzone.addEventListener('dragover', function(e) {
                e.preventDefault();
                this.style.borderColor = '#667eea';
                this.style.backgroundColor = '#eef2ff';
            });
            dropzone.addEventListener('dragleave', function(e) {
                this.style.borderColor = '#cbd5e1';
                this.style.backgroundColor = '#f8fafc';
            });
            dropzone.addEventListener('drop', function(e) {
                e.preventDefault();
                const file = e.dataTransfer.files[0];
                if (file && (file.name.endsWith('.xlsx') || file.name.endsWith('.xls'))) {
                    document.getElementById('excelFile').files = e.dataTransfer.files;
                    document.getElementById('uploadForm').submit();
                } else {
                    alert('File harus berformat .xlsx atau .xls');
                }
                this.style.borderColor = '#cbd5e1';
                this.style.backgroundColor = '#f8fafc';
            });
        }
    </script>
</body>
</html>