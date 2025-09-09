package com.kh.basic;

public class Output {

	public static void main(String[] args) {
		
		//print() -> 일반적인 출력문으로 ()안에 있는 문자열(String) 화면에 출력함
		System.out.println("안녕하세요.");
		System.out.println("안녕하세요.");

		//println() -> 개행문자를 포함한 출력문
	
		//문자열 포멧을 이용한 출력문
		//System.out.printf(문자열포멧, 값1,값2,값3...)
		String name = "최지원";
		int age = 17;
		System.out.println("저는" + name + "이고 나이는 " + age + "살 입니다.");
		System.out.printf("저 %s이고 나이는 %d살 입니다","최지원", 17);
		/*
		 * 포멧안에서 쓸수 있는 키워드
		 * %d : 정수
		 * %c : 문자(char 한글자)
		 * %s : 문자열
		 * %f : 실수
		 */
	}

}
