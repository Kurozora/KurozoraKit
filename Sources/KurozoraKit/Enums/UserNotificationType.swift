//
//  UserNotificationType.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 04/08/2022.
//  MIT License
//

/// The set of available user notification types.
///
/// - `session`: the notification has a `session` type and thus has the sessions style.
/// - `follower`: the notification has a `follower` type and thus has the follower style.
/// - `feedMessageReply`: the notification has a `feedMessageReply` type and thus has the message style.
/// - `feedMessageReShare`: the notification has a `feedMessageReShare` type and thus has the message style.
/// - `userMention`: the notification has a `userMention` type and thus has the mention style.
/// - `newEpisode`: the notification has a `newEpisode` type and thus has the episode style.
/// - `newEpisodes`: the notification has a `newEpisodes` type and thus has the episode style.
/// - `libraryImportFinished`: the notification has a `libraryImportFinished` type and thus has the import style.
/// - `subscriptionStatus`: the notification has a `subscriptionStatus` type and thus has the subscription style.
/// - `userTimedOut`: the notification has a `userTimedOut` type and thus has the moderation style.
/// - `userTimeoutExpired`: the notification has a `userTimeoutExpired` type and thus has the moderation style.
/// - `newDigest`: the notification has a `newDigest` type and thus has the digest style.
/// - `other`: the notification has no specific type and thus has the default style.
///
/// - Tag: UserNotificationType
public enum UserNotificationType: String, Codable, Sendable {
	// MARK: - Cases
	/// Indicates that the notification has a `session` type and thus has the sessions style.
	case session = "NewSession"

	/// Indicates that the notification has a `follower` type and thus has the follower style.
	case follower = "NewFollower"

	/// Indicates that the notification has a `feedMessageReply` type and thus has the message style.
	case feedMessageReply = "NewFeedMessageReply"

	/// Indicates that the notification has a `feedMessageReShare` type and thus has the message style.
	case feedMessageReShare = "NewFeedMessageReShare"

	/// Indicates that the notification has a `userMention` type and thus has the mention style.
	case userMention = "NewUserMention"

	/// Indicates that the notification has a `newEpisode` type and thus has the episode style.
	case newEpisode = "NewEpisode"

	/// Indicates that the notification has a `newEpisodes` type and thus has the episode style.
	case newEpisodes = "NewEpisodes"

	/// Indicates that the notification has a `libraryImportFinished` type and thus has the import style.
	case libraryImportFinished = "LibraryImportFinished"

	/// Indicates that the notification has a `subscriptionStatus` type and thus has the subscription style.
	case subscriptionStatus = "SubscriptionStatus"

	/// Indicates that the notification has a `userTimedOut` type and thus has the moderation style.
	case userTimedOut = "UserTimedOut"

	/// Indicates that the notification has a `userTimeoutExpired` type and thus has the moderation style.
	case userTimeoutExpired = "UserTimeoutExpired"

	/// Indicates that the notification has a `newDigest` type and thus has the digest style.
	case newDigest = "NewDigest"

	/// Indicates that a contribution of the user was reviewed.
	case contributionReviewed = "ContributionReviewed"

	/// Indicates that the notification has no specific type and thus has the default style.
	case other

	// MARK: - Initializers
	public init(from decoder: Decoder) throws {
		let container = try decoder.singleValueContainer()
		let rawValue = try container.decode(String.self)
		self = UserNotificationType(rawValue: rawValue) ?? .other
	}
}
