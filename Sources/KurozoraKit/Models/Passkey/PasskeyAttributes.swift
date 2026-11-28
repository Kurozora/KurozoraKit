//
//  PasskeyAttributes.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

extension Passkey {
	/// A root object that stores information about a single passkey.
	public struct Attributes: Codable, Sendable {
		// MARK: - Properties
		/// The name of the password manager that keeps the passkey.
		public let name: String

		/// The date the passkey was added.
		public let createdAt: Date?

		/// The date the passkey was last used.
		public let lastUsedAt: Date?
	}
}
