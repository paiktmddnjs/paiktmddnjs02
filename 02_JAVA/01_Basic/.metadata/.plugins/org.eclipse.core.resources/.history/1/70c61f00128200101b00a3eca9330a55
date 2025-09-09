package com.kh.example.gearrent;

import java.util.HashSet;
import java.util.Objects;
import java.util.Set;

public abstract class Device {

	private String id;
	private String name;
	private String category;
	static int borrowCount;
	private Set<String> tags;

	public abstract int getBorrowLimitDays();

	public abstract int calcLateFee(int overdueDays);

	public Device(String id, String name, String category, int borrowCount, Set<String> tags) {
		super();
		this.id = id;
		this.name = name;
		this.category = category;
		this.borrowCount = borrowCount;
		this.tags = new HashSet<>(tags);
	}

	public String getId() {
		return id;
	}

	public void setId(String id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

	public int getBorrowCount() {
		return borrowCount;
	}

	public void setBorrowCount(int borrowCount) {
		this.borrowCount = borrowCount;
	}

	public Set<String> getTags() {
		return new HashSet<>(tags); // 외부 변경 방지
	}

	public void setTags(Set<String> tags) {
		this.tags = tags;
	}

	public void increaseBorrowCount() {

		borrowCount++;
	}

	public boolean hasTag(String tag) {
		if (tag == null)
			return false;

		String lowerTag = tag.toLowerCase();

		for (String t : tags) {
			if (t.toLowerCase().equals(lowerTag)) {
				return true;
			}
		}

		return false;
	}

	public String toString() {

		return id + name + category + borrowCount + tags;
	}

	public int hashCode() {

		return Objects.hash(id);
	}

	public boolean equals(Object obj) {

		if (obj instanceof Device) {
			Device d = (Device) obj;
			return this.id.equals(d.getId());
		}
		return false;
	}

}
