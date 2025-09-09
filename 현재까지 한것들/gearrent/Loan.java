package com.kh.example.gearrent;

import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

public class Loan {
	private String memberId;
	private String itemId;
	private LocalDate loanDate;// 대여일
	private LocalDate dueDate; // 반납 예정일
	private LocalDate returnedDate; // 실제 반납일(미반납 시 null)

	public Loan(String itemId, String memberId, LocalDate loanDate, LocalDate dueDate, LocalDate returnedDate) {
		super();
		this.itemId = itemId;
		this.memberId = memberId;
		this.loanDate = loanDate;
		this.dueDate = dueDate;
		this.returnedDate = returnedDate;
	}

	public String getItemId() {
		return itemId;
	}

	public void setItemId(String itemId) {
		this.itemId = itemId;
	}

	public String getMemberId() {
		return memberId;
	}

	public void setMemberId(String memberId) {
		this.memberId = memberId;
	}

	public LocalDate getLoanDate() {
		return loanDate;
	}

	public void setLoanDate(LocalDate loanDate) {
		this.loanDate = loanDate;
	}

	public LocalDate getDueDate() {
		return dueDate;
	}

	public void setDueDate(LocalDate dueDate) {
		this.dueDate = dueDate;
	}

	public LocalDate getReturnedDate() {
		return returnedDate;
	}

	public void setReturnedDate(LocalDate returnedDate) {
		this.returnedDate = returnedDate;
	}

	public String toString() {

		return itemId + " " + memberId + " " + loanDate + " " + dueDate + " " + returnedDate;
	}

	public boolean isOverDue(LocalDate today) {

		if (returnedDate != null) {
			return false;
		}

		// 반납 안 했고, 오늘이 예정일보다 늦으면 연체
		return today.isAfter(dueDate); // isAfter을 사용하여 인자로 받은 날짜보다 나중이면 true를 반환한다.
	}

	public int overdueDays(LocalDate today) {

		long daysBetween = ChronoUnit.DAYS.between(dueDate, today);

		if (daysBetween > 0) {

			return (int) daysBetween;
		} else {
			return 0;
		}

	}

}
