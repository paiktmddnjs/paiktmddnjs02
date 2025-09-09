package com.kh.Quiz;

import java.util.Scanner;

public class 단어공부 {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);
        System.out.print("입력할 단어를 쓰시오 : ");
        String word = sc.next();
        word = word.toUpperCase(); // 대소문자 무시 처리

        int[] count = new int[26]; // A-Z까지 26글자

        // 각 알파벳 개수 세기
        for (int i = 0; i < word.length(); i++) {
            char ch = word.charAt(i);
            count[ch - 'A']++; // 'A'를 기준으로 인덱스 계산
        }

        // 최대 빈도 찾기
        int max = 0;
        char result = '?';
        for (int i = 0; i < 26; i++) {
            if (count[i] > max) {
                max = count[i];
                result = (char) (i + 'A');
            } else if (count[i] == max) {
                result = '?';
            }
        }

        System.out.println(result);

        sc.close();
    }
}
