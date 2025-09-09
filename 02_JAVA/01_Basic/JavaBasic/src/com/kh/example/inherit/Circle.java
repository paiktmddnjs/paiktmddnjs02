package com.kh.example.inherit;

public class Circle extends Point {

	private int radius;


Circle(){
	
	super();
}


public Circle(int x, int y, int radius) {
	super(x, y);
	this.radius = radius;
}


public int getX() {
	return x;
}


public void setX(int x) {
	this.x = x;
}


public int getY() {
	return y;
}


public void setY(int y) {
	this.y = y;
}


public int getRadius() {
	return radius;
}


public void setRadius(int radius) {
	this.radius = radius;
}

public String toString() {
	
	return x + "," +  y + "," + radius;
	
	
}

}