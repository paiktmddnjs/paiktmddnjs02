package com.kh.example.gearrent;

import java.util.Set;

public class Laptop extends Device {
	public Laptop(String id, String name, String category, int borrowCount, Set<String> tags) {
		super(id, name, category, borrowCount, tags);

	}

	public int getBorrowLimitDays() {
		return 14; // 카메라는 고정 7일
	}

	@Override
	public int calcLateFee(int overdueDays) {
		return 500 * overdueDays;
	}
}