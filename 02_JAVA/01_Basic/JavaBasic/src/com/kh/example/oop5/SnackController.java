package com.kh.example.oop5;

public class SnackController {

	Snack s = new Snack();
	
	public String saveData(String kind, String name, String flavor, int numOf, int price) {
		
		s = new Snack(kind, name, flavor, numOf, price);
		return "저장 완료되었습니다";
	}
	
	
	
	public String confirmData() {
		
		
		return s.information();
	}
	
}
