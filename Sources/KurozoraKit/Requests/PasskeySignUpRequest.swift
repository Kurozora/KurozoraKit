//
//  PasskeySignUpRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 28/11/2026.
//  MIT License
//

import Foundation
#if canImport(UIKit)
import UIKit
#endif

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
	/// Creates the account and signs it in.
	///
	/// - Returns: A ``SignInResponse`` describing the authenticated session.
	/// - Throws: An ``APIError`` if the request fails or the response cannot be interpreted.
	@MainActor
	public func response() async throws -> SignInResponse {
		#if !canImport(UIKit) || os(watchOS)
		let parameters: [String: Any] = [
			"name": self.name,
			"credential": self.credential
		]
		#else
		let parameters: [String: Any] = [
			"name": self.name,
			"credential": self.credential,
			"platform": UIDevice.commonSystemName,
			"platform_version": UIDevice.current.systemVersion,
			"device_vendor": "Apple",
			"device_model": UIDevice.modelName
		]
		#endif

		var formData = KKMultipartFormData()
		if let imageData = self.profileImageData {
			formData.append(imageData, withName: "profileImage", fileName: "ProfileImage.png", mimeType: "image/png")
		}

		let request = KKRequest<SignInAttemptResponse>(
			path: KKEndpoint.Users.passkeySignUp.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .multipart(formData, parameters: parameters)
		)
		let response = try await self.context.client.send(request)

		if let token = response.authenticationToken, let users = response.data {
			self.context.applySignIn(token: token, user: users.first)
			return SignInResponse(data: users, authenticationToken: token)
		}

		throw APIError(
			message: "The service returned an unexpected sign-up response.",
			response: nil,
			request: nil
		)
	}
}
