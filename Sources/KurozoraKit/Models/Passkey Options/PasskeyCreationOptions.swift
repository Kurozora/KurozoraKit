//
//  PasskeyCreationOptions.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A root object that stores the options for creating a passkey.
public struct PasskeyCreationOptions: Codable, Sendable {
	// MARK: - Properties
	/// The type of the resource.
	public let type: String

	/// The relative link to the resource.
	public let href: String

	/// The attributes belonging to the passkey creation options.
	public let attributes: PasskeyCreationOptions.Attributes
}
