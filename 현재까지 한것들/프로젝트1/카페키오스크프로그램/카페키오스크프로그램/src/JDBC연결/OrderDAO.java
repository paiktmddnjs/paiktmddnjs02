// OrderDAO.java
package JDBC연결;

import java.sql.*;

import 카페키오스크프로그램.Order;

public class OrderDAO {

	// 주문 저장
	public void insertOrder(Connection conn, Order order) throws SQLException {

		String sql = "INSERT INTO orders (phone, order_date, show_order,total_price, status) VALUES (?, SYSDATE,? , ?, ?)";
		PreparedStatement pstmt = conn.prepareStatement(sql);
		pstmt.setString(1, order.getPhone());
		pstmt.setString(2, order.getShowOrder());
		pstmt.setDouble(3, order.getTotalPrice());
		pstmt.setString(4, order.getStatus());
		pstmt.executeUpdate();
		pstmt.close();

	}

}
