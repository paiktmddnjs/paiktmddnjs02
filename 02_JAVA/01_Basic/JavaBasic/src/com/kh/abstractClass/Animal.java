package com.kh.abstractClass;

public abstract class Animal {

	// 일반 메소드
	public void breathe() {
		
		System.out.println("숨을 쉽니다!");
	}

	
	// 추상 메소드
	public abstract void speak();

	public abstract void move();
}
