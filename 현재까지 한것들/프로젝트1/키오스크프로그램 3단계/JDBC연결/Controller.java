package JDBC연결;

import java.awt.Color;
import java.awt.Font;
import java.awt.GridLayout;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

import javax.swing.BorderFactory;
import javax.swing.JButton;
import javax.swing.JFrame;
import javax.swing.JOptionPane;

import 카페키오스크프로그램.Cart;
import 카페키오스크프로그램.CartItem;
import 카페키오스크프로그램.Member;
import 카페키오스크프로그램.Menu;
import 카페키오스크프로그램.QuantityDialog;

/*
 * Controller : View를 통해서 사용자가 요청한 기능에 대해 처리하는 객체
 *              해당 메서드로 전달된 데이터를 가공한 후 dao로 전달하여 기능을 수행.
 *              dao로부터 반환받은 결과에 따라서 성공/실해 여부를 판단해서 응답화면 결정 -> View호출
 * */
public class Controller {
	private Member currentMember = null;

	private MemberService ms = new MemberService();
	private MenuService mn = new MenuService();
	private Cart cart = new Cart();

	Scanner sc = new Scanner(System.in);

	public Controller() {
		super();
	}

	public void memberLogin(String phoneNumber) throws SQLException {

		currentMember = ms.getOrCreateMember(phoneNumber);

		System.out.println("환영합니다! 현재 도장 개수: " + currentMember.getStampCount() + ", 쿠폰 보유: "
				+ (currentMember.hasCoupon() ? "있음" : "없음"));
	}

	// 회원을 모두 조회
	public void showMenus() {
		if (currentMember == null) {
			System.out.println("회원 로그인이 필요합니다. 메뉴를 보기 전에 1번을 선택해주세요.");
			return;
		}

		List<Menu> menus = mn.getAllMenus();

		JFrame frame = new JFrame("== 메뉴 목록 ==");
		frame.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
		frame.setSize(600, 500);

		// 레이아웃 설정
		frame.setLayout(new GridLayout(0, 3, 10, 10)); 

		List<String> menuStrings = new ArrayList<>();
		for (Menu m : menus) {
			String menuStr = String.format("%d. %s (%s) - %d원", m.getId(), m.getName(), m.getCategory(), m.getPrice());
			menuStrings.add(menuStr);
		}
		for (Menu m : menus) {
			JButton btn1 = new JButton(m.getName() + " : " + m.getPrice() + "원");
			btn1.addActionListener(new ActionListener() {
				public void actionPerformed(ActionEvent e) {
					QuantityDialog qDialog = new QuantityDialog(frame, m.getName());
					qDialog.setVisible(true);

					int quantity = qDialog.getQuantity();
					if (quantity > 0) {
						cart.addItem(m, quantity);
						JOptionPane.showMessageDialog(frame, m.getName() + " x " + quantity + " 담았습니다!");
					} else {
						// 취소하거나 유효하지 않은 경우
						JOptionPane.showMessageDialog(frame, "수량 선택이 취소되었습니다.");
					}
				}
			});

			frame.add(btn1);
		}

		JButton btn2 = new JButton("뒤로가기");
		btn2.setBorder(BorderFactory.createLineBorder(Color.BLUE, 2));
		btn2.setFont(new Font("굴림", Font.BOLD, 14));

		btn2.addActionListener(new ActionListener() {
			public void actionPerformed(ActionEvent e) {
				frame.dispose(); // 창 닫기
			}
		});

		frame.add(btn2);
		frame.setVisible(true);

	}

	public void showCart() {
		if (cart.isEmpty()) {
			System.out.println("장바구니가 비어 있습니다.");
			return;
		}

		List<CartItem> items = cart.getItems();

		System.out.println("\n--- 장바구니 목록 ---");
		for (int i = 0; i < items.size(); i++) {
			CartItem item = items.get(i);
			System.out.printf("%d. %s x %d = %,d원\n", i + 1, item.getMenu().getName(), item.getQuantity(),
					item.getTotalPrice());
		}
		System.out.printf("총 금액: %,d원\n", cart.getTotalPrice());

		System.out.print("\n삭제할 항목 번호 입력 (0: 취소): ");
		int input = Integer.parseInt(sc.nextLine());

		if (input == 0) {
			System.out.println("삭제 취소");
			return;
		}

		if (input < 1 || input > items.size()) {
			System.out.println("잘못된 번호입니다.");
			return;
		}

		CartItem removed = items.get(input - 1);
		cart.removeItem(input - 1);
		System.out.printf("[%s] 삭제되었습니다.\n", removed.getMenu().getName());
	}

	// userId, email, phone, address, hobby를 전달받아
	// Member를 수정하는 메서드
	public void checkout() {
		if (currentMember == null) {
			System.out.println("회원 로그인이 필요합니다.");
			return;
		}

		if (cart.isEmpty()) {
			System.out.println("장바구니가 비어 있습니다.");
			return;
		}

		int total = cart.getTotalPrice();

		if (currentMember.hasCoupon()) {
			System.out.print("쿠폰을 사용하시겠습니까? (y/n): ");
			String answer = sc.nextLine();

			if (answer.equalsIgnoreCase("y")) {
				try {
					// 쿠폰 사용 처리
					boolean used = ms.useCoupon(currentMember.getPhoneNumber());

					if (used && total > 5000) {
						// 쿠폰을 사용했다면 결제 금액 0으로 설정
						cart.clearCart(); // 장바구니 비우기
						System.out.printf("@@ 쿠폰을 사용했습니다! 할인된 총 결제액은 %d입니다!\n", total - 5000);

					}

					else if (used && total <= 5000) {
						System.out.println("@@ 쿠폰을 사용했습니다!무료 음료를 즐기세요!");

					} else {
						// 쿠폰을 사용할 수 없을 경우
						System.out.println("## 쿠폰을 사용할 수 없습니다.");
					}
				} catch (SQLException e) {
					e.printStackTrace();
				}
			} else {
				// 쿠폰 사용하지 않으면 정상 결제 금액 출력

				System.out.printf("결제 금액: %d원\n", total);
			}
		}

		try {
			ms.stampMember(currentMember.getPhoneNumber());
		} catch (SQLException e) {

			e.printStackTrace();
		}

		// 새 도장 개수, 쿠폰 여부 다시 불러오기 (DB 반영 위해)
		try {
			currentMember = ms.getOrCreateMember(currentMember.getPhoneNumber());
		} catch (SQLException e) {

			e.printStackTrace();
		}

		System.out.println();
		System.out.println("결제를 완료했습니다!! 감사합니다!");

		ms.processPayment(currentMember.getPhoneNumber(), cart.getItems());
		ms.selectOrderId(currentMember.getPhoneNumber());
		System.out.println(
				"도장 개수: " + currentMember.getStampCount() + ", 쿠폰 보유: " + (currentMember.hasCoupon() ? "있음" : "없음"));

		cart.clearCart();
	}
}
