package com.kh.example.gearrent;

import java.util.HashSet;
import java.util.Scanner;
import java.util.Set;

public class GearRentMenu {

	GearRentController gc = new GearRentController();
	Scanner sc = new Scanner(System.in);

	public void mainMenu() {

		while (true) {
			System.out.println("=== KH 장비 대여 관리 ===");
			System.out.println("1) 장비등록  2) 회원등록  3) 대여  4) 반납  5) 태그검색");
			System.out.println("6) 키워드검색  7) 전체장비  8) 대여중목록  9) 종료");
			System.out.print("메뉴: ");

			int MenuNum = sc.nextInt();

			switch (MenuNum) {

			case 1:
				addDevice();
			case 2:
				addMember();
			case 3:
				borrow();
			case 4:
				returnitem();
			case 5:
				findByTag();
			case 6:
				findByKeyword();
			case 7:
				printAllDevices();
			case 8:
				printActiveLoans();
			case 9:
				System.out.println("잘못입력하셨습니다!. 다시 입력해주시요!");
				return;
			}
		}
	}

	public void addDevice() {
		System.out.print("유형(1: Cameera, 2: Laptop) : ");
		int num = sc.nextInt();

		System.out.print("id : ");
		String id = sc.next();
		System.out.print("name : ");
		String name = sc.next();
		System.out.print("category : ");
		String category = sc.next();
		System.out.print("tags(쉼표로 구분) : ");
		String line = sc.nextLine();

		String[] tagsArray = line.split(",");
		Set<String> tags = new HashSet<>();
		Device device = null;
		switch (category.toLowerCase()) {
		case "camera":
			device = new Camera(id, name, category, num, tags);
			break;
		case "laptop":
			device = new Laptop(id, name, category, num, tags);
			break;
		default:
			System.out.println("지원하지 않는 카테고리입니다.");
			return;
		}

		// 등록 시도
		boolean addSuccess = gc.addDevice(device);
		if (addSuccess) {
			System.out.println("등록 완료");
		} else {
			System.out.println("중복된 ID입니다. 다시 입력해주세요.");
		}

	}

	public void addMember() {

		System.out.print("member id : ");
		String memberId = sc.next();
		System.out.print("name : ");
		String memberName = sc.next();
		Member member = new Member(memberId, memberName);
		boolean addMemSuccess = gc.addMember(member);
		if (addMemSuccess) {
			System.out.println("가입 완료");
		} else {
			System.out.println("중복된 가입ID입니다. 다시 입력해주세요.");
		}
	}

	public void borrow() {

		System.out.print("memberId : ");
		String memberId = sc.next();
		System.out.print("itemId : ");
		String itemId = sc.next();
		System.out.print("대여일(YYYY-MM-DD) : ");
		String loanDate = sc.next();

		Loan loan = new Loan(memberId, itemId, loanDate);

	}

	public void returnitem() {

	}

	public void findByTag() {

	}

	public void findByKeyword() {

	}

	public void printAllDevices() {

	}

	public void printActiveLoans() {

	}

}
