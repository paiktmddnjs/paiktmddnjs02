package com.kh.Quiz;

import java.util.Scanner;

public class 크로아티아 {
	
	/*
	 * 문자열.replace("찾을문자열", "바꿀문자열");
	 * 원래 문자열에서 찾을 문자열을 검색하여 바꿀문자열로 치환한 새로운 문자열을 반환.
	 * 
	 */

	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);

		char[] croa = new char[100];
		int count = 0;

		System.out.println("식을 입력하시오. : ");
		String input = sc.next();

		for (int i = 0; i < input.length(); i++) {

			croa[i] = input.charAt(i);

		}

		for (int i = 0; i < input.length(); i++) {
			if (croa[i] == 'c' && croa[i + 1] == '=') {
				i++;
				count++;
			} else if (croa[i] == 'c' && croa[i + 1] == '-') {
				count++;
			} else if (croa[i] == 'd' && croa[i + 1] == 'z' && croa[i + 2] == '=') {
				i += 2;
				count++;
			}

			else if (croa[i] == 'd' && croa[i + 1] == '-') {
				i++;
				count++;
			}

			else if (croa[i] == 'l' && croa[i + 1] == 'j') {
				i++;
				count++;

			}

			else if (croa[i] == 'n' && croa[i + 1] == 'j') {
				i++;
				count++;

			} else if (croa[i] == 's' && croa[i + 1] == '=') {
				i++;
				count++;

			} else if (croa[i] == 'z' && croa[i + 1] == '=') {
				i++;
				count++;

			} else {
				count++;
			}
		}

		System.out.println(count);

	}

}
