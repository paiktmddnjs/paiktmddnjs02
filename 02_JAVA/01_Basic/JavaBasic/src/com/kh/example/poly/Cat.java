package com.kh.example.poly;

public class Cat extends Animal {

	private String color;

	public Cat() {

	}

	public Cat(String name, int age, String color) {

		super(name, age);
		this.color = color;
	}

	public String getColor() {
		return color;
	}

	public void setColor(String color) {
		this.color = color;
	}
	
	public void speak() {
		
		System.out.println("야옹!!");
	}
	

	public void Catspeak() {
		System.out.println("이 고양이의 색상은" +  color + "입니다.");
	}

	public void Catspeak(Animal animal) {
		if (animal instanceof Cat) {

			((Cat) animal).Catspeak();
		}
	}
}
