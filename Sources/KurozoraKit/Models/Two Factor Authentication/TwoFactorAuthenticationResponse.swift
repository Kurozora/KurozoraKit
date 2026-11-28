//
//  TwoFactorAuthenticationResponse.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A root object that stores information about a two-factor authentication response.
public struct TwoFactorAuthenticationResponse: Codable, Sendable {
	// MARK: - Properties
	/// The data included in the response for a two-factor authentication request.
	public let data: [TwoFactorAuthentication]
}
