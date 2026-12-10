//
//  CreateChildAccountRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 10/12/2026.
//  MIT License
//

import Foundation
#if canImport(UIKit)
import UIKit
#endif

#if canImport(UIKit)
/// A request that creates a child account in the authenticated user's family.
public struct CreateChildAccountRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let username: String
	private let emailAddress: String
	private let password: String
	private let profileImageData: Data?

	// MARK: - Initializers
	internal init(context: RequestContext, username: String, emailAddress: String, password: String, profileImage: UIImage?) {
		self.context = context
		self.username = username
		self.emailAddress = emailAddress
		self.password = password
		self.profileImageData = profileImage?.jpegData(compressionQuality: 0.1)
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<User> {
		let parameters: [String: Any] = [
			"username": self.username,
			"email": self.emailAddress,
			"password": self.password
		]

		var formData = KKMultipartFormData()
		if let imageData = self.profileImageData {
			formData.append(imageData, withName: "profileImage", fileName: "ProfileImage.png", mimeType: "image/png")
		}

		let request = KKRequest<ResourceCollection<User>>(
			path: KKEndpoint.Me.Family.index.endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .multipart(formData, parameters: parameters)
		)
		return try await self.context.client.send(request)
	}
}
#endif
