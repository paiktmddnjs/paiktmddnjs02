package 카페키오스크프로그램;

public class CartItem {
	private Menu menu;
	private int quantity;


	public int getTotalPrice() {
		return menu.getPrice() * quantity;
	}

	public CartItem(Menu menu, int quantity) {
		super();
		this.menu = menu;
		this.quantity = quantity;
	}

	public Menu getMenu() {
		return menu;
	}

	public void setMenu(Menu menu) {
		this.menu = menu;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

}
