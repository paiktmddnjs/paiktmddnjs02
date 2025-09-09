package com.kh.Quiz;

import java.util.Scanner;

public class Chess개수 {
	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);

		int[] chess = new int[6];

		System.out.println("현재 가지고 있는 각 피스의 개수 : ");

		for (int i = 0; i < chess.length; i++) {

			chess[i] = sc.nextInt();

		}

		int king = 1 - chess[0];
		System.out.print(king);

		System.out.print(" ");

		int Queen = 1 - chess[1];
		System.out.print(Queen);

		System.out.print(" ");

		int Rook = 2 - chess[2];
		System.out.print(Rook);
		
		System.out.print(" ");
		
		int Bishop = 2 - chess[3];
		System.out.print(Bishop);
		
		System.out.print(" ");
		
		int Knight = 2 - chess[4];
		System.out.print(Knight);
		
		System.out.print(" ");
		
		int Pawn = 8 - chess[5];
		System.out.print(Pawn);

	}
}