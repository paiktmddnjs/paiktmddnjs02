package GPT의상속예제;

public class Rectangle extends Shape {
	private double width;
	private double height;

	public Rectangle(double width, double height) {
		super("사각형");
		this.width = width;
		this.height = height;
	}

	@Override
	public double getArea() {
		return width * height;
	}

	@Override
	public double getPerimeter() {
		return 2 * (width + height);
	}

	@Override
	public String toString() {
		return super.toString() + ", 너비: " + width + ", 높이: " + height + ", 넓이: " + String.format("%.2f", getArea())
				+ ", 둘레: " + String.format("%.2f", getPerimeter());
	}
}
