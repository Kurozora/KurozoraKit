//
//  LockableField.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A field of an entry a lock can cover.
public struct LockableField: Codable, Hashable, Sendable {
	// MARK: - Properties
	/// The key of the field, empty for the whole entry.
	public let key: String?

	/// The name of the field.
	public let name: String
}
