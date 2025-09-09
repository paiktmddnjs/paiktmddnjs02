package com.kh.example.collection1;

import java.util.ArrayList;
import java.util.List;

public class MusicController {

	List<Music> list = new ArrayList<>();

	public int addList(Music music) {

		list.add(music);
		return 1;

	}

	public int addAtZero(Music music) {

		list.add(0, new Music());
		return 1;
	}

	public List<Music> printAll() {
		return list;

	}

	public Music searchMusic(String title)

	{

		for (Music m : list) {
			if (m.getTitle().equalsIgnoreCase(title)) {

				return m;
			}
		}
		return null;

	}

	public Music removeMusic(String title) {
		for (int i = 0; i < list.size(); i++) {
			Music m = list.get(i);
			if (m.getTitle().equals(title)) {
				list.remove(i);
				return m;
			}

		}
		return null;

	}

	public Music setMusic(String title, Music music) {

		for (int i = 0; i < list.size(); i++) {

			Music current = list.get(i);
			if (current.getTitle().equals(title)) {

				Music oldMusic = list.get(i);

				return list.set(i, oldMusic);

			}

		}
		return null;
	}

}
