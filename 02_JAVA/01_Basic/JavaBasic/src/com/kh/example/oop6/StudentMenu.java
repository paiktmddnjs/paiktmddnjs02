package com.kh.example.oop6;

public class StudentMenu {

    StudentController ssm = new StudentController();

    public void Menu() {
    	
 

        System.out.println("==========학생 정보 출력==========");
        for (int i = 0; i < ssm.sArr.length; i++) {
            System.out.println(ssm.sArr[i].inform());
        }

        System.out.println("==========학생 성적 출력==========");
        ssm.avgScore();

        System.out.println("==========성적 결과 출력==========");
        int line = StudentController.CUT_LINE;

        for (int i = 0; i < ssm.sArr.length; i++) {

            if (ssm.sArr[i].getScore() >= line) {
                System.out.printf("%s 학생은 통과입니다.\n", ssm.sArr[i].getName());
            } else {
                System.out.printf("%s 학생은 재시험 대상입니다.\n", ssm.sArr[i].getName());
            }

        }
    }
}
