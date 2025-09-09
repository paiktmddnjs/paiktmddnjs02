package 카페키오스크프로그램;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Scanner;

public class KioskService {

	private MenuService menuService = new MenuService();
	private Cart cart = new Cart();
	private int orderCount = 1;

	public void showMainMenu() {
		Scanner sc = new Scanner(System.in);
		while (true) {
			System.out.println("====== 카페 키오스크 ======");
			System.out.println("1. 메뉴 주문");
			System.out.println("2. 장바구니 보기");
			System.out.println("3. 결제하기");
			System.out.println("4. 종료");
			System.out.print("선택하세요: ");

			int choice = sc.nextInt();
			sc.nextLine(); // 개행 제거

			switch (choice) {
			case 1:
				handleMenuSelection();
				break;
			case 2:
				handleCart();
				break;
			case 3:
				handleCheckout();
				break;
			case 4:
				System.out.println("이용해주셔서 감사합니다.");
				return; // 프로그램 종료
			default:
				System.out.println("잘못된 입력입니다. 다시 선택해주세요.");
			}

			System.out.println(); // 한 줄 띄우기
		}

	}

	public void handleMenuSelection() {
		Scanner sc = new Scanner(System.in);

		while (true) {
			System.out.println("====== 메뉴 카테고리 ======");
			System.out.println("1. 커피");
			System.out.println("2. 음료");
			System.out.println("3. 디저트");
			System.out.println("4. 뒤로가기");
			System.out.print("카테고리 선택: ");

			int categoryChoice = sc.nextInt();
			sc.nextLine(); // 개행 제거

			String category = null;

			switch (categoryChoice) {
			case 1:
				category = "커피";
				break;
			case 2:
				category = "음료";
				break;
			case 3:
				category = "디저트";
				break;
			case 4:
				return; // 뒤로가기 (메인 메뉴로)
			default:
				System.out.println("잘못된 입력입니다. 다시 선택하세요.");
				continue;
			}

			// 선택한 카테고리 메뉴 보여주기
			List<Menu> menuList = menuService.getMenuByCategory(category);
			if (menuList.isEmpty()) {
				System.out.println("해당 카테고리 메뉴가 없습니다.");
				continue;
			}

			System.out.println("---- " + category + " 메뉴 ----");
			for (Menu m : menuList) {
				System.out.printf("%d. %s - %,d원\n", m.getId(), m.getName(), m.getPrice());
			}
			System.out.println("0. 뒤로가기");
			System.out.print("주문할 메뉴 번호 선택: ");

			int menuId = sc.nextInt();
			sc.nextLine();

			if (menuId == 0) {
				continue; // 다시 카테고리 선택으로
			}

			Menu selectedMenu = menuService.getMenuById(menuId);
			if (selectedMenu == null || !selectedMenu.getCategory().equals(category)) {
				System.out.println("올바른 메뉴 번호를 선택하세요.");
				continue;
			}

			System.out.print("수량 입력: ");
			int quantity = sc.nextInt();
			sc.nextLine();

			if (quantity <= 0) {
				System.out.println("수량은 1 이상이어야 합니다.");
				continue;
			}

			cart.addItem(selectedMenu, quantity);
			System.out.println(selectedMenu.getName() + " " + quantity + "개 장바구니에 담겼습니다.");
			System.out.println();
		}

	}

	public void handleCart() {
		Scanner sc = new Scanner(System.in);

		while (true) {
			if (cart.isEmpty()) {
				System.out.println("장바구니가 비어 있습니다.");
				return;
			}

			System.out.println("====== 장바구니 ======");
			cart.displayCart(); // 장바구니 항목 출력

			System.out.println("1. 수량 변경");
			System.out.println("2. 항목 삭제");
			System.out.println("3. 뒤로가기");
			System.out.print("선택: ");

			int choice = sc.nextInt();
			sc.nextLine(); // 개행 제거

			switch (choice) {
			case 1:
				System.out.print("수량 변경할 항목 번호 입력: ");
				int indexToChange = sc.nextInt() - 1;
				sc.nextLine();

				if (indexToChange < 0 || indexToChange >= cart.getItems().size()) {
					System.out.println("잘못된 항목 번호입니다.");
					break;
				}

				System.out.print("새로운 수량 입력: ");
				int newQty = sc.nextInt();
				sc.nextLine();

				if (newQty <= 0) {
					System.out.println("수량은 1 이상이어야 합니다.");
					break;
				}

				cart.changeQuantity(indexToChange, newQty);
				System.out.println("수량이 변경되었습니다.");
				break;

			case 2:
				System.out.print("삭제할 항목 번호 입력: ");
				int indexToRemove = sc.nextInt() - 1;
				sc.nextLine();

				if (indexToRemove < 0 || indexToRemove >= cart.getItems().size()) {
					System.out.println("잘못된 항목 번호입니다.");
					break;
				}

				cart.removeItem(indexToRemove);
				System.out.println("항목이 삭제되었습니다.");
				break;

			case 3:
				return; // 뒤로가기(메인 메뉴로)
			default:
				System.out.println("잘못된 입력입니다.");
			}

			System.out.println();
		}
	}

	public void handleCheckout() {
		Scanner sc = new Scanner(System.in);

		if (cart.isEmpty()) {
			System.out.println("장바구니가 비어 있습니다. 먼저 메뉴를 주문하세요.");
			return;
		}

		System.out.println("====== 주문 내역 확인 ======");
		cart.displayCart();
		System.out.printf("총 결제 금액: %,d원\n", cart.getTotalPrice());

		System.out.print("결제하시겠습니까? (Y/N): ");
		String input = sc.nextLine().trim().toUpperCase();

		if (!input.equals("Y")) {
			System.out.println("결제가 취소되었습니다.");
			return;
		}

		// 결제 방식 선택 (단순 시뮬레이션)
		System.out.println("결제 방법을 선택하세요:");
		System.out.println("1. 현금");
		System.out.println("2. 카드");
		System.out.print("선택: ");
		int payMethod = sc.nextInt();
		sc.nextLine();

		// 주문 생성 및 저장 (예: Order 객체 생성)
		Order order = new Order(orderCount++, cart.getItems(), cart.getTotalPrice(), LocalDateTime.now());
		// 실제 프로그램에서는 DB 저장, 파일 기록 등 추가 가능

		System.out.println("결제가 완료되었습니다. 감사합니다!");
		System.out.println("주문 번호: " + order.getOrderId());
		System.out.println("결제 방법: " + (payMethod == 1 ? "현금" : "카드"));

		// 장바구니 비우기
		cart.clearCart();
	}

}
