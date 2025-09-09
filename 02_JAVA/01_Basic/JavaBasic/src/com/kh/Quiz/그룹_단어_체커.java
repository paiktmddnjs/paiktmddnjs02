package com.kh.Quiz;

import java.util.Scanner;

public class 그룹_단어_체커 {
	
	//문자가 등장할때 등장한 문자를 체크해두고
	//이미 나왔던 문자가 다시 등장했다면, 이전문자와 같은지 확인 후
	//이미 나왔던 믄자가 이전문자와 다른문자라면 그룹단어가 아니다.

	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);

		System.out.print("입력할 단어 개수는? : ");
		int num = sc.nextInt();

		int count = 0; // 그룹 단어 개수

		for (int i = 0; i < num; i++) {
			System.out.print("단어 입력: ");
			String word = sc.next();

			boolean[] visited = new boolean[26]; // 알파벳 방문 기록
			char prev = 0; // 이전 문자
			boolean isGroup = true; // 그룹 단어 여부

			for (int j = 0; j < word.length(); j++) {
				char current = word.charAt(j);

				if (current != prev) { // 글자가 바뀌었을 때
					if (visited[current - 'a']) { // 이미 나온 글자면 실패
						isGroup = false;
						break;
					}
					visited[current - 'a'] = true; // 처음 나온 글자 표시
					prev = current; // 이전 문자 갱신
				}
			}

			
			if (isGroup) {
				count++;
			}
		}

		System.out.println("그룹 단어 개수: " + count);
	}
}
