package com.kh.loop;

import java.util.Scanner;

public class Practice1 {
	
	
	public static void main(String[] args) {
		
		
		Scanner sc = new Scanner(System.in);
		
/*		int n = sc.nextInt();
		
		for(int i = 1; i <=9; i++)
		{
			
			System.out.printf("%d + %d = %d\n", n , i , n+i);
			
		}
		
		
		sc.close();
		*/
		
//-----------------------------------------------------------------------------
	
		/*System.out.print("입력 : ");	
	int n = sc.nextInt();
	
	for(int i = 1; i <= 9; i++)
	{
		
		System.out.printf("%d * %d = %d\n" , n , i, n*i);
	}
   
	sc.close();
	
	*/
		
		/*
		int x = sc.nextInt();
		int n = sc.nextInt();
		int sum = 0;
		for(int i = 0; i<n; i++)
		{
			int a = sc.nextInt();
			int b = sc.nextInt();
			
			sum+=(a * b);
		}
		
		System.out.println(sum == x ? "YES" : "NO");
		
		sc.close();
	
		*/
		
		
		int t = sc.nextInt();
		for(int i = 1; i <= t; i++)
		{
			int a = sc.nextInt();
			int b = sc.nextInt();
			System.out.printf("Casee #%d: %d\n " , i , (a+b));
			
		}
		
		sc.close();
		
		
		
		
		
		
		
		
		
		
		}
	
}
