package com.kh.array;

import java.util.Scanner;

public class 색종이 {

	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);

		int count;
		int area = 0;
		boolean arr[][] = new boolean[100][100];

		System.out.print("색종이 개수 : ");

		count = sc.nextInt();
		int a = 0;
		int b = 0;

		System.out.println("시작점 좌표를 입력 : ");

		for (int i = 0; i < count; i++) {

			a = sc.nextInt();
			b = sc.nextInt();

			for (int x = a; x < a + 10; x++)
				for (int y = b; y < b + 10; y++) {

					arr[x][y] = true;

				}

		}

		for (int i = 0; i < 100; i++) {
			for (int j = 0; j < 100; j++) {
				if (arr[i][j]) {
					area++;
				}
			}
		}
		System.out.println("검은 부분의 넓이 : " + area);
		sc.close();
	}

}
