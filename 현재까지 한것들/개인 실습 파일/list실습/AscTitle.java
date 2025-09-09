package com.kh.example.collection1;

public class AscTitle extends Music {

	public int compare(Object o1, Object o2) {

		return ((Music) o1).getTitle().compareToIgnoreCase(((Music) o2).getTitle());
	}

}
