package JDBC연결;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import 카페키오스크프로그램.Menu;
import JDBC연결.DBUtil;

public class MenuDao {

	public List<Menu> selectAllMenus() {
		List<Menu> list = new ArrayList<>();
		String sql = "SELECT id, name, category, price FROM menu ORDER BY id";

		try (Connection conn = DBUtil.getConnection();
				PreparedStatement pstmt = conn.prepareStatement(sql);
				ResultSet rs = pstmt.executeQuery()) {

			while (rs.next()) {
				Menu m = new Menu(rs.getInt("id"), rs.getString("name"), rs.getString("category"), rs.getInt("price"));
				list.add(m);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return list;
	}
	
	
	
	
}
