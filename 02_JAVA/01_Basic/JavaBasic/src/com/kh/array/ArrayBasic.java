package com.kh.array;

public class ArrayBasic {

	
	
	/*
	 * 변수 : 하나의 공간에 하나의 값을 담을 수 있음, 메모리공간에 이름을 붙여서 사용
	 * 배열 : 하나의 (참조변수)에 여러개의 같은 값을 저장핤 수 있는 연속적인 모메ㅔ로 공간을 사용.
	 * 
	 * 
	 * 배열을 왜 사용할까요?
	 * 변수만을 사용하면 대량의 데이터를 보관하고자할떄 각각의 변수를 만들어서 따로 관리흫 행야한다.
	 * 
	 */
	public static void main(String[] args) {
		
		
		//int 형 변수 5개 만들어서 0~4의 값을 각각 할당하자.
		

		
	//반복문을 이용한 값 출력
		int[] arr3 = { 1,2,3,4,5,6,7 } ;
		
		for(int i = 0; i < arr3.length; i++) {
		
				int num = arr3[i] * i;
				System.out.println(num);
	}
		
		// for-each문 : 배열을 전체적으로 탐색할 때 쉽게 사용할 수 있는 문법
		/*
		 * for(배열의 값을 받아줄 변수 : 배열)
		 * 반복할 코드
		 * 
		 */
		
		for(int num : arr3) {
			System.out.println(num + "을 가져옴");
		}
		
		
		
	}
}
