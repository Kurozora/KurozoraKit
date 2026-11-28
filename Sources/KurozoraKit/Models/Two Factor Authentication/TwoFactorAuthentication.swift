//
//  TwoFactorAuthentication.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A root object that stores the two-factor authentication state of the authenticated user.
public struct TwoFactorAuthentication: Codable, Sendable {
	// MARK: - Properties
	/// The type of the resource.
	public let type: String

	/// The attributes belonging to the two-factor authentication.
	public let attributes: TwoFactorAuthentication.Attributes
}
