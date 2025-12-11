<%@ page import="java.util.List" %>
    <%@ page import="models.Product" %>
        <% String base=request.getContextPath(); %>
            <% List<Product> products = (List<Product>) request.getAttribute("products");
                    String message = (String) request.getAttribute("message");
                    String keyword = (String) request.getAttribute("keyword");
                    %>
                    <%@page contentType="text/html" pageEncoding="UTF-8" %>
                        <!DOCTYPE html>
                        <html lang="id">

                        <head>
                            <meta charset="UTF-8">
                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                            <title>Daftar Produk</title>
                            <link rel="stylesheet" href="<%= base %>/css/style.css">
                        </head>

                        <body>
                            <div style="max-width: 1200px; margin: 0 auto;">
                                <h2>Daftar Produk</h2>

                                <% if (message !=null) { %>
                                    <div class="message">
                                        <%= message %>
                                    </div>
                                    <% } %>

                                        <div class="toolbar">
                                            <form method="get" action="<%= base %>/product">
                                                <input type="hidden" name="menu" value="search" />
                                                <input type="text" name="keyword"
                                                    value="<%= keyword != null ? keyword : "" %>"
                                                    placeholder="Cari produk..." />
                                                <button type="submit" class="button">Search</button>
                                            </form>
                                            <div style="display: flex; gap: 0.5rem;">
                                                <a class="button" href="<%= base %>/product?menu=add">Tambah Produk</a>
                                                <a class="button secondary" href="<%= base %>/home">Home</a>
                                            </div>
                                        </div>

                                        <table>
                                            <thead>
                                                <tr>
                                                    <th>ID</th>
                                                    <th>Nama</th>
                                                    <th>Kategori</th>
                                                    <th>Harga</th>
                                                    <th>Stock</th>
                                                    <th style="width: 30%;">Deskripsi</th>
                                                    <th style="width: 150px;">Aksi</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% if (products !=null && !products.isEmpty()) { for (Product pr :
                                                    products) { %>
                                                    <tr>
                                                        <td>
                                                            <%= pr.getId() %>
                                                        </td>
                                                        <td><strong>
                                                                <%= pr.getName() %>
                                                            </strong></td>
                                                        <td><span
                                                                style="background: var(--background-color); color: var(--primary-color); padding: 4px 12px; border-radius: 999px; font-size: 0.75rem; font-weight: 600; border: 1px solid var(--border-color);">
                                                                <%= pr.getCategory() %>
                                                            </span></td>
                                                        <td>Rp <%= String.format("%,.0f", pr.getPrice()) %>
                                                        </td>
                                                        <td>
                                                            <%= pr.getStock() %>
                                                        </td>
                                                        <td style="color: var(--text-muted); font-size: 0.875rem;">
                                                            <%= pr.getDescription() %>
                                                        </td>
                                                        <td style="display: flex; gap: 0.5rem;">
                                                            <a class="button"
                                                                style="padding: 4px 8px; font-size: 0.75rem;"
                                                                href="<%= base %>/product?menu=edit&id=<%= pr.getId() %>">Edit</a>
                                                            <form method="post" action="<%= base %>/product"
                                                                onsubmit="return confirm('Hapus produk ini?')"
                                                                style="margin: 0;">
                                                                <input type="hidden" name="menu" value="delete" />
                                                                <input type="hidden" name="id"
                                                                    value="<%= pr.getId() %>" />
                                                                <button class="danger"
                                                                    style="padding: 4px 8px; font-size: 0.75rem;"
                                                                    type="submit">Hapus</button>
                                                            </form>
                                                        </td>
                                                    </tr>
                                                    <% } } else { %>
                                                        <tr>
                                                            <td colspan="7"
                                                                style="text-align: center; padding: 2rem; color: #6B7280;">
                                                                Tidak ada data produk.</td>
                                                        </tr>
                                                        <% } %>
                                            </tbody>
                                        </table>
                            </div>
                        </body>

                        </html>