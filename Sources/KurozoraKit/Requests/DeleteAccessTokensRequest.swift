//
//  DeleteAccessTokensRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/06/2026.
//  MIT License
//

import Foundation

/// A request that deletes multiple, or all, of the authenticated user's access tokens.
public struct DeleteAccessTokensRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let accessTokens: [AccessToken]
	private let deleteAll: Bool
	private let credential: IdentityCredential

	// MARK: - Initializers
	internal init(context: RequestContext, accessTokens: [AccessToken], credential: IdentityCredential) {
		self.context = context
		self.accessTokens = accessTokens
		self.deleteAll = false
		self.credential = credential
	}

	internal init(context: RequestContext, deleteAll: Bool, credential: IdentityCredential) {
		self.context = context
		self.accessTokens = []
		self.deleteAll = deleteAll
		self.credential = credential
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> KKSuccess {
		var parameters: [String: Any] = [
			"identities": self.deleteAll ? "all" : self.accessTokens.map { $0.id.rawValue }.joined(separator: ",")
		]
		parameters.merge(self.credential.parameters) { $1 }

		let request = KKRequest<KKSuccess>(
			path: KKEndpoint.Me.AccessTokens.deleteMultiple.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(parameters)
		)
		return try await self.context.client.send(request)
	}
}
