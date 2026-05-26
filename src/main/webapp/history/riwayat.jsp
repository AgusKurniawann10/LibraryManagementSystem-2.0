<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Riwayat Peminjaman - Perpustakaan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f4f6f9; }
        .sidebar { position: fixed; left: 0; top: 0; height: 100%; width: 260px; background: linear-gradient(135deg, #1a252f 0%, #2c3e50 100%); color: white; z-index: 1000; overflow-y: auto; }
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
        .btn-back { background: #6c757d; color: white; border: none; padding: 10px 20px; border-radius: 5px; cursor: pointer; }
        .btn-back:hover { background: #5a6268; }
        .table-container { background: white; border-radius: 10px; padding: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .btn-delete-bulk { background: #dc3545; color: white; border: none; padding: 8px 15px; border-radius: 5px; cursor: pointer; display: none; }
        .btn-delete-bulk:hover { background: #c82333; }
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
            <div class="page-title"><i class="fas fa-history me-2"></i>Riwayat Peminjaman</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>
        
        <div class="table-container">
            <c:if test="${not empty param.success}"><div class="alert alert-success">${param.success}</div></c:if>
            <c:if test="${not empty param.error}"><div class="alert alert-danger">${param.error}</div></c:if>
            
            <div class="row mb-3">
                <div class="col-md-4">
                    <input type="text" id="searchHistory" class="form-control" placeholder="Cari riwayat...">
                </div>
                <div class="col-md-8 text-end">
                    <button id="selectAllBtn" class="btn btn-secondary"><i class="fas fa-check-double"></i> Pilih Semua</button>
                    <button id="deselectAllBtn" class="btn btn-secondary"><i class="fas fa-times"></i> Batal Pilih</button>
                    <button id="deleteSelectedBtn" class="btn-delete-bulk"><i class="fas fa-trash"></i> Hapus yang Dipilih</button>
                </div>
            </div>
            
            <form id="deleteForm" action="${pageContext.request.contextPath}/history/deleteMultiple" method="post">
                <div class="table-responsive">
                    <table class="table table-bordered table-hover" id="historyTable">
                        <thead class="table-dark">
                            <tr>
                                <th width="50"><input type="checkbox" id="selectAllCheckbox"></th>
                                <th>ID</th><th>Judul Buku</th><th>Copy ID</th><th>NIS</th><th>Nama Siswa</th>
                                <th>Tanggal Pinjam</th><th>Jatuh Tempo</th><th>Tanggal Kembali</th><th>Status</th><th>Denda</th><th>Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="h" items="${histories}">
                                <tr>
                                    <td><input type="checkbox" name="deleteIds" value="${h.id}" class="deleteCheckbox"></td>
                                    <td>${h.id}</td><td>${h.bookTitle}</td><td>${h.copyId}</td>
                                    <td>${h.studentNis}</td><td>${h.studentName}</td>
                                    <td><fmt:formatDate value="${h.borrowDate}" pattern="dd/MM/yyyy HH:mm"/></td>
                                    <td><fmt:formatDate value="${h.dueDate}" pattern="dd/MM/yyyy HH:mm"/></td>
                                    <td><c:if test="${not empty h.returnDate}"><fmt:formatDate value="${h.returnDate}" pattern="dd/MM/yyyy HH:mm"/></c:if></td>
                                    <td><span class="badge ${h.status == 'Dikembalikan' ? 'bg-success' : 'bg-warning'}">${h.status}</span></td>
                                    <td>Rp ${h.lateFee}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/history/hapus?id=${h.id}" class="btn btn-sm btn-danger" onclick="return confirm('Yakin ingin menghapus riwayat ini?')">
                                            <i class="fas fa-trash"></i> Hapus
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty histories}">
                                <tr><td colspan="12" class="text-center">Belum ada riwayat peminjaman</td></c:if>
                        </tbody>
                    </table>
                </div>
            </form>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const selectAllCheckbox = document.getElementById('selectAllCheckbox');
        const deleteCheckboxes = document.querySelectorAll('.deleteCheckbox');
        const deleteSelectedBtn = document.getElementById('deleteSelectedBtn');
        const selectAllBtn = document.getElementById('selectAllBtn');
        const deselectAllBtn = document.getElementById('deselectAllBtn');
        
        function updateDeleteButton() {
            const checkedCount = document.querySelectorAll('.deleteCheckbox:checked').length;
            if (checkedCount > 0) {
                deleteSelectedBtn.style.display = 'inline-block';
                deleteSelectedBtn.innerHTML = `<i class="fas fa-trash"></i> Hapus ${checkedCount} Riwayat Terpilih`;
            } else {
                deleteSelectedBtn.style.display = 'none';
            }
        }
        
        function updateSelectAllCheckbox() {
            const total = deleteCheckboxes.length;
            const checked = document.querySelectorAll('.deleteCheckbox:checked').length;
            if (total > 0 && checked === total) {
                selectAllCheckbox.checked = true;
                selectAllCheckbox.indeterminate = false;
            } else if (checked > 0 && checked < total) {
                selectAllCheckbox.checked = false;
                selectAllCheckbox.indeterminate = true;
            } else {
                selectAllCheckbox.checked = false;
                selectAllCheckbox.indeterminate = false;
            }
        }
        
        selectAllCheckbox.addEventListener('change', function() {
            deleteCheckboxes.forEach(cb => cb.checked = selectAllCheckbox.checked);
            updateDeleteButton();
            updateSelectAllCheckbox();
        });
        
        selectAllBtn.addEventListener('click', function() {
            deleteCheckboxes.forEach(cb => cb.checked = true);
            updateDeleteButton();
            updateSelectAllCheckbox();
        });
        
        deselectAllBtn.addEventListener('click', function() {
            deleteCheckboxes.forEach(cb => cb.checked = false);
            updateDeleteButton();
            updateSelectAllCheckbox();
        });
        
        deleteCheckboxes.forEach(cb => {
            cb.addEventListener('change', function() {
                updateDeleteButton();
                updateSelectAllCheckbox();
            });
        });
        
        deleteSelectedBtn.addEventListener('click', function() {
            const checkedCount = document.querySelectorAll('.deleteCheckbox:checked').length;
            if (checkedCount === 0) {
                alert('Pilih minimal satu riwayat untuk dihapus!');
                return;
            }
            if (confirm(`Yakin ingin menghapus ${checkedCount} riwayat yang dipilih?`)) {
                document.getElementById('deleteForm').submit();
            }
        });
        
        // Search functionality
        document.getElementById('searchHistory').addEventListener('keyup', function() {
            const searchText = this.value.toLowerCase();
            const rows = document.querySelectorAll('#historyTable tbody tr');
            rows.forEach(row => {
                const text = row.textContent.toLowerCase();
                row.style.display = text.includes(searchText) ? '' : 'none';
            });
        });
        
        updateDeleteButton();
        updateSelectAllCheckbox();
    </script>
</body>
</html>