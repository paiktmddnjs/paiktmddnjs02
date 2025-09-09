package com.kh.example.api;

import java.util.StringTokenizer;

public class TokenController {

	public TokenController() {

	}

	public String afterToken(String str) {

		String[] tokens = str.split(" ");
		StringBuilder result = new StringBuilder();

		for (String token : tokens) {
			result.append(token);
		}

		return result.toString();
	}

	public String firstCap(String input) {

		return Character.toUpperCase(input.charAt(0)) + input.substring(1);

	}

	public int findChar(String input, char one) {

		StringTokenizer stn = new StringTokenizer(input, String.valueOf(one));

		int TokenCount = stn.countTokens();
		return TokenCount;
	}

}
