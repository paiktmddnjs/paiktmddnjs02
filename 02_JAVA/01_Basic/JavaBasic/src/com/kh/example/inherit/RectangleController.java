package com.kh.example.inherit;

public class RectangleController {

	Rectangle r = new Rectangle();
	private int x;
	private int y;
	private int height;
	private int width;

	public String calcArea(int x, int y, int height, int width) {

		r.setX(x);
		r.setY(y);
		r.setWidth(width);
		r.setHeight(height);
		int area2 = width * height;
		return x + "," + y + "," + height + "," + width + " / " + area2;

	}
	
	
	public String calcPerimeter(int x, int y, int height, int width) {
		
		r.setX(x);
		r.setY(y);
		this.height = height;
		this.width = width;
		int area3 = 2 * (width + height);
		
		return x + "," + y + "," + height + "," + width + " / " + area3 ;
		
		
	}
}
