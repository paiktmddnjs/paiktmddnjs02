package com.kh.example.abstractNInterface;

public abstract class SmartPhone {

	public String maker;

	public SmartPhone() {

	}

	public abstract String printInformation();
	
	void setMaker(String maker) {
		
	}
	
	String getMaker() {
		
		return maker;
	}
}
