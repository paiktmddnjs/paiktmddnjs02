package 카페키오스크프로그램;

import java.sql.SQLException;
import java.util.Scanner;

import JDBC연결.MemberController;


public class ViewMenu {

	private MemberController mc = new MemberController();// 메뉴 관련 서비스
	private Scanner sc = new Scanner(System.in);

	// 현재 로그인한 회원

	public void start() {
		while (true) {
			System.out.println("\n=== 카페 키오스크 ===");
			System.out.println("1. 회원 로그인/등록");
			System.out.println("2. 메뉴 보기");
			System.out.println("3. 장바구니 보기");
			System.out.println("4. ");
			System.out.println("5. 결제하기");
			System.out.println("6. 종료");
			System.out.print("선택 > ");

			int choice = Integer.parseInt(sc.nextLine());

			switch (choice) {
			case 1:
				memberLogin();
				break;
			case 2:
				showMenus();
				break;
			case 3:
				showCart();
				break;
			case 5:
				checkout();
				break;
			case 6:
				System.out.println("프로그램 종료");
				return;
			default:
				System.out.println("잘못된 입력입니다.");
				continue;
			}
		}
	}

	private void memberLogin() {
		System.out.print("전화번호 입력 (회원 로그인/등록): ");
		String phone = sc.nextLine();

		try {
			mc.memberLogin(phone);
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	private void showMenus() {

		mc.showMenus();
	}

	private void showCart() {
		mc.showCart();
	}

	private void checkout() {
		mc.checkout();
	}
}