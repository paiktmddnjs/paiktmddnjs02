package 카페키오스크프로그램;

import static JDBC연결.DBUtil.getConnection;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.*;

import JDBC연결.MenuDao;

public class MenuService {
	private List<Menu> menuList = new ArrayList<>();

	private MenuDao md = new MenuDao();

	public MenuService() {
		// 기본 메뉴 초기화 (DB가 없다면) menuList.add(new Menu(1, "아메리카노", "커피", 4000));
		// menuList.add(new Menu(2, "카페라떼", "커피", 4500)); menuList.add(new Menu(3,
		// "딸기라떼", "음료", 5500));
	}

	public List<Menu> getMenuByCategory(String category) {
		List<Menu> result = new ArrayList<>();
		for (Menu m : menuList) {
			if (m.getCategory().equals(category)) {
				result.add(m);
			}
		}
		return result;
	}

	public Menu getMenuById(int id) {

		for (Menu m : menuList) {
			if (m.getId() == id) {
				return m;
			}

		}
		return null;
	}

	public void displayAllMenus() {
		if (menuList.isEmpty()) {
			System.out.println("메뉴가 없습니다.");
			return;
		}

		System.out.println("===== 전체 메뉴 목록 =====");
		for (Menu menu : menuList) {
			System.out.printf("ID: %d, 이름: %s, 카테고리: %s, 가격: %,d원\n", menu.getId(), menu.getName(), menu.getCategory(),
					menu.getPrice());
		}
	}

}
