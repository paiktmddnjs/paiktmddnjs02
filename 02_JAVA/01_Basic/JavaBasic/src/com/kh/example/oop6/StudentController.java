
package com.kh.example.oop6;

public class StudentController {

	public static final int CUT_LINE = 60;

	public Student[] sArr;

	// 생성자에서 배열 및 값 초기화
	public StudentController() {
		sArr = new Student[5];
		sArr[0] = new Student("김길동", "자바", 100);
		sArr[1] = new Student("박길동", "디비", 50);
		sArr[2] = new Student("이길동", "화면", 85);
		sArr[3] = new Student("정길동", "서버", 60);
		sArr[4] = new Student("홍길동", "자바", 20);
	}

	public int sumScore() {
		int sum = 0;
		for (Student s : sArr) {
			sum += s.getScore();
		}
		return sum;
	}

	public void avgScore() {
		int sum = sumScore(); // 위 메서드 재사용
		double avg = (double) sum / sArr.length;

		System.out.printf("학생 점수 합계 : %.2f\n", (double) sum);
		System.out.printf("학생 점수 평균: %.2f\n", avg);
	}
}
