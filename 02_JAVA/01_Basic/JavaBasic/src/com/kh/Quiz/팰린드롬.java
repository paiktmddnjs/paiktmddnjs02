package com.kh.Quiz;

import java.util.Scanner;

public class 팰린드롬 {

	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);

		char Palindrome;

		System.out.println("단어를 입력하시오. : ");

		String word = sc.next();

		int i = 0;
		boolean Confirm = true;

		for (int j = 0; j < word.length(); j++) {
			if (word.length() - j > j) {

				Palindrome = word.charAt(j);

				if (Palindrome != word.charAt(word.length() - 1 - j)) {
					Confirm = false;
				}

			}
		}

		System.out.println(Confirm ? 1 : 0);
	}

}
