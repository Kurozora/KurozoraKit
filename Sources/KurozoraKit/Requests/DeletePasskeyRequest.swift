//
//  DeletePasskeyRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A request that removes a passkey from the authenticated user.
public struct DeletePasskeyRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let passkeyID: String
	private let credential: IdentityCredential

	// MARK: - Initializers
	internal init(context: RequestContext, passkeyID: String, credential: IdentityCredential) {
		self.context = context
		self.passkeyID = passkeyID
		self.credential = credential
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> KKSuccess {
		let request = KKRequest<KKSuccess>(
			path: KKEndpoint.Me.passkeyDelete(self.passkeyID).endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(self.credential.parameters)
		)
		return try await self.context.client.send(request)
	}
}
