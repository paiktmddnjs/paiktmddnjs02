// OrderDAO.java
package JDBC연결;

import java.sql.*;

import 카페키오스크프로그램.Order;

public class OrderDAO {

	// 주문 저장
	public void insertOrder(Connection conn, Order order) throws SQLException {

		String sql = "INSERT INTO orders (order_id, phone, order_date, show_order,total_price, status) VALUES (?, ?, SYSDATE ,? , ?, ?)";

		PreparedStatement pstmt = conn.prepareStatement(sql);
		pstmt.setString(1, null);
		pstmt.setString(2, order.getPhone());
		pstmt.setString(3, order.getShowOrder());
		pstmt.setDouble(4, order.getTotalPrice());
		pstmt.setString(5, order.getStatus());
		pstmt.executeUpdate();
		pstmt.close();

	}

	public void selectOrderId(Connection conn, String phone) {
		String sql = "SELECT order_id FROM ORDERS WHERE phone = ?";
		try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
			pstmt.setString(1, phone);

			try (ResultSet rs = pstmt.executeQuery()) {
				if (rs.next()) {
					int orderId = rs.getInt("order_id");

					// ✅ 바로 출력
					System.out.println("주문 번호: " + orderId);

				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}

	}
}
