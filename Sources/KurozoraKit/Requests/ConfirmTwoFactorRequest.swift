//
//  ConfirmTwoFactorRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A request that finishes setting up two-factor authentication for the authenticated user.
public struct ConfirmTwoFactorRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let code: String

	// MARK: - Initializers
	internal init(context: RequestContext, code: String) {
		self.context = context
		self.code = code
	}

	// MARK: - Execution
	/// Executes the request and returns the recovery codes.
	public func response() async throws -> TwoFactorAuthenticationResponse {
		let request = KKRequest<TwoFactorAuthenticationResponse>(
			path: KKEndpoint.Me.twoFactorConfirm.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(["code": self.code])
		)
		return try await self.context.client.send(request)
	}
}
