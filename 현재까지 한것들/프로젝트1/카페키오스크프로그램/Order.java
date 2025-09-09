package 카페키오스크프로그램;

import java.time.LocalDateTime;
import java.util.*;

public class Order {
	private int orderId;
	private List<CartItem> items;
	private int totalPrice;
	private LocalDateTime orderTime;

	public Order(int orderId, List<CartItem> items, int totalPrice, LocalDateTime orderTime) {
		super();
		this.orderId = orderId;
		this.items = items;
		this.totalPrice = totalPrice;
		this.orderTime = orderTime;
	}

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}

	public List<CartItem> getItems() {
		return items;
	}

	public void setItems(List<CartItem> items) {
		this.items = items;
	}

	public int getTotalPrice() {
		return totalPrice;
	}

	public void setTotalPrice(int totalPrice) {
		this.totalPrice = totalPrice;
	}

	public LocalDateTime getOrderTime() {
		return orderTime;
	}

	public void setOrderTime(LocalDateTime orderTime) {
		this.orderTime = orderTime;
	}

}