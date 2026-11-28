//
//  EnableTwoFactorRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A request that starts setting up two-factor authentication for the authenticated user.
public struct EnableTwoFactorRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let credential: IdentityCredential

	// MARK: - Initializers
	internal init(context: RequestContext, credential: IdentityCredential) {
		self.context = context
		self.credential = credential
	}

	// MARK: - Execution
	/// Executes the request and returns the setup key.
	public func response() async throws -> TwoFactorAuthenticationResponse {
		let request = KKRequest<TwoFactorAuthenticationResponse>(
			path: KKEndpoint.Me.twoFactorEnable.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(self.credential.parameters)
		)
		return try await self.context.client.send(request)
	}
}
