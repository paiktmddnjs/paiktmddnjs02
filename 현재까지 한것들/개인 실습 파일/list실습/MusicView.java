package com.kh.example.collection1;

import java.util.Scanner;

public class MusicView {
	Scanner sc = new Scanner(System.in);
	MusicController mc = new MusicController();

	public void mainMenu() {

		while (true) {

			System.out.println(" ***** 메인 메뉴 *****\r\n" + "     1. 마지막 위치에 곡 추가 \r\n" + "     2. 첫 위치에 곡 추가  \r\n"
					+ "     3. 전체 곡 목록 출력 \r\n" + "     4. 특정 곡 검색  \r\n" + "     5. 특정 곡 삭제  \r\n"
					+ "     6. 특정 곡 정보 수정  \r\n" + "     7. 곡명 오름차순 정렬 \r\n" + "     8. 가수명 내림차순 정렬 \r\n"
					+ "     9. 종료 (메시지 출력 후 반환)");

			int num = sc.nextInt();

			switch (num) {
			case 1:
				System.out.print("입력 : ");
				String songName = sc.next();
				String singerName = sc.next();

				if (mc.addList(new Music(songName, singerName)) == 1) {
					System.out.println("추가 성공");
				} else {

					System.out.println("추가 실패");
				}

			case 2:
				System.out.print("입력 : ");
				String songName1 = sc.next();
				String singerName1 = sc.next();

				if (mc.addAtZero(new Music(songName1, singerName1)) == 1) {
					System.out.println("추가 성공");

				} else {

					System.out.println("추가 실패");
				}

			case 3:

				System.out.println(mc.printAll());

			case 4:
				System.out.print("입력 : ");
				String songName3 = sc.next();
				if(mc.searchMusic(songName3) != null) {
					System.out.printf("검색한 곡은 가수 %s입니다",mc.searchMusic(songName3));

				} else {

					System.out.println("검색한 곡이 없습니다!");
				}

			case 5:
				System.out.print("입력 : ");
				String songName2 = sc.next();

				if (mc.removeMusic(songName2) != null) {
					System.out.println("추가 성공");

				} else {

					System.out.println("추가 실패");
				}
				
			case 6:
				System.out.print("입력 : ");
				String songName4 = sc.next();
				System.out.print("새곡 입력 : ");
				String NewsongName4 = sc.next();
				System.out.print("새가수 입력 : ");
				String NewsingerName4 = sc.next();
				if(mc.setMusic(songName4 , new Music(NewsongName4, NewsingerName4)) != null) {
					
					System.out.printf("가수 %s의 기존 곡명 %s의 값이 변경되었습니다."singer, songName4 );
				}
				else {
					
					
					System.out.println("수정할 곡이 없습니다!");
				}
				
				
			case 7:
			case 9:
			}
		}

	}
}
