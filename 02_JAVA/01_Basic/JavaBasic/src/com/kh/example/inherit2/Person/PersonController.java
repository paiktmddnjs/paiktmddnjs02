package com.kh.example.inherit2.Person;

public class PersonController extends Person {

	Student[] s = new Student[3];
	Employee[] e = new Employee[10];
	private int studentIndex = 0;
	private int employeeIndex = 0;

	public int[] personCount() {
		int studentCount = 0;
		int employeeCount = 0;

		for (Student student : s) {
			if (student != null) {
				studentCount++;
			}
		}

		for (Employee employee : e) {
			if (employee != null) {
				employeeCount++;
			}
		}

		return new int[] { studentCount, employeeCount };
	}

	public void insertStudent(String name, int age, double height, double weight, int grade, String major) {

		if (studentIndex < s.length) {
			s[studentIndex++] = new Student(name, age, height, weight, grade, major);
		} else {
			System.out.println("더 이상 학생을 저장할 수 없습니다.");
		}

	}

	public Student[] printStudent() {

		return s;
	}

	public void insertEmployee(String name, int age, double height, double weight, int salary, String dept) {

		if (employeeIndex < e.length) {

			e[employeeIndex++] = new Employee(name, age, height, weight, salary, dept);
		} else {
			System.out.println("더 이상 사원을 저장할 수 없습니다.");
		}
	}

	public Employee[] printEmployee() {

		return e;

	}

}
