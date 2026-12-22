
<%@ page import="in.kce.wad.model.Product" %>
<%@ page import="in.kce.wad.dao.ProductDAO" %>

<%
    String name = request.getParameter("name");

    String category = request.getParameter("category");

    double price = Double.parseDouble(
        request.getParameter("price"));

    int quantity = Integer.parseInt(
        request.getParameter("quantity"));

    Product p = new Product(
        name, category, price, quantity);

    ProductDAO dao = new ProductDAO();

    dao.insertProduct(p);
%>

<html>
<head>
    <title>Product Saved</title>
</head>
<body>

<h2>Product Record Saved Successfully!</h2>

<a href="list.jsp">View Product List</a>

<hr>

Student: YOUR_REGISTER_NUMBER |
Server Time: <%= new java.util.Date() %>

</body>
</html>
