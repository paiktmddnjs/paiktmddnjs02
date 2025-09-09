package GPT의상속예제;

public class Circle extends Shape {
	private double radius;

	public Circle(double radius) {
		super("원");
		this.radius = radius;
	}

	@Override
	public double getArea() {
		return Math.PI * radius * radius;
	}

	@Override
	public double getPerimeter() {
		return 2 * Math.PI * radius;
	}

	@Override
	public String toString() {
		return super.toString() + ", 반지름: " + radius + ", 넓이: " + String.format("%.2f", getArea()) + ", 둘레: "
				+ String.format("%.2f", getPerimeter());
	}
}
