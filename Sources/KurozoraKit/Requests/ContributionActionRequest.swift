//
//  ContributionActionRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A request that acts on a contribution.
public struct ContributionActionRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let path: String
	private let parameters: [String: KKFormValue]
	private var credential: IdentityCredential?

	// MARK: - Initializers
	internal init(context: RequestContext, path: String, parameters: [String: KKFormValue] = [:]) {
		self.context = context
		self.path = path
		self.parameters = parameters
		self.credential = nil
	}

	// MARK: - Modifiers
	/// Confirms the action with the user's password.
	public func confirmingIdentity(password: String) -> Self {
		var copy = self
		copy.credential = .password(password)
		return copy
	}

	/// Confirms the action with an identity token from Sign in with Apple.
	public func confirmingIdentity(appleIDToken: String) -> Self {
		var copy = self
		copy.credential = .appleIDToken(appleIDToken)
		return copy
	}

	/// Confirms the action with a passkey assertion.
	public func confirmingIdentity(passkey: String) -> Self {
		var copy = self
		copy.credential = .passkey(passkey)
		return copy
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> KKSuccess {
		var parameters: [String: Any] = self.parameters.mapValues(\.value)
		parameters.merge(self.credential?.parameters ?? [:]) { $1 }

		let request = KKRequest<KKSuccess>(
			path: self.path,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(parameters)
		)
		return try await self.context.client.send(request)
	}
}
