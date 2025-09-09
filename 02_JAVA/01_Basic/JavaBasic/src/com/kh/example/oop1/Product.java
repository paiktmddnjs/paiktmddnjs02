package com.kh.example.oop1;

public class Product {

	String pName;
	int price;
	String brand;

	public Product() {
		System.out.println("기본생성자 호출됨!");

	}

	public Product(String pName, int price, String brand) {
		super();
		this.pName = pName;
		this.price = price;
		this.brand = brand;
	}

	public String getpName() {
		return pName;
	}

	public void setpName(String pName) {
		this.pName = pName;
	}

	public int getprice() {
		return price;
	}

	public void setprice(int price) {
		this.price = price;
	}

	public String getBrand() {
		return brand;
	}

	public void setBrand(String brand) {
		this.brand = brand;
	}

	public void information() {

		System.out.print(pName + price + brand);

	}

}
