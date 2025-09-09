package com.kh.example.collection1;

import java.util.Objects;

import com.kh.collection.list.Human;

public class Music {

	private String title;
	private String singer;

	public Music() {

	}

	public Music(String title, String singer) {
		super();
		this.title = title;
		this.singer = singer;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getSinger() {
		return singer;
	}

	public void setSinger(String singer) {
		this.singer = singer;
	}

	@Override
	public String toString() {

		return title + singer;

	}

	@Override
	public int hashCode() {
		return Objects.hash(title, singer);
	}

	@Override
	public boolean equals(Object obj) {
		if (obj instanceof Music) {
			Music h = (Music) obj;
			return this.title.equals(h.getTitle()) && this.singer == h.getSinger();
		}
		return false;

	}

	public int compareTo(Object o) {
		if (o instanceof Music) {

			Music m = (Music) o;
			return this.title.compareTo(m.getTitle());
		}
		return 0;

	}
}
