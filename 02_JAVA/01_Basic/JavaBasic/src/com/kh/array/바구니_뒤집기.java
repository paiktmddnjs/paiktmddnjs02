package com.kh.array;

import java.util.Scanner;

public class 바구니_뒤집기 {

	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);

		int basketCount, m;
		int first, last, k;

		System.out.println("바구니의 개수 ? : ");

		basketCount = sc.nextInt();

		System.out.println("몇갸의 공을 넣을것인가? : ");
		m = sc.nextInt();

		int[] baskets = new int[basketCount];

		for (int i = 1; i <= basketCount; i++) {

			baskets[i - 1] = 0;

		}

		for (int p = 0; p < m; p++) {

			System.out.print("몇번부터 몇번까지 어떤 공을 넣을것인가 ?? : ");
			first = sc.nextInt();
			last = sc.nextInt();
			k = sc.nextInt();

			for (int j = first; j <= last; j++) {

				baskets[j - 1] = k;
			}
		}

		for (int num : baskets) {

			System.out.print(num + " ");

		}
		sc.close();
	}

}
