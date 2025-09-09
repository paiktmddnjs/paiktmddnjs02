package com.kh.override;

public class Man {
private String name;
private String number;

public Man(String name) {
	super();
	this.name = name;
}


public String getName() {
	return name;
}

public void setName(String name) {
	this.name = name;
}



public Man(String name, String number) {
	super();
	this.name = name;
	this.number = number;
}


@Override
public String toString() {
	return name;
}


}
