package GPT의상속예제;

public class Main {
	public static void main(String[] args) {
		Shape s1 = new Circle(5.0);
		Shape s2 = new Rectangle(4.0, 6.0);

		System.out.println(s1.toString());
		System.out.println(s2.toString());
	}
}
