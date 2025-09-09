package Service;

import java.sql.Connection;

import java.util.List;

import DAO.MenuDao;
import VO.Menu;

import static JDBC연결.DBUtil.getConnection;

public class MenuService {

	Connection conn = getConnection();

	private MenuDao dao = new MenuDao();

	// MenuDAO의 selectAllMenus를 호출하여 연결 객체를 전달한다.
	public List<Menu> getAllMenus() {
		return dao.selectAllMenus(conn);
	}

}
