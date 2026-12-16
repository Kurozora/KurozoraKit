//
//  SubmitEditRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A request that submits changes to an entry, or a new entry.
public struct SubmitEditRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let path: String
	private let values: [String: ContributionValue]
	private let seenValues: [String: ContributionValue]?
	private var _note: String?
	private var _sourceURL: String?

	// MARK: - Initializers
	internal init(context: RequestContext, path: String, values: [String: ContributionValue], seenValues: [String: ContributionValue]?) {
		self.context = context
		self.path = path
		self.values = values
		self.seenValues = seenValues
	}

	// MARK: - Modifiers
	/// Sets the author's note.
	public func note(_ note: String?) -> Self {
		var copy = self
		copy._note = note
		return copy
	}

	/// Sets the link to the source of the changes.
	public func sourceURL(_ sourceURL: String?) -> Self {
		var copy = self
		copy._sourceURL = sourceURL
		return copy
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<Contribution> {
		let body = SubmitEditRequest.Body(values: self.values, seenValues: self.seenValues, note: self._note, sourceURL: self._sourceURL)
		let request = KKRequest<ResourceCollection<Contribution>>(
			path: self.path,
			method: .post,
			headers: self.context.headers,
			body: .json(try JSONEncoder().encode(body))
		)
		return try await self.context.client.send(request)
	}
}

// MARK: - Body
extension SubmitEditRequest {
	/// The body of a submission.
	fileprivate struct Body: Encodable {
		// MARK: - Properties
		/// The new value of each changed field.
		let values: [String: ContributionValue]

		/// The value of each changed field when the form opened.
		let seenValues: [String: ContributionValue]?

		/// The author's note.
		let note: String?

		/// The link to the source of the changes.
		let sourceURL: String?
	}
}
