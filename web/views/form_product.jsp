<%@ page import="models.Product" %>
    <%-- Handling null product for 'add' mode --%>
        <% Product product=(Product) request.getAttribute("product"); if (product==null) product=new Product(); %>
            <% String base=request.getContextPath(); %>
                <% boolean editing=(product.getId()> 0);
                    String error = (String) request.getAttribute("error");
                    %>
                    <%@page contentType="text/html" pageEncoding="UTF-8" %>
                        <!DOCTYPE html>
                        <html lang="id">

                        <head>
                            <meta charset="UTF-8">
                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                            <title>
                                <%= editing ? "Edit" : "Tambah" %> Produk
                            </title>
                            <link rel="stylesheet" href="<%= base %>/css/style.css">
                        </head>

                        <body>
                            <div style="max-width: 600px; margin: 0 auto;">
                                <h2 style="text-align: center;">
                                    <%= editing ? "Edit Produk" : "Tambah Produk Baru" %>
                                </h2>

                                <% if (error !=null) { %>
                                    <div class="error">
                                        <%= error %>
                                    </div>
                                    <% } %>

                                        <form class="main-form" method="post" action="<%= base %>/product">
                                            <input type="hidden" name="menu" value="<%= editing ? " edit" : "add" %>"/>
                                            <% if (editing) { %>
                                                <input type="hidden" name="id" value="<%= product.getId() %>" />
                                                <% } %>

                                                    <label>Nama Produk</label>
                                                    <input type="text" name="name"
                                                        value="<%= product.getName()!=null ? product.getName() : "" %>"
                                                        required placeholder="Contoh: Laptop Gaming" />

                                                    <label>Kategori</label>
                                                    <input type="text" name="category"
                                                        value="<%= product.getCategory()!=null ? product.getCategory() : "" %>"
                                                        required placeholder="Contoh: Elektronik" />

                                                    <div
                                                        style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                                                        <div>
                                                            <label>Harga (Rp)</label>
                                                            <input type="number" step="0.01" name="price"
                                                                value="<%= product.getPrice() > 0 ? product.getPrice() : "" %>"
                                                                required placeholder="0" />
                                                        </div>
                                                        <div>
                                                            <label>Stok</label>
                                                            <input type="number" name="stock"
                                                                value="<%= product.getStock() > 0 ? product.getStock() : "" %>"
                                                                required placeholder="0" />
                                                        </div>
                                                    </div>

                                                    <label>Deskripsi</label>
                                                    <textarea name="description" rows="4"
                                                        placeholder="Deskripsi singkat produk..."><%= product.getDescription()!=null ? product.getDescription() : "" %></textarea>

                                                    <button type="submit" class="button">
                                                        <%= editing ? "Simpan Perubahan" : "Simpan Produk" %>
                                                    </button>
                                        </form>

                                        <div style="text-align: center; margin-top: 1.5rem;">
                                            <a href="<%= base %>/product?menu=list" style="margin-right: 1rem;">Kembali
                                                ke List</a>
                                            <span style="color: #ccc;">|</span>
                                            <a href="<%= base %>/home" style="margin-left: 1rem;">Home</a>
                                        </div>
                            </div>
                        </body>

                        </html>