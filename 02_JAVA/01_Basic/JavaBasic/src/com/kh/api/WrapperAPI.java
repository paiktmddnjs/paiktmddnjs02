package com.kh.api;

public class WrapperAPI {
	
/*
 * 
 * Wrapper 클래스
 * -> 기본 자료형을 객체로 포장해줄 수 있는 클래스.
 * 
 * boolean(Boolean)
 * char(Character)
 * bytr(Bytr)
 * . . .
 * 
 * -> 원시타입을 객체로 표현해야할 경우
 * 	- 메서드의 매개변수로 전달해야할때
 *  - 원시타입에도 다영성을 적용하고 싶을떄
 *  
 * 
 */
	public void method() {
		//Boxing :  기본 자료형 -> Wrapper클래스 자료형
		int num1 = 10;
		int num2 = 20;
		
		System.out.println(num1 == num2);
		// 1. 객체생성구문 통해서 클래스타입으로 변경
		Integer i1 = new Integer(num1);

		
		//2. 객체생성하지 않고 곧바로 대입(AutoBoxing)
		Integer i2 = num2; // new Integer(num2)
		
		System.out.println(i1.equals(i2));
		System.out.println(i1.equals(10));
		
		
		//문자열을 Integer타입으로 변환하고 싶을 떄 -> 객체생성을 통해서 가능
		Integer i3 = Integer.parseInt("13");
		
		//Unboxing : Wrapper클래스 자료형 -> 기본자료형
		//1
	}

	
	
	
	
}
