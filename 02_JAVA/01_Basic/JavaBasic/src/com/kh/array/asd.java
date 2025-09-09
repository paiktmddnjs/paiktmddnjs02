package com.kh.array;

public class asd {

	public static void main(String[] args) {
		// TODO Auto-generated method stub

		int i = 10;
		int[] iArr = new int[5];
		
		System.out.println(iArr.hashCode());
		// 기본적으로 자비는 메모리의 주소르 확인할 수 없다.
		// 객체 메모리 주소의 암호화된 해시값을 haseCode()로 가져올 수 있다.
		
		double[] dArr = new double[3];
		System.out.println(dArr.hashCode());
	
	
		for(double j : dArr) {
			System.out.print(j + " ");
			}//0.0 0.0 0.0 
			
			System.out.println();
			
	
			System.out.println(iArr); // [I@6ea6d14e
			
			
			iArr = null;
			System.out.println(iArr); // null

		
	
			int[] arr4 = {1,1,1,1,1};
			int[] arr5 = {1,1,1,1,1};
			
			System.out.println(arr4 == arr5);
			
			
			arr4[0] = 100;
			arr5[1] = 200;
			
			for(int q : arr4) {
				System.out.print(q + " ");
				
			}
				System.out.println();	
			
				for(int j : arr5) {
					System.out.print(j + " ");
				}
	
			
			
	
	}

}
