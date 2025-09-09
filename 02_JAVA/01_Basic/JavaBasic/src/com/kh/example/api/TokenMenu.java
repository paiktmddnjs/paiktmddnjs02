package com.kh.example.api;

import java.util.Scanner;

public class TokenMenu {

	Scanner sc = new Scanner(System.in);
	TokenController tc = new TokenController();

	public void mainMenu() {

		while (true) {
			System.out.println("1. 지정 문자열\r\n" + "2. 입력 문자열\r\n" + "9. 프로그램 끝내기\r\n" + "메뉴 번호 : ");

			int num = sc.nextInt();

			switch (num) {

			case 1:
				tokenMenu();
				System.out.println();
				break;

			case 2:
				inputMenu();
				System.out.println();
			case 9:

			}
		}

	}

	public void tokenMenu() {

		String str = "J a v a P r o g r a m ";

		System.out.printf("토큰 처리 전 글자 : %s\n", str);

		int count = str.length();
		System.out.printf("토큰 처리 전 개수 : %d\n", count);

		String after = tc.afterToken(str);
		System.out.printf("토큰 처리 후 글자 : %s\n", after);

		System.out.printf("토큰 처리 후 개수 : %d\n", after.length());
		String AllUpper = after.toUpperCase();
		System.out.printf("모두 대문자로 변환 : %s", AllUpper);
		System.out.println();
	}

	public void inputMenu() {

		System.out.println("문자열을 입력하세요 : ");
		String input = sc.next();
		String FirstUp = tc.firstCap(input);

		System.out.printf("첫 글자 대문자 : %s", FirstUp);
		System.out.print("찾을 문자 하나를 입력하세요 : ");
		char one = sc.next().charAt(0);
		System.out.println();
		int findCount = tc.findChar(input, one);
		System.out.printf("i 문자가 들어간 개수 : %d", findCount);

	}
}