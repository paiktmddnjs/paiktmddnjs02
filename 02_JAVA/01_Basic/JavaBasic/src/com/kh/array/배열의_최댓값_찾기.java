package com.kh.array;

import java.util.Scanner;

public class 배열의_최댓값_찾기 {

	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);

		int n, m;

		System.out.print("몇줄을 생성하시겠습니까? : ");
		n = sc.nextInt();
		System.out.println();
		System.out.print("각 줄마다 몇개의 정수를 생성하시곘습니까? : ");
		m = sc.nextInt();
		int[][] arr = new int[n][m];

		System.out.println("행렬에 넣을 정수 입력 : ");
		for (int a = 0; a < n; a++) {
			for (int b = 0; b < m; b++) {
				arr[a][b] = sc.nextInt();
			}

		}
		int max = arr[0][0];
		for (int i = 0; i < n; i++) {

			for (int j = 0; j < m; j++) {

				if (arr[i][j] > max) {
					max = arr[i][j];

				}

			}
		}
		System.out.printf("최댓값 : %d ", max);
		for (int i = 0; i < n; i++) {
			for (int j = 0; j < m; j++) {
				if (arr[i][j] == max) {
					System.out.printf("위치 : [%d, %d]\n", i + 1, j + 1);
				}
			}
		}

		sc.close(); // 스캐너 닫기 (메모리 누수 방지)
	}
}