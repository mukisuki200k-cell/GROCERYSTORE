
<%@ page import="java.util.List" %>
<%@ page import="in.kce.wad.model.Product" %>
<%@ page import="in.kce.wad.dao.ProductDAO" %>

<%
    ProductDAO dao = new ProductDAO();

    List<Product> products = dao.getAllProducts();
%>

<html>
<head>
    <title>Grocery Product List</title>
</head>
<body>

<h2>Grocery Store Product List</h2>

<table border="1" cellpadding="10">

<tr>
    <th>ID</th>
    <th>Product Name</th>
    <th>Category</th>
    <th>Price</th>
    <th>Quantity</th>
    <th>Action</th>
</tr>

<%
    for (Product p : products) {
%>

<tr>

    <td><%= p.getId() %></td>

    <td><%= p.getName() %></td>

    <td><%= p.getCategory() %></td>

    <td><%= p.getPrice() %></td>

    <td><%= p.getQuantity() %></td>

    <td>
        <a href="delete.jsp?id=<%= p.getId() %>">
            Delete
        </a>
    </td>

</tr>

<%
    }
%>

</table>

<br>

<a href="add.html">Add New Product</a>

<hr>

Student: YOUR_REGISTER_NUMBER |
Server Time: <%= new java.util.Date() %>

</body>
</html>
