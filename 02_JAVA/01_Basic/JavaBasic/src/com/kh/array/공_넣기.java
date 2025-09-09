package com.kh.array;

import java.util.Scanner;

public class 공_넣기 {

	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);

		int basketCount, ballCount;
		int first, last, ballNum;

		int[] baskets; 

		System.out.print("바구니의 개수와 공의 개수를 입력하시오 : ");

		basketCount = sc.nextInt();
		ballCount = sc.nextInt();
		
		baskets = new int[ballCount];
		
		System.out.print("몇번 바구니부터 몇번 바구니까니 어떤 공을 넣을것인가? : ");

		for (int a = 0; a < ballCount; a++) {
			first = sc.nextInt();
			last = sc.nextInt();
			ballNum = sc.nextInt();

			for (int x = first - 1; x <= last - 1; x++) {
				baskets[x] = ballNum;
			}
		}

		for (int b : baskets) {
	
			System.out.print(b + " ");
			
		}

		sc.close();

	}

}
