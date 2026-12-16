//
//  ContributionValue.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A value of a field people can edit.
public enum ContributionValue: Codable, Sendable, Hashable {
	// MARK: - Cases
	/// No value.
	case null

	/// A switch that's on or off.
	case bool(Bool)

	/// A whole number.
	case int(Int)

	/// A number with a fraction.
	case double(Double)

	/// A piece of text.
	case string(String)

	/// A list of values.
	case array([ContributionValue])

	/// Values keyed by name.
	case object([String: ContributionValue])

	// MARK: - Properties
	/// Whether the value is empty.
	public var isEmpty: Bool {
		switch self {
		case .null:
			return true
		case .string(let string):
			return string.isEmpty
		case .array(let array):
			return array.isEmpty
		case .object(let object):
			return object.isEmpty
		default:
			return false
		}
	}

	/// The value as text, when it's text or a number.
	public var stringValue: String? {
		switch self {
		case .string(let string):
			return string
		case .int(let int):
			return String(int)
		case .double(let double):
			return String(double)
		default:
			return nil
		}
	}

	/// The value as a whole number, when it holds one.
	public var intValue: Int? {
		switch self {
		case .int(let int):
			return int
		case .double(let double):
			return Int(exactly: double)
		case .string(let string):
			return Int(string)
		default:
			return nil
		}
	}

	/// The value as a number, when it holds one.
	public var doubleValue: Double? {
		switch self {
		case .int(let int):
			return Double(int)
		case .double(let double):
			return double
		case .string(let string):
			return Double(string)
		default:
			return nil
		}
	}

	/// The value as a switch, when it holds one.
	public var boolValue: Bool? {
		switch self {
		case .bool(let bool):
			return bool
		case .int(let int):
			return int != 0
		default:
			return nil
		}
	}

	/// The values of a list.
	public var arrayValue: [ContributionValue]? {
		switch self {
		case .array(let array):
			return array
		default:
			return nil
		}
	}

	/// The values of a keyed value.
	public var objectValue: [String: ContributionValue]? {
		switch self {
		case .object(let object):
			return object
		default:
			return nil
		}
	}

	// MARK: - Initializers
	public init(from decoder: Decoder) throws {
		let container = try decoder.singleValueContainer()

		if container.decodeNil() {
			self = .null
		} else if let bool = try? container.decode(Bool.self) {
			self = .bool(bool)
		} else if let int = try? container.decode(Int.self) {
			self = .int(int)
		} else if let double = try? container.decode(Double.self) {
			self = .double(double)
		} else if let string = try? container.decode(String.self) {
			self = .string(string)
		} else if let array = try? container.decode([ContributionValue].self) {
			self = .array(array)
		} else {
			self = .object(try container.decode([String: ContributionValue].self))
		}
	}

	// MARK: - Functions
	public func encode(to encoder: Encoder) throws {
		var container = encoder.singleValueContainer()

		switch self {
		case .null:
			try container.encodeNil()
		case .bool(let bool):
			try container.encode(bool)
		case .int(let int):
			try container.encode(int)
		case .double(let double):
			try container.encode(double)
		case .string(let string):
			try container.encode(string)
		case .array(let array):
			try container.encode(array)
		case .object(let object):
			try container.encode(object)
		}
	}
}
