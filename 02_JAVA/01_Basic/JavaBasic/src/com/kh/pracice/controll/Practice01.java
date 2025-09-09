package com.kh.pracice.controll;

import java.util.Scanner;

public class Practice01 {

	public static void main(String[] args) {

		int point;
		char grade = 'F';

		Scanner sc = new Scanner(System.in);

		System.out.println("점수를 입력하세요 : ");

		point = sc.nextInt();

		if (point >= 90 && point <= 100) {

			grade = 'A';
		} else if (point >= 80) {

			grade = 'B';
		} else if (point >= 70) {

			grade = 'C';
		}

		else if (point >= 60) {

			grade = 'D';
		}

		System.out.println("당신의 성적은 " + grade + "입니다.");
	}

}
