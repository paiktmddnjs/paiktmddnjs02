package JDBC연결;

import java.sql.SQLException;
import java.util.List;
import java.util.Scanner;

import 카페키오스크프로그램.Cart;
import 카페키오스크프로그램.CartItem;
import 카페키오스크프로그램.Menu;
import 카페키오스크프로그램.Member;

public class Controller {

	private MenuService menuService = new MenuService(); // 메뉴 관련 서비스
	private MemberService memberService = new MemberService(); // 회원 관련 서비스
	private Scanner sc = new Scanner(System.in);
	private Cart cart = new Cart();

	private Member currentMember = null; // 현재 로그인한 회원

	public void start() {
		while (true) {
			System.out.println("\n=== 카페 키오스크 ===");
			System.out.println("1. 회원 로그인/등록");
			System.out.println("2. 메뉴 보기");
			System.out.println("3. 장바구니 보기");
			System.out.println("4. 총 결제 금액 보기");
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
			case 4:
				showTotal();
				break;
			case 5:
				checkout();
				break;
			case 6:
				System.out.println("프로그램 종료");
				return;
			default:
				System.out.println("잘못된 입력입니다.");
			}
		}
	}

	private void memberLogin() {
		System.out.print("전화번호 입력 (회원 로그인/등록): ");
		String phone = sc.nextLine();

		try {
			currentMember = memberService.getOrCreateMember(phone);
		} catch (SQLException e) {
			
			e.printStackTrace();
		}
		System.out.println("환영합니다! 현재 도장 개수: " + currentMember.getStampCount() + ", 쿠폰 보유: "
				+ (currentMember.hasCoupon() ? "있음" : "없음"));
	}

	private void showMenus() {
		if (currentMember == null) {
			System.out.println("회원 로그인이 필요합니다. 메뉴를 보기 전에 1번을 선택해주세요.");
			return;
		}

		List<Menu> menus = menuService.getAllMenus();
		System.out.println("\n--- 메뉴 목록 ---");
		for (Menu m : menus) {
			System.out.printf("%d. %s (%s) - %d원\n", m.getId(), m.getName(), m.getCategory(), m.getPrice());
		}

		System.out.print("주문할 메뉴 번호 입력 (0: 취소): ");
		int menuId = Integer.parseInt(sc.nextLine());
		if (menuId == 0)
			return;

		Menu selected = null;
		for (Menu m : menus) {
			if (m.getId() == menuId) {
				selected = m;
				break;
			}
		}

		if (selected == null) {
			System.out.println("해당 번호의 메뉴가 없습니다.");
			return;
		}

		System.out.print("수량 입력: ");
		int quantity = Integer.parseInt(sc.nextLine());

		cart.addItem(selected, quantity);
		System.out.println(selected.getName() + " x " + quantity + " 담았습니다.");
	}

	private void showCart() {
		if (cart.isEmpty()) {
			System.out.println("장바구니가 비어 있습니다.");
			return;
		}

		List<CartItem> items = cart.getItems();

		System.out.println("\n--- 장바구니 목록 ---");
		for (int i = 0; i < items.size(); i++) {
			CartItem item = items.get(i);
			System.out.printf("%d. %s x %d = %,d원\n", i + 1, item.getMenu().getName(), item.getQuantity(),
					item.getTotalPrice());
		}
		System.out.printf("총 금액: %,d원\n", cart.getTotalPrice());

		System.out.print("\n삭제할 항목 번호 입력 (0: 취소): ");
		int input = Integer.parseInt(sc.nextLine());

		if (input == 0) {
			System.out.println("삭제 취소");
			return;
		}

		if (input < 1 || input > items.size()) {
			System.out.println("잘못된 번호입니다.");
			return;
		}

		CartItem removed = items.get(input - 1);
		cart.removeItem(input - 1);
		System.out.printf("[%s] 삭제되었습니다.\n", removed.getMenu().getName());
	}

	private void showTotal() {
		if (cart.isEmpty()) {
			System.out.println("장바구니가 비어 있습니다.");
			return;
		}
		System.out.println("총 결제 금액: " + cart.getTotalPrice() + "원");
	}

	private void checkout() {
		if (currentMember == null) {
			System.out.println("회원 로그인이 필요합니다.");
			return;
		}

		if (cart.isEmpty()) {
			System.out.println("장바구니가 비어 있습니다.");
			return;
		}

		int total = cart.getTotalPrice();

		if (currentMember.hasCoupon()) {
			System.out.print("쿠폰을 사용하시겠습니까? (y/n): ");
			String answer = sc.nextLine();

			if (answer.equalsIgnoreCase("y")) {
				boolean used = false;
				try {
					used = memberService.useCoupon(currentMember.getPhoneNumber());
				} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
				if (used) {
					total = 0;
				}
			}
		}

		System.out.println("결제 금액: " + total + "원");
		System.out.println("결제 완료! 감사합니다.");

		try {
			memberService.stampMember(currentMember.getPhoneNumber());
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		// 새 도장 개수, 쿠폰 여부 다시 불러오기 (DB 반영 위해)
		try {
			currentMember = memberService.getOrCreateMember(currentMember.getPhoneNumber());
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		System.out.println(
				"도장 개수: " + currentMember.getStampCount() + ", 쿠폰 보유: " + (currentMember.hasCoupon() ? "있음" : "없음"));

		cart.clearCart();
	}
}
