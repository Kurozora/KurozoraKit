//
//  PasskeyRegistrationOptionsRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A request that fetches the options for adding a passkey to the authenticated user.
public struct PasskeyRegistrationOptionsRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let credential: IdentityCredential

	// MARK: - Initializers
	internal init(context: RequestContext, credential: IdentityCredential) {
		self.context = context
		self.credential = credential
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> PasskeyCreationOptionsResponse {
		let request = KKRequest<PasskeyCreationOptionsResponse>(
			path: KKEndpoint.Me.passkeyRegistrationOptions.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(self.credential.parameters)
		)
		return try await self.context.client.send(request)
	}
}
