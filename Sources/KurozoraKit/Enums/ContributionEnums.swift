//
//  ContributionEnums.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

/// The set of available contribution kinds.
public enum ContributionKind: Int, Codable, Sendable {
	// MARK: - Cases
	/// A new entry.
	case create = 0

	/// Changes to an entry.
	case update = 1

	/// Removing an entry.
	case delete = 2

	/// Bringing back a removed entry.
	case restore = 3

	/// Combining two entries into one.
	case merge = 4

	/// Undoing an earlier change.
	case revert = 5
}

/// The set of available contribution statuses.
public enum ContributionStatus: Int, Codable, Sendable {
	// MARK: - Cases
	/// The contribution waits for review.
	case pending = 0

	/// Every change of the contribution is live.
	case applied = 1

	/// Some changes of the contribution are live.
	case partlyApplied = 2

	/// The contribution was turned down.
	case rejected = 3

	/// The author took the contribution back.
	case withdrawn = 4

	/// The contribution waited too long for review.
	case expired = 5
}

/// The set of available statuses of a single change.
public enum ContributionChangeStatus: Int, Codable, Sendable {
	// MARK: - Cases
	/// The change waits for review.
	case pending = 0

	/// The change is live.
	case applied = 1

	/// The change was turned down.
	case rejected = 2

	/// The author took the change back.
	case withdrawn = 3

	/// The change waited too long for review.
	case expired = 4

	/// A newer change to the same field replaced it.
	case superseded = 5
}

/// The set of available kinds of sources a contribution cites.
public enum ContributionSourceKind: Int, Codable, Sendable {
	// MARK: - Cases
	/// The entry's own official website or account.
	case official = 0

	/// A well-known reference website.
	case reference = 1

	/// Any other website.
	case unverified = 2
}

/// The set of available contributor tiers.
public enum ContributorTier: Int, Codable, Sendable {
	// MARK: - Cases
	/// A new contributor whose changes all wait for review.
	case newcomer = 0

	/// A contributor whose low-risk changes go live.
	case contributor = 1

	/// A contributor whose low and medium-risk changes go live.
	case trusted = 2
}

/// The set of available kinds of entries people can edit.
public enum ContributionEntryKind: String, Codable, Sendable {
	// MARK: - Cases
	/// A show.
	case show = "anime"

	/// A literature.
	case literature = "manga"

	/// A game.
	case game = "games"

	/// A season of a show.
	case season = "seasons"

	/// An episode of a season.
	case episode = "episodes"

	/// A person.
	case person = "people"

	/// A character.
	case character = "characters"

	/// A studio.
	case studio = "studios"

	/// A song.
	case song = "songs"

	/// A franchise.
	case franchise = "franchises"

	/// A tag.
	case tag = "tags"

	/// A genre.
	case genre = "genres"

	/// A theme.
	case theme = "themes"

	/// A staff role.
	case staffRole = "staff-roles"

	/// A language.
	case language = "languages"

	/// A platform.
	case platform = "platforms"

	/// A player.
	case player = "players"

	/// A provider.
	case provider = "providers"
}
