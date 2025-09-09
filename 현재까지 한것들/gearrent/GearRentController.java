package com.kh.example.gearrent;

import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;

public class GearRentController {

	private HashMap<String, Device> catalog = new HashMap<>();
	private HashMap<String, Member> members = new HashMap<>();
	private HashMap<String, Loan> activeLoans = new HashMap<>();

	public boolean addDevice(Device device) {
		String id = device.getId();
		if (catalog.containsKey(id)) {
			return false;

		} else

		{
			catalog.put(id, device);
			return true;
		}
	}

	public boolean addMember(Member member) {

		String id = member.getId();
		if (members.containsKey(id)) {
			return false;

		} else {
			members.put(id, member);
			return true;
		}

	}

	public Loan borrow(String memberId, String itemId, LocalDate today) {

		Device item = catalog.get(itemId);

		// 2. 대여 가능 일수 계산
		int limitDays = item.getBorrowLimitDays();

		// 3. 반납 예정일 계산
		LocalDate dueDate = today.plusDays(limitDays);
		item.increaseBorrowCount();

		// 4. Loan 객체 생성 및 반환
		return new Loan(itemId, memberId, today, dueDate, null);

	}

	public int returnItem(String itemId, LocalDate today) {
		Loan loan = null;
		// 1. 반납일 기록
		loan.setReturnedDate(today);

		// 2. 연체일 계산 (dueDate와 today 차이, 음수면 0)
		long diff = ChronoUnit.DAYS.between(loan.getDueDate(), today);
		int overdueDays = (int) Math.max(0, diff);

		return overdueDays;
	}

	public int returnItemAndCalcFee(String itemId, LocalDate returnedDate) {
		// 1. activeLoans에서 대여건 조회
		Loan loan = activeLoans.get(itemId);
		if (loan == null) {
			throw new IllegalArgumentException("해당 itemId의 대여 기록이 없습니다.");
		}

		// 2. 연체일 계산 (반납일 - dueDate, 음수면 0)
		long diffDays = ChronoUnit.DAYS.between(loan.getDueDate(), returnedDate);
		int overdueDays = (int) Math.max(0, diffDays);

		// 3. 대여 장비(Device) 조회
		Device device = catalog.get(itemId);
		if (device == null) {
			throw new IllegalStateException("대여 장비 정보가 없습니다.");
		}

		// 4. 연체료 계산
		int lateFee = device.calcLateFee(overdueDays);

		// 5. activeLoans에서 대여건 제거 (반납 처리)
		activeLoans.remove(itemId);

		// 6. 연체료 반환
		return lateFee;
	}

	public ArrayList<Device> findByTag(String tag) {

		ArrayList<Device> result = new ArrayList<>();

		if (tag == null) {
			return result; // 빈 리스트 반환
		}

		for (Device device : catalog.values()) {
			if (device.hasTag(tag)) {
				result.add(device);
			}
		}

		return result;
	}

	public ArrayList<Device> findByKeyword(String keyword) {
		ArrayList<Device> result = new ArrayList<>();

		if (keyword == null || keyword.isEmpty()) {
			return result;

		}

		String lowerTag = keyword.toLowerCase();
		for (Device device : catalog.values()) {

			String name = device.getName().toLowerCase();
			String category = device.getCategory().toLowerCase();

			if (name.contains(lowerTag) || category.contains(lowerTag)) {
				result.add(device);
			}
		}
		return result;

	}

	public Collection getAllDevices() {

		Collection<Device> readOnlyValues = Collections.unmodifiableCollection(catalog.values());
		return readOnlyValues;
	}

	public Collection getActiveLoans() {
		Collection<Loan> readOnlyValues = Collections.unmodifiableCollection(activeLoans.values());
		return readOnlyValues;
	}

}
