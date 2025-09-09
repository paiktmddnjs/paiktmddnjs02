package com.kh.example.inherit;

import java.util.Scanner;

public class PointMenu {

	Scanner sc = new Scanner(System.in);

	CircleController cc = new CircleController();

	RectangleController rc = new RectangleController();

	public void mainMenu() {

		outer: while (true) {
			System.out.println("===== 메뉴 =====");
			System.out.println("1. 원");
			System.out.println("2. 사각형");
			System.out.println("9. 종료");
			System.out.print("메뉴 번호 : ");

			int num1 = sc.nextInt();
			System.out.println();

			switch (num1) {
			case 1:
				while (true) {

					System.out.println("===== 원 메뉴 =====");
					System.out.println("1. 원 둘레");
					System.out.println("2.원 널이");
					System.out.println("9. 메인으로");
					System.out.print("메뉴 번호 : ");

					int num2 = sc.nextInt();

					switch (num2) {

					case 1:
						System.out.print("X 좌표 : ");
						int x = sc.nextInt();
						System.out.print("Y 좌표 : ");
						int y = sc.nextInt();
						System.out.print("반지름 : ");
						int radius = sc.nextInt();
						System.out.println(cc.calcCircum(x, y, radius));
						System.out.println();

						continue;
					case 2:
						System.out.print("X 좌표 : ");
						int x1 = sc.nextInt();
						System.out.print("Y 좌표 : ");
						int y1 = sc.nextInt();
						System.out.print("반지름 : ");
						int radius1 = sc.nextInt();
						System.out.println(cc.calcArea(x1, y1, radius1));
						System.out.println();
						continue;
					case 9:
						System.out.println("메인으로 이동합니다!");
						System.out.println();
						continue outer;
					default:
						System.out.println("잘못입력하셨습니다!");
						continue;
					}
				}

			case 2:
				while (true) {

					System.out.println("===== 사각형 메뉴 =====");
					System.out.println("1. 사각형 둘레");
					System.out.println("2. 사각형 널이");
					System.out.println("9. 메인으로");
					System.out.print("메뉴 번호 : ");

					int num3 = sc.nextInt();

					switch (num3) {

					case 1:
						System.out.print("X 좌표 : ");
						int x = sc.nextInt();
						System.out.print("Y 좌표 : ");
						int y = sc.nextInt();
						System.out.print("높이 : ");
						int height = sc.nextInt();
						System.out.print("너비 : ");
						int width = sc.nextInt();
						System.out.println(rc.calcPerimeter(x, y, height, width));
						System.out.println();

						continue;
					case 2:
						System.out.print("X 좌표 : ");
						int x1 = sc.nextInt();
						System.out.print("Y 좌표 : ");
						int y1 = sc.nextInt();
						System.out.print("높이 : ");
						int height1 = sc.nextInt();
						System.out.print("너비 : ");
						int width1 = sc.nextInt();
						System.out.println(rc.calcArea(x1, y1, height1, width1));
						System.out.println();
						continue;
					case 9:
						System.out.println("메인으로 이동합니다!");
						System.out.println();
						continue outer;
					default:
						System.out.println("잘못입력하셨습니다!");
						continue;
					}

				}
			
			case 9:
				System.out.println("프로그래을 종료합니다!!");
				return;
			default:
				System.out.println("잘못입력하셨습니다!");
				System.out.println();
				continue;
			}
		
		
		}
	}
}
