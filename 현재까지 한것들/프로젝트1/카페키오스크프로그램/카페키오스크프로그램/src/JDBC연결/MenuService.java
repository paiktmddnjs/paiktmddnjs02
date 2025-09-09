package JDBC연결;

import java.sql.Connection;
import java.util.HashMap;
import java.util.List;

import static JDBC연결.DBUtil.getConnection;

import 카페키오스크프로그램.Member;
import 카페키오스크프로그램.Menu;

public class MenuService {

	Connection conn = getConnection();

	private HashMap<String, Member> members = new HashMap<>();
	private MenuDao dao = new MenuDao();

	public List<Menu> getAllMenus() {
		return dao.selectAllMenus();
	}

}
