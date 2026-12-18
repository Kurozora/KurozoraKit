//
//  LenientInt.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 25/10/2026.
//  MIT License
//

import Foundation

// TODO: Delete this file once the next forced update ships.
/// An integer that decodes from either a number or a numeric string.
@propertyWrapper
public struct LenientInt: Sendable {
	// MARK: - Properties
	/// The decoded integer.
	public var wrappedValue: Int?

	// MARK: - Initializers
	/// Creates a lenient integer with the given value.
	public init(wrappedValue: Int?) {
		self.wrappedValue = wrappedValue
	}
}

// MARK: - Codable
extension LenientInt: Codable {
	public init(from decoder: Decoder) throws {
		let container = try decoder.singleValueContainer()

		if let integer = try? container.decode(Int.self) {
			self.wrappedValue = integer
		} else if let string = try? container.decode(String.self) {
			self.wrappedValue = Int(string)
		} else {
			self.wrappedValue = nil
		}
	}

	public func encode(to encoder: any Encoder) throws {
		var container = encoder.singleValueContainer()
		try container.encode(self.wrappedValue)
	}
}

// MARK: - KeyedDecodingContainer
extension KeyedDecodingContainer {
	/// Decodes a lenient integer from a key that may be absent.
	func decode(_ type: LenientInt.Type, forKey key: Key) throws -> LenientInt {
		return try self.decodeIfPresent(type, forKey: key) ?? LenientInt(wrappedValue: nil)
	}
}
