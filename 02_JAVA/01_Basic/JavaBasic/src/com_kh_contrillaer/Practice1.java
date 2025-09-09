package com_kh_contrillaer;

import java.util.Scanner;

public class Practice1 {

	public static void main(String[] args) {
		Scanner sc = new Scanner(System.in);

		
		/* 나이를 입력받아
		 * 13세 이하면 : 어린이
		 * 13세 초과 10세 이하 : 청소년
		 * 19세 초과 : 성인
		 * 
		 * [출력]
		 * 나이를 입력 : xx
		 * xx은 xxx에 속합니다.
		 * 
		 */
		
		int age;
		String human = "";
		
		System.out.println("나이를 입력 : ");
		age = sc.nextInt();
		
		if(age <= 13)
		{
			
			human = "어린이";
		}
		else if( age <= 19) 
		{
			human = "청소년";
		}
		
		else {
			System.out.println("값이 이상합니다!");
		}
		
		System.out.println(age + "은 " + human + "에 속합니다!" );
			
			
					
		}
	}

