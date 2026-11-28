//
//  TwoFactorRecoveryCodesRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A request that fetches or replaces the authenticated user's recovery codes.
public struct TwoFactorRecoveryCodesRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let regenerates: Bool
	private let credential: IdentityCredential

	// MARK: - Initializers
	internal init(context: RequestContext, regenerates: Bool, credential: IdentityCredential) {
		self.context = context
		self.regenerates = regenerates
		self.credential = credential
	}

	// MARK: - Execution
	/// Executes the request and returns the recovery codes.
	public func response() async throws -> TwoFactorAuthenticationResponse {
		let endpoint: KKEndpoint.Me = self.regenerates ? .twoFactorRecoveryCodesUpdate : .twoFactorRecoveryCodes
		let request = KKRequest<TwoFactorAuthenticationResponse>(
			path: endpoint.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(self.credential.parameters)
		)
		return try await self.context.client.send(request)
	}
}
