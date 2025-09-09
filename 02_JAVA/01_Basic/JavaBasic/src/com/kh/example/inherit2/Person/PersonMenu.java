package com.kh.example.inherit2.Person;

import java.util.Scanner;

public class PersonMenu {

	Scanner sc = new Scanner(System.in);
	PersonController pc = new PersonController();
	int[] counts = pc.personCount();

	public void mainMenu() {

		System.out.printf("학생은 최대 3명까지 저장할 수 있습니다.\r\n" + "현재 저장된 학생은 %d명입니다.\r\n" + "사원은 최대 10명까지 저장할 수 있습니다.\r\n"
				+ "현재 저장된 사원은 %d명입니다.", counts[0], counts[1]);

		System.out.println();
		System.out.println("1. 학생 메뉴");
		System.out.println("2. 사원 메뉴");
		System.out.println("9. 끝내기");
		System.out.println("메뉴 번호 : ");

		int num = sc.nextInt();
		switch (num) {

		case 1: {

			System.out.println("1. 학생 추가");
			System.out.println("2. 학생 보기");
			System.out.println("9. 메인으로");
			System.out.println("메뉴 번호 : ");
			int num2 = sc.nextInt();
			switch (num2) {
			case 1:{
				public void insertStudent() {
					
					while (true) {
						if(pc.personCount()[0] >= 3){
							System.out.println("학생을 담을 수 있는 공간 이 꽉 찼기 때무에");
							return;
						}
					}
				}
				System.out.print("학생 이름 : ");
				String name = sc.next();
				System.out.print("학생 나이 : ");
				int age = sc.nextInt();
				System.out.print("학생 키 : ");
				double height = sc.nextDouble();
				System.out.print("학생 몸무게 : ");
				double weight = sc.nextDouble();
				System.out.print("학생 학년 : ");
				int grade = sc.nextInt();
				System.out.print("학생 전공 : ");
				String major = sc.next();
				
				pc.insertStudent(name, age, height, weight, grade , major);
				
				
			
			}
			case 2:
			case 9:

			}

		}
		case 2:
		case 9:

		}

	}

}
