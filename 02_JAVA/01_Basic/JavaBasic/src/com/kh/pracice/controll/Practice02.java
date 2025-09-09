package com.kh.pracice.controll;

import java.util.Scanner;

public class Practice02 {

	public static void main(String[] args) {
		
		
		Scanner sc = new Scanner(System.in);
		
		
		int n1, n2, n3;
		
		System.out.println("입력 : ");
		
		n1 =sc.nextInt();
		n2 =sc.nextInt();
		n3 =sc.nextInt();
	
		if(n1 < 7 && n2 < 7 && n3 <7)
		{
		if (n1 == n2 && n2 == n3)
		{
			
			System.out.println(10000 + n1 * 1000);
			
		}
		else if(n1 == n2 || n2 == n3 || n1 == n3)
		{
			if(n1 == n2)
			{
				System.out.println(1000 + n1 * 100);
			}
			if(n2 == n3)
			{
				System.out.println(1000 + n2 * 100 );
			}
			if(n1 == n3)
			{
				System.out.println(1000 + n3 * 100 );
			}
		
		}
		else {
			int max = Math.max(n1, Math.max(n2,n3));
			
			System.out.println(max * 100);
		}
		}
		else {
			
			System.out.println("잘못입력하심!!");
		}
		

	}

}
