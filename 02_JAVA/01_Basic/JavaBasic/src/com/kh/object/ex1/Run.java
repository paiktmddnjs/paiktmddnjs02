package com.kh.object.ex1;

/*
 *  해당 클래스는 객체를 생성하기 위함이 아닌
 *  실행을 위한 main문을 포함한 클래스
 *  
 */
public class Run {

	public static void main(String[] args) {

		// 객체를 생성할떄
		// class명 객체이름; -> 해당 class타입의 참조변수 생성
		Student choi;
		// 객체이름 = new class명() -> 새로운 class타입의 메모리 공간을 할당해서 주소를 참조해라.
		choi = new Student();

		Student Kim = new Student();

		choi.name = "최지원";

		choi.age = 55;

		Kim.name = "김민수";
		Kim.age = 30;

		choi.myInfo();
		Kim.myInfo();
		
		System.out.println(choi);
		System.out.println(Kim);
	}

}
