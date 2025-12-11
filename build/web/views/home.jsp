<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <% String base=request.getContextPath(); %>
        <!DOCTYPE html>
        <html lang="id">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Home - MVC Product App</title>
            <link rel="stylesheet" href="<%= base %>/css/style.css">
        </head>

        <body>
            <div style="max-width: 800px; margin: 0 auto;">
                <h2 style="text-align: center; margin-bottom: 2rem;">Aplikasi Katalog Produk</h2>

                <ul class="menu-list">
                    <li><a href="<%= base %>/product?menu=list">Lihat Daftar Produk</a></li>
                    <li><a href="<%= base %>/product?menu=add">Tambah Produk Baru</a></li>

                </ul>

                <h3 style="margin-top: 2rem; border-top: 1px solid #E5E7EB; padding-top: 2rem;">Pencarian Cepat</h3>
                <div class="toolbar" style="margin-top: 0; background: transparent; box-shadow: none; padding: 0;">
                    <form method="get" action="<%= base %>/product" style="width: 100%; display: flex; gap: 0.5rem;">
                        <input type="hidden" name="menu" value="search" />
                        <input type="text" name="keyword" placeholder="Cari nama atau kategori..." style="flex: 1;" />
                        <button type="submit" class="button">Cari</button>
                    </form>
                </div>
            </div>
        </body>

        </html>