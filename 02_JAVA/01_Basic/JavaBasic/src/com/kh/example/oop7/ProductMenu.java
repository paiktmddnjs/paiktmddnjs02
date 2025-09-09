package com.kh.example.oop7;

import java.util.Scanner;

public class ProductMenu {

	ProductController pc = new ProductController();
	Scanner sc = new Scanner(System.in);

	public void mainMenu() {

		while (true) {

			System.out.println("====== 상품 관리 메뉴 ======");
			System.out.print("1. 상품 추가\n");
			System.out.print("2. 상품 전체 조회\n");
			System.out.print("9. 프로그램 종료\n");
			System.out.print("메뉴 번호 : ");

			int num = sc.nextInt();

			switch (num) {

			case 1:
				sc.nextLine(); // 버퍼 클리어
				System.out.print("추가할 상품명 : ");
				String n = sc.nextLine();

				System.out.print("추가할 가격 : ");
				int p = sc.nextInt();

				sc.nextLine(); // 버퍼 클리어
				System.out.print("추가할 브랜드 : ");
				String b = sc.nextLine();
				pc.insertProduct(n, p, b);
				break;
			case 2:
				for (Product a : pc.selectProduct()) {
					if (a != null) {
				        System.out.println(a.inform());
				    }
				}
				break;
			case 9:
				System.out.println("프로그램을 종료합니다!");
				return;

			default:
				System.out.println("잘못 입력하셨습니다. 다시 입력해주세요.");
				break;

			}

		}
	}

}
