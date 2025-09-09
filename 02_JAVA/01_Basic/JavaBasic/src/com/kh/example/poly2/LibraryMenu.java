package com.kh.example.poly2;

import java.util.Scanner;

public class LibraryMenu {

	LibraryController lc = new LibraryController();
	Scanner sc = new Scanner(System.in);

	public void mainMenu() {

		System.out.print("이름 : ");
		String name = sc.next();
		System.out.print("나이 : ");
		int age = sc.nextInt();
		System.out.print("성별 : ");
		char gender = sc.next().charAt(0);
		Member mem = new Member(name, age, gender, 0);

		lc.insertMember(mem);

		while (true) {

			System.out.println("==== 메뉴 ====");
			System.out.println(
					"1. 마이페이지 \r\n" + "2. 도서 전체 조회 \r\n"
			+ "3. 도서 검색 \r\n" + "4. 도서 대여하기 \r\n" + "9. 프로그램 종료하기 ");
			System.out.print("메뉴 번호 : ");

			int num = sc.nextInt();
			switch (num) {

			case 1: {
				System.out.println(lc.myInfo());
				System.out.println();
				break;
			}
			case 2: {
				for (Book a : lc.selectAll()) {
					System.out.println(a);
				}
				System.out.println();
				break;
			}
			case 3: {
				System.out.println();
				System.out.print("검색할 제목 키워드 : ");
				String bookname = sc.next();

				for (Book b : lc.searchBook(bookname)) {
					System.out.println(b);

				}
				System.out.println();
				break;
			}
			case 4: {
				for (int i = 0; i < lc.bList.length; i++) {
					System.out.printf("%d번 도서 : %s", i, lc.bList[i]);
					System.out.println();
				}
				System.out.print("대여할 도서 번호 선택 : ");
				int rentNum = sc.nextInt();
				if (lc.rentBook(rentNum) == 0) {

					System.out.println("성곡적으로 대여되었습니다!");
				} else if (lc.rentBook(rentNum) == 1) {
					System.out.println("나이 제한으로 대여 불가능입니다.");
				} else if (lc.rentBook(rentNum) == 2) {
					System.out.println("성공적으로 대여되었습니다. 요리학원 쿠폰이 발급되었으니 마이페이지에서 확인하세요");
				}
				System.out.println();
				break;
			}
			case 9:
				System.out.println();
				System.out.println("### 프로그램을 종료합니다!! ###");
				return;

			}

		}

	}
}
