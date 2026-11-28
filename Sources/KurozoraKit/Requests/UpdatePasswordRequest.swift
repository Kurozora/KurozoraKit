//
//  UpdatePasswordRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A request that changes the authenticated user's password.
public struct UpdatePasswordRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let newPassword: String
	private let newPasswordConfirmation: String
	private let credential: IdentityCredential

	// MARK: - Initializers
	internal init(context: RequestContext, newPassword: String, newPasswordConfirmation: String, credential: IdentityCredential) {
		self.context = context
		self.newPassword = newPassword
		self.newPasswordConfirmation = newPasswordConfirmation
		self.credential = credential
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> KKSuccess {
		var parameters: [String: Any] = [
			"new_password": self.newPassword,
			"new_password_confirmation": self.newPasswordConfirmation
		]
		parameters.merge(self.credential.parameters) { $1 }

		let request = KKRequest<KKSuccess>(
			path: KKEndpoint.Me.passwordUpdate.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .formURLEncoded(parameters)
		)
		return try await self.context.client.send(request)
	}
}
