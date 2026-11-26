//
//  PasskeyOptionsAttributes.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

extension PasskeyOptions {
	/// A root object that stores the WebAuthn options a passkey assertion answers.
	public struct Attributes: Codable, Sendable {
		// MARK: - Properties
		/// The Base64URL-encoded challenge the passkey signs.
		public let challenge: String

		/// The domain the passkeys belong to.
		public let relyingPartyID: String

		/// The passkeys the user can confirm with.
		public let allowCredentials: [PasskeyOptions.Credential]

		/// The number of milliseconds the user has to answer.
		public let timeout: Int?

		/// Whether the passkey must verify the user with biometrics or a passcode.
		public let userVerification: String?

		// MARK: - CodingKeys
		enum CodingKeys: String, CodingKey {
			case challenge
			case relyingPartyID = "rpId"
			case allowCredentials
			case timeout
			case userVerification
		}
	}

	/// A root object that stores the identity of a passkey the user can confirm with.
	public struct Credential: Codable, Sendable {
		// MARK: - Properties
		/// The Base64URL-encoded credential ID of the passkey.
		public let id: String

		/// The type of the credential.
		public let type: String
	}
}
