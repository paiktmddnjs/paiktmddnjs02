package com.kh.example.oop4;

import java.util.Scanner;

public class ShapeMenu {

	private Shape s = new Shape();
	private Scanner sc = new Scanner(System.in);
	TriangleController tc = new TriangleController();
	SquareController scr = new SquareController();

	public void inputMenu() {
		int num = 0;
		while (true) {
			System.out.println("===== 도형 프로그램 ====");
			System.out.println("1. 삼각형");
			System.out.println("2. 사각형");
			System.out.println("9. 프로그램 종료");
			System.out.print("메뉴번호 : ");

			num = sc.nextInt();
			if (num != 1 && num != 2 && num != 9) {

				System.out.println("잘못된 번호입니다. 다시 입력하세요");
				System.out.println();
				continue;
			} else if (num == 9) {

				System.out.println("프로그램 종료");
				return;
			}

			if (num == 1) {

				System.out.println("1. 삼각형 면적");
				System.out.println("2. 삼각형 색칠");
				System.out.println("3. 삼각형 정보");
				System.out.println("4. 메인으로");
			} else if (num == 2) {
				System.out.println("1. 사각형 둘레");
				System.out.println("2. 사각형 넓이");
				System.out.println("3. 사각형 정보");
				System.out.println("4. 메인으로");

			}

			System.out.println("2번 메뉴번호 : ");
			int num2 = sc.nextInt();

			if (num == 1 && num2 == 1) {

				System.out.println("높이 : ");
				double a = sc.nextDouble();
				System.out.println("너비 : ");
				double b = sc.nextDouble();
				double i = tc.calcArea(a, b);
				System.out.print("삼각형 면적 : ");
				System.out.print(i);
				System.out.println();
			}

			else if (num == 1 && num2 == 2) {

				System.out.println("색깔 : ");
				String color = sc.next();
				String c = tc.paintColor(color);
				System.out.println("설정한 색상: " + c);

			} else if (num == 1 && num2 == 3) {

				System.out.println("정보 : ");
				String i = tc.print();
				System.out.print(i);
				System.out.println();

			} else if (num == 2 && num2 == 1) {

				System.out.println("높이 : ");
				double a = sc.nextDouble();
				System.out.println("너비 : ");
				double b = sc.nextDouble();
				double i = scr.calcPerimeter(a, b);
				System.out.print("사각형 둘레 : ");
				System.out.print(i);
				System.out.println();

			} else if (num == 2 && num2 == 2) {

				System.out.println("높이 : ");
				double a = sc.nextDouble();
				System.out.println("너비 : ");
				double b = sc.nextDouble();
				double i = scr.calcArea(a, b);
				System.out.print("사각형 넑이 : ");
				System.out.print(i);
				System.out.println();
			} else if (num == 2 && num2 == 3) {

				System.out.println("정보 : ");
				String i = scr.print();
				System.out.print(i);
				System.out.println();

			} else if (num2 == 4) {
				continue;

			} else {

				System.out.println("잘못입력하심요!!!!");
			}

		}
	}
}
