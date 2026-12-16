//
//  StageEditImageRequest.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// A request that uploads an image an edit of an entry can add.
public struct StageEditImageRequest: Sendable {
	// MARK: - Properties
	private let context: RequestContext
	private let kind: ContributionEntryKind
	private let entryID: String
	private let collection: MediaCollection
	private let imageData: Data
	private let mimeType: String
	private let progressHandler: (@MainActor @Sendable (Double) -> Void)?

	// MARK: - Initializers
	internal init(context: RequestContext, kind: ContributionEntryKind, entryID: String, collection: MediaCollection, imageData: Data, mimeType: String, progressHandler: (@MainActor @Sendable (Double) -> Void)? = nil) {
		self.context = context
		self.kind = kind
		self.entryID = entryID
		self.collection = collection
		self.imageData = imageData
		self.mimeType = mimeType
		self.progressHandler = progressHandler
	}

	// MARK: - Builders
	/// Attaches an upload-progress callback to the request.
	///
	/// - Parameter handler: A closure invoked on the main actor with values in `0...1`.
	///
	/// - Returns: A new request configured to forward progress updates to `handler`.
	public func onProgress(_ handler: @escaping @MainActor @Sendable (Double) -> Void) -> StageEditImageRequest {
		return StageEditImageRequest(context: self.context, kind: self.kind, entryID: self.entryID, collection: self.collection, imageData: self.imageData, mimeType: self.mimeType, progressHandler: handler)
	}

	// MARK: - Execution
	/// Executes the request and returns the decoded response.
	public func response() async throws -> ResourceCollection<EditableImage> {
		var formData = KKMultipartFormData()
		let fileExtension = self.mimeType.split(separator: "/").last.map(String.init) ?? "png"
		formData.append(self.imageData, withName: "image", fileName: "Image.\(fileExtension)", mimeType: self.mimeType)

		let request = KKRequest<ResourceCollection<EditableImage>>(
			path: KKEndpoint.Contributions.editImages(self.kind, self.entryID).endpointValue,
			method: .post,
			headers: self.context.headers,
			body: .multipart(formData, parameters: ["collection": self.collection.rawValue])
		)
		return try await self.context.client.send(request, onUploadProgress: self.progressHandler)
	}
}
