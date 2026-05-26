<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Buku - Perpustakaan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f4f6f9; }
        .sidebar { position: fixed; left: 0; top: 0; height: 100%; width: 260px; background: linear-gradient(135deg, #1a252f 0%, #2c3e50 100%); color: white; z-index: 1000; overflow-y: auto; }
        .sidebar-header { padding: 20px; text-align: center; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .sidebar-header h4 { margin: 0; font-size: 1.2rem; }
        .sidebar-header p { font-size: 0.8rem; opacity: 0.8; }
        .sidebar-menu .menu-item { padding: 12px 25px; display: flex; align-items: center; gap: 12px; color: white; text-decoration: none; }
        .sidebar-menu .menu-item:hover { background: rgba(255,255,255,0.1); padding-left: 30px; }
        .main-content { margin-left: 260px; padding: 20px; }
        .top-navbar { background: white; padding: 15px 25px; border-radius: 10px; margin-bottom: 25px; display: flex; justify-content: space-between; align-items: center; }
        .page-title { font-size: 1.5rem; font-weight: bold; }
        .btn-back { background: #6c757d; color: white; border: none; padding: 10px 20px; border-radius: 5px; cursor: pointer; }
        .form-container { background: white; border-radius: 10px; padding: 25px; }
        .form-section { margin-bottom: 30px; border-bottom: 1px solid #eee; padding-bottom: 20px; }
        .copy-card { background: #f8f9fa; padding: 15px; border-radius: 8px; margin-bottom: 15px; border: 1px solid #dee2e6; }
        @media (max-width: 768px) { .sidebar { left: -260px; } .main-content { margin-left: 0; } }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="sidebar-header"><h4>📚 Perpustakaan</h4><p>SMK Islam Insan Mulia</p></div>
        <div class="sidebar-menu">
            <a href="${pageContext.request.contextPath}/dashboard" class="menu-item"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
            <a href="${pageContext.request.contextPath}/books/data" class="menu-item"><i class="fas fa-book"></i> Data Buku</a>
            <a href="${pageContext.request.contextPath}/books/tambah" class="menu-item"><i class="fas fa-plus-circle"></i> Tambah Buku</a>
            <a href="${pageContext.request.contextPath}/students/data" class="menu-item"><i class="fas fa-users"></i> Data Siswa</a>
            <a href="${pageContext.request.contextPath}/students/tambah" class="menu-item"><i class="fas fa-user-plus"></i> Tambah Siswa</a>
            <a href="${pageContext.request.contextPath}/borrowings/peminjaman" class="menu-item"><i class="fas fa-hand-holding-heart"></i> Peminjaman</a>
            <a href="${pageContext.request.contextPath}/borrowings/pengembalian" class="menu-item"><i class="fas fa-undo-alt"></i> Pengembalian</a>
            <a href="${pageContext.request.contextPath}/history/riwayat" class="menu-item"><i class="fas fa-history"></i> Riwayat</a>
            <a href="${pageContext.request.contextPath}/logout" class="menu-item"><i class="fas fa-sign-out-alt"></i> Logout</a>
        </div>
    </div>

    <div class="main-content">
        <div class="top-navbar">
            <div class="page-title"><i class="fas fa-edit me-2"></i>Edit Buku</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>

        <div class="form-container">
            <c:if test="${not empty error}"><div class="alert alert-danger">${error}</div></c:if>

            <form action="${pageContext.request.contextPath}/books/edit" method="post" enctype="multipart/form-data">
                <input type="hidden" name="id" value="${book.id}">
                <input type="hidden" name="existingCover" value="${book.cover}">
                <input type="hidden" name="existingLampiran" value="${book.lampiranBerkas}">

                <div class="form-section">
                    <h5>Informasi Dasar Buku</h5>
                    <div class="row">
                        <div class="col-md-6 mb-3"><label>Judul Buku *</label><input type="text" name="title" class="form-control" value="${book.title}" required></div>
                        <div class="col-md-6 mb-3"><label>Penulis *</label><input type="text" name="author" class="form-control" value="${book.author}" required></div>
                        <div class="col-md-6 mb-3"><label>ISBN</label><input type="text" name="isbn" class="form-control" value="${book.isbn}"></div>
                        <div class="col-md-6 mb-3"><label>Penerbit</label><input type="text" name="penerbit" class="form-control" value="${book.penerbit}"></div>
                        <div class="col-md-6 mb-3"><label>Tahun</label><input type="number" name="tahun" class="form-control" value="${book.tahun}"></div>
                        <div class="col-md-6 mb-3"><label>Stok (jumlah copy)</label><input type="number" name="ketersediaan" class="form-control" value="${book.ketersediaan}" readonly></div>
                        <div class="col-md-12 mb-3"><label>Deskripsi</label><textarea name="deskripsi" class="form-control" rows="3">${book.deskripsi}</textarea></div>
                        <div class="col-md-6 mb-3"><label>Cover Baru</label><input type="file" name="cover" class="form-control" accept="image/*"></div>
                        <c:if test="${not empty book.cover}"><div class="col-md-6"><img src="${pageContext.request.contextPath}/${book.cover}" style="width:100px; height:140px; object-fit:cover;"></div></c:if>
                    </div>
                </div>

                <div class="form-section">
                    <h5><i class="fas fa-copy"></i> Data Copies Buku</h5>
                    <c:forEach var="copy" items="${book.copies}">
                        <div class="copy-card">
                            <div class="row">
                                <div class="col-md-3 mb-2"><label>Copy ID</label><input type="text" name="copyId" value="${copy.id}" class="form-control" readonly></div>
                                <div class="col-md-3 mb-2"><label>Lokasi</label><input type="text" name="location_${copy.id}" value="${copy.location}" class="form-control"></div>
                                <div class="col-md-3 mb-2"><label>Call Number</label><input type="text" name="callNumber_${copy.id}" value="${copy.callNumber}" class="form-control"></div>
                                <div class="col-md-3 mb-2"><label>Barcode</label><input type="text" name="barcode_${copy.id}" value="${copy.barcode}" class="form-control"></div>
                                <div class="col-md-3 mb-2"><label>Status</label>
                                    <select name="status_${copy.id}" class="form-control">
                                        <option value="Tersedia" ${copy.status == 'Tersedia' ? 'selected' : ''}>Tersedia</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <div class="text-end">
                    <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Update Buku</button>
                    <a href="${pageContext.request.contextPath}/books/data" class="btn btn-secondary">Batal</a>
                </div>
            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>