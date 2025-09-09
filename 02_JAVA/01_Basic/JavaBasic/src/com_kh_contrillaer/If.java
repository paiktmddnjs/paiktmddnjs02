package com_kh_contrillaer;

import java.util.Scanner;

public class If {

	
	/* 
	 * 기본적으으로 프로그램의 진행은 수차적으로 이루어진다.
	 
	 *
	 * 트정코드를 선택적으로 살행시키고 싶을 떄 -> 조건문
	 * 특정 코드르 반복해서 실행시키고 싶을떄 -> 반복문
	 * 
	 * *조건문
	 * "조건식"을 통해 true 또는 false를 판단하고 true일 경우 그에 해당하는 코드를 실행
	 */
	public static void main(String[] args) {
		
		Scanner sc = new Scanner(System.in);

		/*
		 * if문을 단독으로 사용하는 겨우
		 * jf( 조건식) {
		 * ... 조건에 따하 실행할 구문
		 * }
		 * 
		 * 조건식 true ->> 중괄호 불럭안의 코드를 실행
		 * 조건식 false -> 중괄호 블럭안의 코드를 무시하고 넘어감.
		 * 
		 * 
		 */
		
		System.out.println("정수 입력 : ");
		int num = sc.nextInt();
		
		if(num > 0) {
			System.out.println("양수입니다.");
			
		}
		
	}

}
