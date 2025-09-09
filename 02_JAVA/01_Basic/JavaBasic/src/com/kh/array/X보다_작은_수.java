package com.kh.array;

import java.util.Scanner;

public class X보다_작은_수 {

	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);

		int num1, num2;
		int[] arrNum;

		System.out.print("정수의 개수를 입력하시오 : ");
		num1 = sc.nextInt();

		System.out.print("정할 정수를 입력하시오 : ");
		num2 = sc.nextInt();

		int[] nameNum = new int[num1];

		System.out.print("수열을 입력하시오 : ");

		for (int i = 0; i < nameNum.length; i++) {

			nameNum[i] = sc.nextInt();

		}

		for (int j = 0; j < nameNum.length; j++) {
			if (nameNum[j] < num2) {

				System.out.print(nameNum[j] + " ");
			}

		}
		sc.close();
	}

}
