package 카페키오스크프로그램;

public class CartItem {
	private Menu menu;
	private int quantity;

	public CartItem(Menu menu, int quantity) {
		this.menu = menu;
		this.quantity = quantity;
	}

	public Menu getMenu() {
		return menu;
	}

	public int getQuantity() {
		return quantity;
	}

	public int getTotalPrice() {
		return menu.getPrice() * quantity;
	}

	@Override
	public String toString() {
		return String.format("%-15s %-8d %d 원", menu.getName(), quantity, getTotalPrice());
	}
}