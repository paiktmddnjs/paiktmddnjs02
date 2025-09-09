package com.kh.example.collection2;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Random;

import com.kh.example.collection1.Music;

public class LotteryController {

	private HashSet<Lottery> lottery = new HashSet<>();
	private HashSet<Lottery> win = new HashSet<>();

	public boolean insertObject(Lottery l) {

		return lottery.add(l);

	}

	public boolean deleteObject(Lottery l) {

		boolean isRemove = lottery.remove(l);
		if (isRemove) { // isRemove 값이 참이 나오면 win객체인 담청자도 삭제한다!.
			win.remove(l);

		}
		return lottery.remove(l);

	}

	public HashSet<Lottery> winObject() {

		if (win.size() < 4) {
			Random rand = new Random();
			ArrayList<Lottery> list = new ArrayList<>();
			list.addAll(lottery);
			while (win.size() < 4 && win.size() != lottery.size()) {
				int index = rand.nextInt(list.size()); // 0~size() - 1 중 랜덤으로 정수 추출
				win.add(list.get(index));
			}
		}
		return win;

	}
	
	
	
	

	public boolean searchWinner(Lottery l) {
		return win.contains(l);
	}
}