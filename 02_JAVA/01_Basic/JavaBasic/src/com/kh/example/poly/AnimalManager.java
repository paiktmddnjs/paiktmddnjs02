package com.kh.example.poly;

public class AnimalManager {

	public static void main(String[] args) {

		Animal[] animals = new Animal[2];

		animals[0] = new Dog("또리", 6, "진돗개");
		animals[1] = new Cat("루리", 7, "블루");

	
		
		 for (Animal animal : animals) {
	            animal.speak();  // 다형성: Dog와 Cat의 오버라이드된 speak() 호출

	            // 다운캐스팅으로 각각의 클래스 메서드 호출
	            if (animal instanceof Dog) {
	                ((Dog) animal).Dogspeak();  //  Dog의 전용 메서드
	            } else if (animal instanceof Cat) {
	                ((Cat) animal).Catspeak();  // Cat의 전용 메서드
	            }
		}
	}
}
