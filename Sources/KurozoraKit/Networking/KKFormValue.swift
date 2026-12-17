//
//  KKFormValue.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A value sent in a form body.
public enum KKFormValue: Sendable {
	// MARK: - Cases
	/// Text.
	case string(String)

	/// A whole number.
	case int(Int)

	/// A list of whole numbers.
	case ints([Int])

	/// Text by key.
	case strings([String: String])

	/// A list of text.
	case texts([String])

	// MARK: - Properties
	/// The value as the form encoder takes it.
	var value: Any {
		switch self {
		case .string(let string):
			return string
		case .int(let int):
			return int
		case .ints(let ints):
			return ints
		case .strings(let strings):
			return strings
		case .texts(let texts):
			return texts
		}
	}
}
