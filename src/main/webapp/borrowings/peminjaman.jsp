<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Peminjaman Buku - Perpustakaan</title>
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
        .form-container { background: white; border-radius: 10px; padding: 25px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .book-card { border: 1px solid #ddd; border-radius: 8px; padding: 15px; margin-bottom: 15px; cursor: pointer; transition: all 0.3s; }
        .book-card:hover { background: #f8f9fa; border-color: #007bff; }
        .copy-item { margin-left: 25px; padding: 8px; border-left: 2px solid #ddd; margin-top: 5px; }
        .copy-checkbox { margin-right: 10px; }
        .search-box { margin-bottom: 20px; }
        .selected-count { position: fixed; bottom: 20px; right: 20px; background: #28a745; color: white; padding: 10px 20px; border-radius: 30px; box-shadow: 0 2px 10px rgba(0,0,0,0.2); z-index: 1000; }
        .toggle-copies { cursor: pointer; transition: 0.3s; }
        .toggle-copies:hover { color: #007bff; }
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
            <div class="page-title"><i class="fas fa-hand-holding-heart me-2"></i>Peminjaman Buku</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>

        <div class="form-container">
            <c:if test="${not empty param.error}"><div class="alert alert-danger">${param.error}</div></c:if>
            <c:if test="${not empty param.success}"><div class="alert alert-success">${param.success}</div></c:if>

            <form id="borrowForm" action="${pageContext.request.contextPath}/borrowings/peminjaman" method="post">
                <div class="mb-4">
                    <label class="form-label">NIS Siswa *</label>
                    <input type="text" name="nis" id="nis" class="form-control" placeholder="Masukkan NIS siswa" required>
                    <div class="form-text">Pastikan NIS siswa sudah terdaftar di sistem</div>
                </div>

                <div class="mb-4">
                    <label class="form-label">Cari Buku</label>
                    <input type="text" id="searchBook" class="form-control" placeholder="Cari judul buku, penulis, atau ISBN...">
                </div>

                <div class="mb-4">
                    <label class="form-label">Pilih Buku dan Copy yang Akan Dipinjam *</label>
                    <div id="booksContainer">
                        <c:forEach var="book" items="${books}">
                            <div class="book-card" data-book-id="${book.id}" data-book-title="${book.title}">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <strong><i class="fas fa-book"></i> ${book.title}</strong>
                                        <br>
                                        <small class="text-muted">Penulis: ${book.author} | Stok Tersedia: 
                                            <span class="available-count" data-book-id="${book.id}">0</span>
                                        </small>
                                    </div>
                                    <i class="fas fa-chevron-down toggle-copies"></i>
                                </div>
                                <div class="copies-container" style="display: none; margin-top: 10px;"></div>
                            </div>
                        </c:forEach>
                        <c:if test="${empty books}">
                            <div class="alert alert-warning">Belum ada data buku. <a href="${pageContext.request.contextPath}/books/tambah">Tambah buku</a> terlebih dahulu.</div>
                        </c:if>
                    </div>
                </div>

                <button type="submit" class="btn btn-primary btn-lg" id="submitBtn" disabled>
                    <i class="fas fa-hand-holding-heart"></i> Proses Peminjaman
                </button>
            </form>
        </div>
    </div>

    <div class="selected-count" id="selectedCount" style="display: none;">
        <i class="fas fa-check-circle"></i> <span id="count">0</span> copy dipilih
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        let selectedCopies = [];

        // Fungsi untuk memuat copy berdasarkan bookId (menggunakan endpoint yang benar)
        async function loadCopies(bookId, container, availableCountSpan) {
            try {
                // Gunakan endpoint /api/books/{bookId}/copies
                const response = await fetch('${pageContext.request.contextPath}/api/books/' + bookId + '/copies');
                if (!response.ok) throw new Error('HTTP ' + response.status);
                const copies = await response.json();

                let availableCount = 0;
                let html = '<div class="row">';
                if (copies.length === 0) {
                    html = '<div class="alert alert-warning">Belum ada copy untuk buku ini.</div>';
                } else {
                    copies.forEach(copy => {
                        const isAvailable = (copy.status === 'Tersedia');
                        if (isAvailable) availableCount++;
                        html += `
                            <div class="col-md-6">
                                <div class="copy-item">
                                    <input type="checkbox" name="selectedCopies" value="\${copy.id}" class="copy-checkbox" data-copy-id="\${copy.id}" \${!isAvailable ? 'disabled' : ''}>
                                    <strong>Copy ID:</strong> \${copy.id || '-'} | 
                                    <strong>Barcode:</strong> \${copy.barcode || '-'} | 
                                    <strong>Lokasi:</strong> \${copy.location || '-'} |
                                    <strong>Status:</strong> <span class="badge \${isAvailable ? 'bg-success' : 'bg-danger'}">\${copy.status || 'Tersedia'}</span>
                                </div>
                            </div>
                        `;
                    });
                }
                html += '</div>';

                if (availableCountSpan) availableCountSpan.textContent = availableCount;
                container.innerHTML = html;

                // Pasang event listener untuk checkbox yang baru
                container.querySelectorAll('.copy-checkbox').forEach(cb => {
                    cb.addEventListener('change', updateSelectedCount);
                });
                updateSelectedCount();

            } catch (error) {
                console.error('Error loading copies:', error);
                container.innerHTML = '<div class="alert alert-danger">Gagal memuat data copy. Coba refresh halaman.</div>';
            }
        }

        // Update jumlah copy yang dipilih
        function updateSelectedCount() {
            const checkboxes = document.querySelectorAll('.copy-checkbox:checked');
            selectedCopies = Array.from(checkboxes).map(cb => cb.value);
            const count = selectedCopies.length;

            document.getElementById('count').textContent = count;
            document.getElementById('selectedCount').style.display = count > 0 ? 'block' : 'none';
            document.getElementById('submitBtn').disabled = (count === 0);
            if (count > 0) {
                document.getElementById('submitBtn').innerHTML = `<i class="fas fa-hand-holding-heart"></i> Pinjam ${count} Buku Terpilih`;
            } else {
                document.getElementById('submitBtn').innerHTML = '<i class="fas fa-hand-holding-heart"></i> Proses Peminjaman';
            }
        }

        // Event listener untuk tombol toggle copy (panah)
        document.querySelectorAll('.book-card').forEach(card => {
            const bookId = card.dataset.bookId;
            const copiesContainer = card.querySelector('.copies-container');
            const toggleBtn = card.querySelector('.toggle-copies');
            const availableCountSpan = card.querySelector('.available-count');

            toggleBtn.addEventListener('click', async (e) => {
                e.stopPropagation();
                if (copiesContainer.style.display === 'none') {
                    copiesContainer.style.display = 'block';
                    if (copiesContainer.innerHTML === '') {
                        await loadCopies(bookId, copiesContainer, availableCountSpan);
                    }
                    toggleBtn.className = 'fas fa-chevron-up toggle-copies';
                } else {
                    copiesContainer.style.display = 'none';
                    toggleBtn.className = 'fas fa-chevron-down toggle-copies';
                }
            });
        });

        // Filter pencarian buku
        document.getElementById('searchBook').addEventListener('keyup', function() {
            const searchText = this.value.toLowerCase();
            const books = document.querySelectorAll('.book-card');
            books.forEach(book => {
                const title = book.dataset.bookTitle.toLowerCase();
                if (title.includes(searchText)) {
                    book.style.display = '';
                } else {
                    book.style.display = 'none';
                }
            });
        });

        // Validasi sebelum submit form
        document.getElementById('borrowForm').addEventListener('submit', function(e) {
            const nis = document.getElementById('nis').value.trim();
            if (!nis) {
                alert('Masukkan NIS siswa!');
                e.preventDefault();
                return;
            }
            const selected = document.querySelectorAll('.copy-checkbox:checked').length;
            if (selected === 0) {
                alert('Pilih minimal satu copy buku untuk dipinjam!');
                e.preventDefault();
                return;
            }
        });
    </script>
</body>
</html>