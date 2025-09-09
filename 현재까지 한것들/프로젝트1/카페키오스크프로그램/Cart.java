package 카페키오스크프로그램;

import java.util.*;

public class Cart {
	private List<CartItem> items = new ArrayList<>();

	public void addItem(Menu menu, int quantity) {
		if (quantity <= 0) {
			System.out.println("수량은 1 이상이어야 합니다.");
			return;
		}

		for (CartItem item : items) {
			if (item.getMenu().getId() == menu.getId()) {
				// 이미 존재하면 수량 증가
				int newQty = item.getQuantity() + quantity;
				item.setQuantity(newQty);
				return;
			}
		}

		// 없으면 새 항목 추가
		CartItem newItem = new CartItem(menu, quantity);
		items.add(newItem);
	}

	public void removeItem(int index) {
		if (index < 0 || index >= items.size()) {
			System.out.println("잘못된 항목 번호입니다.");
			return;
		}
		items.remove(index);
	}

	public void changeQuantity(int index, int quantity) {
		if (index < 0 || index >= items.size()) {
			System.out.println("잘못된 항목 번호입니다.");
			return;
		}
		if (quantity <= 0) {
			System.out.println("수량은 1 이상이어야 합니다.");
			return;
		}
		CartItem item = items.get(index);
		item.setQuantity(quantity);
	}

	public int getTotalPrice() {
		int total = 0;
		for (CartItem item : items) {
			total += item.getMenu().getPrice() * item.getQuantity();
		}
		return total;
	}

	public void displayCart() {
		if (items.isEmpty()) {
			System.out.println("장바구니가 비어 있습니다.");
			return;
		}

		System.out.println("===== 장바구니 목록 =====");
		int index = 1;
		for (CartItem item : items) {
			Menu menu = item.getMenu();
			int quantity = item.getQuantity();
			int price = menu.getPrice() * quantity;
			System.out.printf("%d. %s - %d개 - %,d원\n", index++, menu.getName(), quantity, price);
		}
		System.out.printf("총 합계: %,d원\n", getTotalPrice());
	}

	public void clearCart() {
		items.clear();
	}

	public boolean isEmpty() {
		return items.isEmpty();
	}

	public List<CartItem> getItems() {
		return items;
	}
}
