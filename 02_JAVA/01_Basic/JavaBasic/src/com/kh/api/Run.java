package com.kh.api;


/*
 * API(Applattion Pogranning (interface}
 * :프로그램을 만들때 사용 할수 있도록 미리 만들어진 기능의 모음, -> 미리 작성해둔 유용한 인퍼페이스(명령어/쿨랴스, 메소드

 *
 *	자바 API = 자바 표준 라이브러리
 *	->자바 언어는 기본문법(변수,제어문, 클래스...)만제 제공을 함
 *] -> 실제 개발에서는 문자열 처리 날짜 계산 ,네트워크통신, 자료구조사용등 수많은 기능이 필요함.
 * -> 이런 기능을 자바 개발팀에서 미리 구현해둔 클래스 / 인터페이스 집합을 JAVA표준 API라고 함.
 *
 *
 */

public class Run {

	public static void main(String[] args) {
		
		StringAPI ap = new StringAPI();
		ap.method02();
	}
}
