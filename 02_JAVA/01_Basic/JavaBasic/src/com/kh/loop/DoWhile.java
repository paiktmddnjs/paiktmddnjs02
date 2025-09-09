package com.kh.loop;

import java.util.Scanner;

public class DoWhile {

	/*
	 * do-while문
	 * 
	 * do { 실행할 코드 } while(조건식);
	 * 
	 * 처음에 무조건 실행코드 한번 실행되고 조건문을 검사
	 * 
	 * 기존의 for/while은 처음 수행될떄 조건검사 후 true일 경우에만 반복코드를 실행함. 하지만 do-while은 첫 실행은 조건검사를
	 * 하지 않고 무조건 실행.
	 * 
	 */
	public static void main(String[] args) {

		
		// 사용자가 입력한 수를 계속해서 더하는 프로그램 작성
		// 단. 사용자가 0을 입력하면 종료

		/*----------------------------------------------------
		 * Scanner sc = new Scanner(System.in);
		 * 
		 * int sum = 0; int n;
		 * 
		 * do { System.out.print("입력할 수 : "); n = sc.nextInt();
		 * 
		 * sum += n; } while (n != 0); System.out.println("sum : " + sum);
		 */

		
		/*-------------------------------------------------------
		 * int i = 1;
		 * 
		 * while(i <= 100) { if(!(i % 7 == 0 && i % 2 == 1)) { i++; continue; }
		 * 
		 * System.out.print(i + " "); i++; }
		 * 
		 */

		/*------------------------------------------------------------------
		 * Scanner sc = new Scanner(System.in);
		 * 
		 * int num; int sum = 0;
		 * 
		 * do {
		 * 
		 * System.out.print("숫자 입력 : "); num = sc.nextInt();
		 * 
		 * sum += num;
		 * 
		 * if (num < 0) { sum -= num; }
		 * 
		 * } while (num > 0);
		 * 
		 * System.out.printf("총합 : %d", sum);
		 * 
		 * sc.close();
		 */

		/*----------------------------------------------------------------------------
		 * 
		 * Scanner sc = new Scanner(System.in); int i = 1; int num; int square = 0; do {
		 * 
		 * System.out.print("숫자 입력 : "); num = sc.nextInt();
		 * 
		 * if(num % 2 == 0) { square = num*num; }
		 * 
		 * }while(!(num % 2 == 0));
		 * 
		 * System.out.printf("짝수 %d의 제곱은 %d입니다." , num, square);
		 */
		
		/*--------------------------------------------------------------------------
		Scanner sc = new Scanner(System.in);
		int num;

		System.out.print("정수 입력 : ");
		num = sc.nextInt();
		System.out.println();

		for (int i = 1; i <= num; i++) {
			for (int j = 1; j <= i; j++) {
				System.out.print("*");

			}

			System.out.println("");

		}
		*/
		
		
		
		
		

	}

}
