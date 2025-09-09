package com.kh.example.inherit;

public class CircleController {

	private Circle c = new Circle();

	
	private int x;
	private int y;
	private int radius;

	public String calcArea(int x, int y, int radius) {

		c.setX(x);
		c.setY(y);;
		this.radius = radius;
		double a1 = Math.PI * radius * radius;
		return c.toString() + "/" + a1;

	}

	
	
	
	public String calcCircum(int x, int y, int radius) {

		this.x = x;
		this.y = y;
		c.setRadius(radius);
		double b1 = Math.PI * radius * 2;
		return x + "," + y + "," + radius + "/" + b1;

	}
}
