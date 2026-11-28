//
//  PasskeySignUpRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation

/// A request that creates a new user account with a passkey.
public struct PasskeySignUpRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let name: String
	private let credential: String
	private let profileImageData: Data?

	// MARK: - Initializers
	internal init(context: RequestContext, name: String, credential: String, profileImageData: Data?) {
		self.context = context
		self.name = name
		self.credential = credential
		self.profileImageData = profileImageData
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> KKSuccess {
		let parameters: [String: Any] = [
			"name": self.name,
			"credential": self.credential
		]

		var formData = KKMultipartFormData()
		if let imageData = self.profileImageData {
			formData.append(imageData, withName: "profileImage", fileName: "ProfileImage.png", mimeType: "image/png")
		}

		let request = KKRequest<KKSuccess>(
			path: KKEndpoint.Users.passkeySignUp.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .multipart(formData, parameters: parameters)
		)
		return try await self.context.client.send(request)
	}
}
