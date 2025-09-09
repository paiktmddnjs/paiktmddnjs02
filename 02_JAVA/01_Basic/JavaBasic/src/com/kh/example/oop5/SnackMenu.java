package com.kh.example.oop5;

import java.util.Scanner;

public class SnackMenu {

	Scanner sc = new Scanner(System.in);

	SnackController scr = new SnackController();

	public void menu() {

		while (true) {
			System.out.println("스낵류를 입력하세요. ");

			System.out.print("종류 : ");
			String kind = sc.next();
			System.out.print("이름 : ");
			String name = sc.next();
			System.out.print("맛 : ");
			String flavor = sc.next();
			System.out.print("개수 : ");
			int numOf = sc.nextInt();
			System.out.print("가격 : ");
			int price = sc.nextInt();

			String i = scr.saveData(kind, name, flavor, numOf, price);
			System.out.println(i);

			System.out.print("저장한 정보를 확인하시겠습니까?(y/n) : ");
			String input = sc.next();
			char answer = input.charAt(0);
			char uppderAnswer = Character.toUpperCase(answer);
			if (uppderAnswer == 'Y') {
				System.out.println(scr.confirmData());
			}

			else if (uppderAnswer == 'N') {

				System.out.println("종료합니다!!!!");
				return;

			} else {

				System.out.println("잘못입력하심요!!");
				System.out.println();
				continue;

			}

		}

	}

}
