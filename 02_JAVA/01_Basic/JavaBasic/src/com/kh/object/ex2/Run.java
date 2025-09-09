package com.kh.object.ex2;

public class Run {

	public static void main(String[] args) {
	
		BankAccount ac1 = new BankAccount();
		BankAccount ac2 = ac1; // ac1와 ac2 같은 메모리 주소를 가리킨다!
		
		ac1.deposit(5000);
		ac2.withdraw(1000);
		ac1.checkMyBalance();
		ac2.checkMyBalance();
		
		System.out.println();

		ac2 = new BankAccount(2000); // 새로운 메모리를 할당한다!!
		ac2.checkMyBalance();
		ac1.transfer(ac2, 1000);

		System.out.println();
		
		ac1.checkMyBalance();
		ac2.checkMyBalance();
		
		
		
		
	}

}
