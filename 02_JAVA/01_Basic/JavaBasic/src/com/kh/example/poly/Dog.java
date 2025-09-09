package com.kh.example.poly;

public class Dog extends Animal {

	private String breed;

	Dog() {

		super();
	}

	Dog(String name, int age, String breed) {

		super(name, age);
		this.breed = breed;

	}

	public String getBreed() {
		return breed;
	}

	public void setBreed(String breed) {
		this.breed = breed;
	}

	public void speak() {

		System.out.println("멍멍!!");
	}

	public void Dogspeak() {
		System.out.println("이 개의 견종은" + breed + "입니다!");
	 }

	public void Dogspeak(Animal animal) {
		if (animal instanceof Dog) {

			((Dog) animal).Dogspeak();
		}

	}

}
