//
//  DisconnectChildAccountRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 10/12/2026.
//  MIT License
//

import Foundation

/// A request that disconnects a child account from the authenticated user's family.
public struct DisconnectChildAccountRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let userIdentity: UserIdentity
	private let credential: IdentityCredential

	// MARK: - Initializers
	internal init(context: RequestContext, userIdentity: UserIdentity, credential: IdentityCredential) {
		self.context = context
		self.userIdentity = userIdentity
		self.credential = credential
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> KKSuccess {
		let request = KKRequest<KKSuccess>(
			path: KKEndpoint.Me.Family.disconnect(self.userIdentity).endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(self.credential.parameters)
		)
		return try await self.context.client.send(request)
	}
}
