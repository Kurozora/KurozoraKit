//
//  EditableMatchesRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A request that searches the records a field of an entry can pick.
public struct EditableMatchesRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let kind: ContributionEntryKind
	private let entryID: String
	private let field: String
	private let column: String?
	private let query: String

	// MARK: - Initializers
	internal init(context: RequestContext, kind: ContributionEntryKind, entryID: String, field: String, column: String?, query: String) {
		self.context = context
		self.kind = kind
		self.entryID = entryID
		self.field = field
		self.column = column
		self.query = query
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<EditableMatch> {
		var query: [String: Any] = [
			"field": self.field,
			"query": self.query
		]

		if let column = self.column {
			query["column"] = column
		}

		let request = KKRequest<ResourceCollection<EditableMatch>>(
			path: KKEndpoint.Contributions.editSearch(self.kind, self.entryID).endpointValue,
			method: .get,
			headers: self.context.headers,
			query: query
		)
		return try await self.context.client.send(request)
	}
}
