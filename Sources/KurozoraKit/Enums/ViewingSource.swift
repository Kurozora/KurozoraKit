//
//  ViewingSource.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 22/11/2026.
//  MIT License
//

/// The set of available viewing sources.
///
/// - Tag: ViewingSource
public enum ViewingSource: Int, Codable, CaseIterable, Sendable {
	// MARK: - Cases
	/// Indicates the viewing's source is unknown.
	case unknown = 0

	/// Indicates the viewing was marked by the user.
	case manual = 1

	/// Indicates the viewing was scrobbled while streaming.
	case scrobble = 2

	/// Indicates the viewing was imported.
	case `import` = 3
}
