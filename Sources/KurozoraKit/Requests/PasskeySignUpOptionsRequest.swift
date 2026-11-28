//
//  PasskeySignUpOptionsRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A request that fetches the options for creating the passkey of a new account.
public struct PasskeySignUpOptionsRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let username: String
	private let emailAddress: String

	// MARK: - Initializers
	internal init(context: RequestContext, username: String, emailAddress: String) {
		self.context = context
		self.username = username
		self.emailAddress = emailAddress
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> PasskeyCreationOptionsResponse {
		let request = KKRequest<PasskeyCreationOptionsResponse>(
			path: KKEndpoint.Users.passkeySignUpOptions.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded([
				"username": self.username,
				"email": self.emailAddress
			])
		)
		return try await self.context.client.send(request)
	}
}
