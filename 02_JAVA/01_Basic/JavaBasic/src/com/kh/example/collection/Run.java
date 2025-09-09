package com.kh.example.collection;

import java.net.InetAddress;
import java.net.UnknownHostException;

public class Run {

	/*
	 * 네트워크 : 여러대의 컴퓨터들이 연결되어있는 통신망
	 * 
	 * 
	 * IP 주소 : 네트워크상에 각 컴퓨터들을 시별할수 있는 주소 port : 컴퓨터에서 응용프로그램을 시별하기위한 코드
	 * 
	 * 서버 - 클라이언트 연결방식 클라이언트 : 서버에 요청을 보내는 컴퓨터() 서머 : 클라이이언의 요청을 받아서 고객에게 서비스르
	 * 제공해주는프로그램 또는 컴퓨터 ((요청을 맏아서 음답하는 것)
	 * 
	 * 도메인 : 특징 서버에 접근하기위한 정보(ip,port)를 사람이 읽고 기억하기 어려움 -> 쉽게 만든 주소 ->실제 도메인으로 요청싯
	 * DNS에서 IP로 변경해서 위치를 찾음.
	 * 
	 * * 서버에 요청을 보내기위해서 요청하고자하는 서버의 IP주소, port번호를 알아야함.
	 */

	public static void main(String[] args)

	{
		try {
			InetAddress localhost = InetAddress.getLocalHost();
			System.out.println(localhost);

			System.out.println("내 PC명 : " + localhost.getHostName());
			System.out.println("내 IP주소 : " + localhost.getHostAddress());

			System.out.println("==================================");

			InetAddress googleHost = InetAddress.getByName("www.google.co.kr");

			System.out.println("구글 PC명 : " + googleHost.getHostName());
			System.out.println("구글 IP주소 : " + googleHost.getHostAddress());
		} catch (UnknownHostException e) {
			e.printStackTrace();
		}

	}

}
