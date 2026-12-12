//
//  EpisodeViewingAttributes.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 22/11/2026.
//  MIT License
//

import Foundation

extension EpisodeViewing {
	/// The attributes of an episode viewing.
	public struct Attributes: Codable, Sendable {
		// MARK: - Properties
		/// The date the episode was watched.
		public let watchedAt: Date?

		/// The date a viewing without a known date was logged.
		public let loggedAt: Date?

		/// The precision of the viewing's date.
		public let datePrecision: ViewingDatePrecision

		/// The source the viewing was recorded from.
		public let source: ViewingSource
	}
}
