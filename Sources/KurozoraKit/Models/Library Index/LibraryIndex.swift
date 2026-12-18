//
//  LibraryIndex.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 07/12/2026.
//  MIT License
//

import Foundation

/// A root object that stores the response to a library index request.
public struct LibraryIndexResponse: Codable, Sendable {
	// MARK: - Properties
	/// The index envelope returned by the server.
	public let data: LibraryIndexData
}

/// The data envelope of a library index response.
public struct LibraryIndexData: Codable, Sendable {
	// MARK: - Properties
	/// The rows of the library index.
	public let relationships: LibraryIndexRelationships
}

/// The relationships envelope of a library index response.
public struct LibraryIndexRelationships: Codable, Sendable {
	// MARK: - Properties
	/// The library entries of the indexed kind.
	public let entries: [LibrarySyncEntry]

	/// The trackables the entries point at.
	public let trackables: [LibrarySyncTrackable]
}
