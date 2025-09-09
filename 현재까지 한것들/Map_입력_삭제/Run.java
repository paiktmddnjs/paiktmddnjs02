package Map_입력_삭제;

import java.util.HashMap;
import java.util.Scanner;

public class Run {

	public static void main(String[] args) {
		Scanner sc = new Scanner(System.in);
		HashMap<String, Object> map = new HashMap<>();

		System.out.println("이름을 입력하시오: ");
		map.put("name", sc.next());
		System.out.println("나이를 입력하시오: ");
		map.put("age", sc.next());
		System.out.println("주소를 입력하시오: ");
		map.put("addr", sc.next());

	}

}
