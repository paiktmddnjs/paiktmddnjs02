package com.kh.api;

public class StringAPI {

	public void method02() {

		String str1 = new String("hello");
		String str2 = new String("hello");

		System.out.println(str1);
		System.out.println(str2);

// String 클래스에 toString메소두눈 이미 오버라이딩 되어있음
// 그래서 참조변수 출력시 Object의 toString형삭(타입@주소16진수)이 아니라 String의 저장된 문자열이 반환됨.

		System.out.println("str1 == str2");

		System.out.println(str1.equals(str2));
//String 클래스에서 equals메서드도 이미 오버라이딩 되어있음(주소값 비교가 아니라 문자열 값을 비교하도록)

		System.out.println(str1.hashCode());
		System.out.println(str2.hashCode());
		// String클래스에서 hashCode메서드도 이미 오버라이딩 되어있음(즈소값이 아닌 문자열을 가지고 헤시값을 만들도록)
	
		
		//System.identityHashCode(참조변수)
		//해당 참조변수의 메모리값을 기반으로 한 해시값을 반환
		System.out.println(System.identityHashCode(str1));
		System.out.println(System.identityHashCode(str2));
			
		System.out.println("---------------------------------------------------------------"); 
		
		//2. 문자열을 리터럴값으로 생성
		String str3 = "hello";
		String str4 = "hello";
		
		System.out.println(str3 == str4);

	}
}
