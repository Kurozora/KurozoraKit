//
//  Passkey.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A root object that stores information about a passkey of the authenticated user.
public struct Passkey: Codable, Identifiable, Sendable {
	// MARK: - Properties
	/// The Base64URL-encoded credential ID of the passkey.
	public let id: String

	/// The type of the resource.
	public let type: String

	/// The relative link to the resource.
	public let href: String

	/// The attributes belonging to the passkey.
	public let attributes: Passkey.Attributes
}
