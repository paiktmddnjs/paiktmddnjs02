package com.kh.array;

import java.util.Scanner;

public class Array2DTest {

	public static void main(String[] args) {

		// 사용자에게 행과 열을 입력받아
		// 해당 행과열의 빙고판을 만들어라.
		// 다음 행과 열의 들어갈 문자를 각각 모두 입력받아 저장한 뒤.
		// 출력해라.

		/*
		 * 행 : 2 열 : 3
		 * 
		 * 1행1열 : 바나나 1행2열 : 배
		 * 
		 * . . .
		 * 
		 * 2행3열 : 귤
		 * 
		 */
		Scanner sc = new Scanner(System.in);
		String fruit;
		String[][] arr2D;

		System.out.print("행을 입력해라 : ");
		int n = sc.nextInt();

		System.out.print("열을 입력해라 : ");
		int m = sc.nextInt();


		arr2D = new String[n][m];

		System.out.println("각각 빙고판에 들어갈 것들을 입력하시오 : ");

		for (int i = 0; i < n; i++) {

			for (int j = 0; j < m; j++) {
				fruit = sc.next();
				arr2D[i][j] = fruit;
			}
		}

		System.out.println("======빙고판 출력=====");

		for (int i = 0; i < arr2D.length; i++) {
			for (int j = 0; j < arr2D[i].length; j++) {
				System.out.printf("%d행%d열 : %s ", i, j, arr2D[i][j]);
			}
			System.out.println();
		}

	
		
		//사용자에게 좌석의 행과 열을 입력받아 2차원 배열을 생성
		// 각 좌석에 들어갈 관객의 이름을 입력받아 저장한뒤
		// 모두 입력받았으면 좌석표를 출력
		// 
		// ex)
		//행(줄)의 수:
		// 열(좌석)의 수:
		// 1행 1열 : 철수~
		// 1행 2열 : 민수~
		// 1행 3열 : 상수~
		// . . .
		// "=======좌석표======="
		// 철수 민수 상수.....
		
		
		
		
		
		
		
	}

}
