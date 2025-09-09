package com.kh.example.poly2;

public class LibraryController {

	private Member mem = null;
	private AniBook ani;
	private CookBook cb;

	Book[] bList = new Book[5];

	public LibraryController() {
		bList[0] = new CookBook("백종원의 집밥", "백종원", "tvN", true);
		bList[1] = new AniBook("한번 더 해요", "미티", "원모어", 19);
		bList[2] = new AniBook("루피의 원피스", "루피", "japan", 12);
		bList[3] = new CookBook("이혜정의 얼마나 맛있게요", "이혜정", "문학", false);
		bList[4] = new CookBook("최현석 날 따라해봐", "최현석", "소금책", true);
	}

	public void insertMember(Member men) {
		this.mem = men;
	}

	public Member myInfo() {

		return mem;
	}

	public Book[] selectAll() {
		return bList;
	}

	public Book[] searchBook(String keyword) {
		Book[] temp = new Book[5];
		int count = 0;

		for (int i = 0; i < bList.length; i++) {
			if (bList[i] != null && bList[i].getTitle().contains(keyword)) {
				temp[count++] = bList[i];
			}

		}
		Book[] result = new Book[count];
		for (int i = 0; i < count; i++) {
			result[i] = temp[i];
		}
		return result;
	}

	public int rentBook(int index) {
		Book book = bList[index];

		if (book instanceof AniBook) {
			AniBook ani = (AniBook) book;
			if (mem.getAge() < ani.getAccessAge()) {
				return 1; // 나이 제한으로 대여 불가
			}
		} else if (book instanceof CookBook) {
			CookBook cb = (CookBook) book;
			if (cb.isCoupon()) {
				mem.couponCount++;
				return 2; // 쿠폰 발급
			}
		}

		return 0; // 일반 대여
	}

}
