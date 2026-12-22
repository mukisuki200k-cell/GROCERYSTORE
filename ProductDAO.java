
package in.kce.wad.dao;

import java.sql.*;
import java.util.*;

import in.kce.wad.model.Product;
import in.kce.wad.util.DBUtil;

public class ProductDAO {

    public void insertProduct(Product p)
            throws Exception {

        Connection con = DBUtil.getConnection();

        String sql =
            "INSERT INTO grocery_products " +
            "(name, category, price, quantity) " +
            "VALUES (?, ?, ?, ?)";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, p.getName());
        ps.setString(2, p.getCategory());
        ps.setDouble(3, p.getPrice());
        ps.setInt(4, p.getQuantity());

        ps.executeUpdate();

        ps.close();
        con.close();
    }

    public List<Product> getAllProducts()
            throws Exception {

        List<Product> list = new ArrayList<>();

        Connection con = DBUtil.getConnection();

        String sql = "SELECT * FROM grocery_products ORDER BY id";

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {

            Product p = new Product();

            p.setId(rs.getInt("id"));
            p.setName(rs.getString("name"));
            p.setCategory(rs.getString("category"));
            p.setPrice(rs.getDouble("price"));
            p.setQuantity(rs.getInt("quantity"));

            list.add(p);
        }

        rs.close();
        ps.close();
        con.close();

        return list;
    }

    public void deleteProduct(int id)
            throws Exception {

        Connection con = DBUtil.getConnection();

        String sql =
            "DELETE FROM grocery_products WHERE id = ?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        ps.executeUpdate();

        ps.close();
        con.close();
    }
}
