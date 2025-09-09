package com.kh.array;

import java.util.Scanner;

public class 과제_안_내신_분 {

	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);

		int studentNo;

		boolean[] studentArr = new boolean[30];

		System.out.println("과제를 완료한 학생 번호를 입력하시오! : ");

		for (int i = 0; i < 28; i++) {
			studentNo = sc.nextInt();

			studentArr[studentNo - 1] = true;
		}

		System.out.println("과제를 내지 않은 학생은? : ");

		for (int i = 0; i < 30; i++) {

			if (studentArr[i] == false) {

				System.out.println(i+1);
			}

		}

	}
}
