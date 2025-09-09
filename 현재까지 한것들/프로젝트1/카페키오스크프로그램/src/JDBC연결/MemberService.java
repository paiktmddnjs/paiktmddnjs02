package JDBC연결;

import java.sql.Connection;
import java.sql.SQLException;

import 카페키오스크프로그램.Member;
import static JDBC연결.DBUtil.getConnection;
import static JDBC연결.DBUtil.close;

public class MemberService {
    private MemberDao memberDao = new MemberDao();

    // 전화번호로 회원 조회, 없으면 신규 회원 생성 후 반환
    public Member getOrCreateMember(String phoneNumber) throws SQLException {
        Connection conn = getConnection();
        Member member = memberDao.selectMember(conn, phoneNumber);

        if (member == null) { // 신규 회원 생성
            member = new Member(phoneNumber, 0, false);
            memberDao.insertMember(conn, member);
        }
        close(conn);
        return member;
    }

    // 회원에게 도장 추가, 8개 도장 시 쿠폰 지급 및 도장 초기화
    public void stampMember(String phoneNumber) throws SQLException {
        Connection conn = getConnection();
        Member member = memberDao.selectMember(conn, phoneNumber);

        if (member != null && !member.hasCoupon()) {
            member.setStampCount(member.getStampCount() + 1);

            if (member.getStampCount() >= 8) {
                member.setStampCount(0);
                member.setHasCoupon(true);
                System.out.println("🎉 도장 8개 모음! 무료 음료 쿠폰이 지급되었습니다!");
            }
            memberDao.updateMember(conn, member);
        }
        close(conn);
    }

    // 쿠폰 사용 (사용 성공 시 true 반환, 실패 시 false)
    public boolean useCoupon(String phoneNumber) throws SQLException {
        Connection conn = getConnection();
        Member member = memberDao.selectMember(conn, phoneNumber);

        if (member != null && member.hasCoupon()) {
            member.setHasCoupon(false);
            memberDao.updateMember(conn, member);
            System.out.println("✅ 쿠폰을 사용했습니다! 무료 음료를 즐기세요.");
            close(conn);
            return true;
        } else {
            System.out.println("⚠️ 쿠폰이 없습니다.");
            close(conn);
            return false;
        }
    }
}
