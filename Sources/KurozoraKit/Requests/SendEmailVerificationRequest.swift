//
//  SendEmailVerificationRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 10/12/2026.
//  MIT License
//

import Foundation

/// A request that sends a new email verification link to the authenticated user.
public struct SendEmailVerificationRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext

	// MARK: - Initializers
	internal init(context: RequestContext) {
		self.context = context
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> KKSuccess {
		let request = KKRequest<KKSuccess>(
			path: KKEndpoint.Me.Email.verificationNotification.endpointValue,
			method: .post,
			headers: self.context.headers
		)
		return try await self.context.client.send(request)
	}
}
