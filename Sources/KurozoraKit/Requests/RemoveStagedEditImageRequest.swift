//
//  RemoveStagedEditImageRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A request that deletes an image uploaded for an edit of an entry.
public struct RemoveStagedEditImageRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let kind: ContributionEntryKind
	private let entryID: String
	private let uuid: String

	// MARK: - Initializers
	internal init(context: RequestContext, kind: ContributionEntryKind, entryID: String, uuid: String) {
		self.context = context
		self.kind = kind
		self.entryID = entryID
		self.uuid = uuid
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> KKSuccess {
		let request = KKRequest<KKSuccess>(
			path: KKEndpoint.Contributions.editImage(self.kind, self.entryID, self.uuid).endpointValue,
			method: .delete,
			headers: self.context.headers
		)
		return try await self.context.client.send(request)
	}
}
