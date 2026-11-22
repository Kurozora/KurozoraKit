//
//  ViewingDatePrecision.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 22/11/2026.
//  MIT License
//

/// The set of available viewing date precisions.
///
/// - Tag: ViewingDatePrecision
public enum ViewingDatePrecision: Int, Codable, CaseIterable, Sendable {
	// MARK: - Cases
	/// Indicates the viewing's date and time are known.
	case exact = 0

	/// Indicates only the viewing's day is known.
	case day = 1

	/// Indicates the viewing's date is unknown.
	case unknown = 2
}
