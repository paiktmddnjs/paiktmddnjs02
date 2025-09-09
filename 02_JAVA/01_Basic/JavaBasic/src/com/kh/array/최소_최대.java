package com.kh.array;

import java.util.Scanner;

public class 최소_최대 {

	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);

		System.out.print("정수의 개수를 입력하시오. : ");

		int numCount = sc.nextInt();

		int[] numArr = new int[numCount];

		System.out.println("정수를 입력하시오. : ");

		for (int i = 0; i < numArr.length; i++) {

			numArr[i] = sc.nextInt();

		}
		
		// 최솟값 최댓닶 확인
		
		int min = numArr[0];
		int max = numArr[0];

		for (int num : numArr) {

			if (num < min) {

				min = num;
			}

			if (num > max) {

				max = num;
			}
		}

		System.out.printf("최솟닶 : %d ", min);
		System.out.printf("최댓값 : %d", max);
	}

}
