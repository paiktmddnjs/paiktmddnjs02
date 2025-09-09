package com.kh.operator;

import java.util.Scanner;

public class Practice02 {

	
	/*
	 * 키보드로 정수 두개를 입력받아 두수의 합, 차, 곱, 나누기 값을 출력
	 * 
	 * [출력]
	 * 첫번쨰 정수 : (키보드입력)
	 * 두번쨰 정수 : (키보드입력)
	 * 
	 * 더하기 : n
	 * 빼기 : n
	 * 곱하기 : n
	 * 나누기 : n
	 * 나머지 : n
	 * 
	 */

	public static void main(String[] args) {

		
		int num1 , num2;
		Scanner sc = new Scanner(System.in);
		
		System.out.println("첫번쨰 정수 : ");
		num1 = sc.nextInt();
		
		System.out.println("두번쨰 정수 : ");
		num2 = sc.nextInt();
		
		System.out.printf("더하기 : %d\n", num1 + num2);
		System.out.printf("빼기 : %d\n", num1 - num2);
		System.out.printf("곱하기 : %d\n", num1 * num2);
		System.out.printf("나누기 : %d\n", num1 / num2);
		System.out.printf("나머지 : %d", num1 % num2);
	}

	
	
}
