//
//  PasskeyCreationOptionsAttributes.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

extension PasskeyCreationOptions {
	/// A root object that stores the WebAuthn options a passkey registration answers.
	public struct Attributes: Codable, Sendable {
		// MARK: - Properties
		/// The Base64URL-encoded challenge the new passkey signs.
		public let challenge: String

		/// The service the passkey belongs to.
		public let relyingParty: PasskeyCreationOptions.RelyingParty

		/// The account the passkey belongs to.
		public let user: PasskeyCreationOptions.User

		/// The passkeys the account already has.
		public let excludeCredentials: [PasskeyOptions.Credential]

		/// The number of milliseconds the user has to answer.
		public let timeout: Int?

		// MARK: - CodingKeys
		enum CodingKeys: String, CodingKey {
			case challenge
			case relyingParty = "rp"
			case user
			case excludeCredentials
			case timeout
		}

		// MARK: - Initializers
		public init(from decoder: any Decoder) throws {
			let container = try decoder.container(keyedBy: CodingKeys.self)
			self.challenge = try container.decode(String.self, forKey: .challenge)
			self.relyingParty = try container.decode(PasskeyCreationOptions.RelyingParty.self, forKey: .relyingParty)
			self.user = try container.decode(PasskeyCreationOptions.User.self, forKey: .user)
			self.excludeCredentials = try container.decodeIfPresent([PasskeyOptions.Credential].self, forKey: .excludeCredentials) ?? []
			self.timeout = try container.decodeIfPresent(Int.self, forKey: .timeout)
		}
	}

	/// A root object that stores the service a passkey belongs to.
	public struct RelyingParty: Codable, Sendable {
		// MARK: - Properties
		/// The domain the passkey belongs to.
		public let id: String

		/// The name of the service.
		public let name: String
	}

	/// A root object that stores the account a passkey belongs to.
	public struct User: Codable, Sendable {
		// MARK: - Properties
		/// The Base64URL-encoded user handle of the account.
		public let id: String

		/// The name of the account.
		public let name: String

		/// The display name of the account.
		public let displayName: String
	}
}
