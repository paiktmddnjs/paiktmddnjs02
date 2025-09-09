package com.kh.pracice.controll;

import java.util.Scanner;

public class Practice03 {

	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);

		int age, cost = 0;
		String grade;
		char day;

		System.out.println("나이를 입력하세요 : ");
		age = sc.nextInt();

		System.out.println("요일을 입력하세요 : ");
		day = sc.next().charAt(0);

		switch (day) {
		case '토':
		case '일': {

			if (age >= 19) {
				cost = 10000;
				grade = "성인";

			} else if (age >= 13) {
				cost = 7000;
				grade = "청소년";

			} else {
				cost = 5000;
				grade = "어린이";

			}
			System.out.print(grade + " 요금입니다! ");
			System.out.println("(주말 할인 적용)");
			System.out.println("최종 요금은 " + cost + "원입니다!");

			cost *= 0.8;
			break;
		}

		case '월':
		case '화':
		case '수':
		case '목':
		case '금': {

			if (age >= 19) {
				cost = 10000;
				grade = "성인";

			} else if (age >= 13) {
				cost = 7000;
				grade = "청소년";

			} else {
				cost = 5000;
				grade = "어린이";

			}
			System.out.println(grade + " 요금입니다! ");
			System.out.println("최종 요금은 " + cost + "원입니다!");
			break;
		}

		default: {
			System.out.println("옭지 않은 형식입니다!");
		}

		}

	}
}
