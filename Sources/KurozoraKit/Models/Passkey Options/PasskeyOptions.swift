//
//  PasskeyOptions.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A root object that stores the options for confirming it's the authenticated user with a passkey.
public struct PasskeyOptions: Codable, Sendable {
	// MARK: - Properties
	/// The type of the resource.
	public let type: String

	/// The relative link to the resource.
	public let href: String

	/// The attributes belonging to the passkey options.
	public let attributes: PasskeyOptions.Attributes
}
