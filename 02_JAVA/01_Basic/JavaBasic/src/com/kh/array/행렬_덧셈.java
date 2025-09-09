package com.kh.array;

import java.util.Scanner;

public class 행렬_덧셈 {

	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);

		int n, m;

		int[][] arr1 = null;
		int[][] arr2 = null;

		System.out.print("몇줄을 생성하시겠습니까? : ");
		n = sc.nextInt();
		System.out.println();
		System.out.print("각 줄마다 몇개의 정수를 생성하시곘습니까? : ");
		m = sc.nextInt();

		System.out.println();

		for (int i = 0; i < n; i++) {

			for (int j = 0; j < m; j++) {

				arr1 = new int[n][m];
				arr2 = new int[n][m];

			}
		}

		System.out.println("행렬A에 넣을 정수 입력 : ");
		for (int a = 0; a < n; a++) {
			for (int b = 0; b < m; b++) {
				arr1[a][b] = sc.nextInt();
			}

		}

		System.out.println("행렬B에 넣을 정수 입력 : ");
		for (int x = 0; x < n; x++) {
			for (int y = 0; y < m; y++) {
				arr2[x][y] = sc.nextInt();
			}

		}
		System.out.println();

		System.out.println("두 행렬의 덧셈 출력 :");
		for (int q = 0; q < n; q++) {
			for (int w = 0; w < m; w++) {
				System.out.print(arr1[q][w] + arr2[q][w] + " ");

			}
			System.out.println();
		}
		sc.close();
	}

}
