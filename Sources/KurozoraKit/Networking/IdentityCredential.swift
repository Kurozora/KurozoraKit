//
//  IdentityCredential.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 26/11/2026.
//  MIT License
//

import Foundation

/// A credential that confirms the user's identity for a destructive request.
internal enum IdentityCredential: Sendable {
	/// The user's password.
	case password(String)

	/// An identity token returned by Sign in with Apple.
	case appleIDToken(String)

	/// A passkey assertion encoded as WebAuthn JSON.
	case passkey(String)

	/// The request parameters that carry the credential.
	var parameters: [String: String] {
		switch self {
		case .password(let password):
			return ["password": password]
		case .appleIDToken(let appleIDToken):
			return ["siwa_token": appleIDToken]
		case .passkey(let passkey):
			return ["passkey": passkey]
		}
	}
}
