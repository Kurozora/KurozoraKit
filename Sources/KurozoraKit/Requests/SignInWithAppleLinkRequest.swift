//
//  SignInWithAppleLinkRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 25/11/2026.
//  MIT License
//

import Foundation

/// A request that links Sign in with Apple to the authenticated user's account.
public struct SignInWithAppleLinkRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let token: String
	private let usesAppleEmail: Bool

	// MARK: - Initializers
	internal init(context: RequestContext, token: String, usesAppleEmail: Bool) {
		self.context = context
		self.token = token
		self.usesAppleEmail = usesAppleEmail
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> KKSuccess {
		let parameters: [String: Any] = [
			"token": self.token,
			"use_apple_email": self.usesAppleEmail ? 1 : 0
		]

		let request = KKRequest<KKSuccess>(
			path: KKEndpoint.Users.siwaLink.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(parameters)
		)
		return try await self.context.client.send(request)
	}
}
