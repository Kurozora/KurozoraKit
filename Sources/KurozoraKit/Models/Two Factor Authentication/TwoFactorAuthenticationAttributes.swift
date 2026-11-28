//
//  TwoFactorAuthenticationAttributes.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

extension TwoFactorAuthentication {
	/// A root object that stores the details of two-factor authentication.
	public struct Attributes: Codable, Sendable {
		// MARK: - Properties
		/// Whether two-factor authentication is turned on.
		public let isEnabled: Bool

		/// The key an authenticator app uses to generate verification codes.
		public let setupKey: String?

		/// The `otpauth` link that adds the setup key to an authenticator app.
		public let setupURL: String?

		/// The single-use codes that sign in without a verification code.
		public let recoveryCodes: [String]?
	}
}
