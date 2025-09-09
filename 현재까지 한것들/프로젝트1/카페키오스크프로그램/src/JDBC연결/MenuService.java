package JDBC연결;

import java.util.HashMap;
import java.util.List;

import JDBC연결.MenuDao;
import 카페키오스크프로그램.Member;
import 카페키오스크프로그램.Menu;

public class MenuService {
	private HashMap<String, Member> members = new HashMap<>();
	private MenuDao dao = new MenuDao();

	public List<Menu> getAllMenus() {
		return dao.selectAllMenus();
	}
	
	
}
