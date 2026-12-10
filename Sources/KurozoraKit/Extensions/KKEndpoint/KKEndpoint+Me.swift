//
//  KKEndpoint+Me.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 18/08/2020.
//  MIT License
//

import Foundation

// MARK: - Access Tokens
extension KKEndpoint.Me {
	/// The set of available Access Token API endpoint types.
	internal enum AccessTokens {
		// MARK: - Cases
		/// The endpoint to the authenticated user's access tokens.
		case index

		/// The endpoint to the details of an access token.
		case details(_ accessToken: String)

		/// The endpoint to update an access token.
		case update(_ accessToken: String)

		/// The endpoint to delete an access token.
		case delete(_ accessToken: String)

		/// The endpoint to delete multiple, or all, access tokens.
		case deleteMultiple

		// MARK: - Properties
		/// The endpoint value of the Access Tokens API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "me/access-tokens"
			case .details(let sessionID):
				return "me/access-tokens/\(sessionID)"
			case .update(let sessionID):
				return "me/access-tokens/\(sessionID)/update"
			case .delete(let sessionID):
				return "me/access-tokens/\(sessionID)/delete"
			case .deleteMultiple:
				return "me/access-tokens/delete"
			}
		}
	}
}

// MARK: - Episodes
extension KKEndpoint.Me {
	/// The set of available Episodes API endpoint types.
	internal enum Episodes {
		// MARK: - Cases
		/// The endpoint to the authenticated user's up next episodes.
		case upNext

		/// The endpoint to update the watch status of the authenticated user's episodes.
		case watched

		/// The endpoint to get or add the authenticated user's episode viewings.
		case viewings

		/// The endpoint to update the authenticated user's episode viewings.
		case updateViewings

		/// The endpoint to delete the authenticated user's episode viewings.
		case deleteViewings

		// MARK: - Properties
		/// The endpoint value of the Episodes API type.
		var endpointValue: String {
			switch self {
			case .upNext:
				return "me/episodes/up-next"
			case .watched:
				return "me/episodes/watched"
			case .viewings:
				return "me/episodes/viewings"
			case .updateViewings:
				return "me/episodes/viewings/update"
			case .deleteViewings:
				return "me/episodes/viewings/delete"
			}
		}
	}
}

// MARK: - Email
extension KKEndpoint.Me {
	/// The set of available Email API endpoint types.
	internal enum Email {
		// MARK: - Cases
		/// The endpoint to send a new email verification link.
		case verificationNotification

		// MARK: - Properties
		/// The endpoint value of the Email API type.
		var endpointValue: String {
			switch self {
			case .verificationNotification:
				return "me/email/verification-notification"
			}
		}
	}
}

// MARK: - Family
extension KKEndpoint.Me {
	/// The set of available Family API endpoint types.
	internal enum Family {
		// MARK: - Cases
		/// The endpoint to the authenticated user's child accounts.
		case index

		/// The endpoint to invite an account to the authenticated user's family.
		case invite

		/// The endpoint to update a child account.
		case update(_ userIdentity: UserIdentity)

		/// The endpoint to disconnect a child account.
		case disconnect(_ userIdentity: UserIdentity)

		// MARK: - Properties
		/// The endpoint value of the Family API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "me/family"
			case .invite:
				return "me/family/invite"
			case .update(let userIdentity):
				return "me/family/\(userIdentity.id)/update"
			case .disconnect(let userIdentity):
				return "me/family/\(userIdentity.id)/disconnect"
			}
		}
	}
}

// MARK: - Favorites
extension KKEndpoint.Me {
	/// The set of available Favorites API endpoint types.
	internal enum Favorites {
		// MARK: - Cases
		/// The endpoint to the authenticated user's favorites list.
		case index

		/// The endpoint to get, add or remove shows from the authenticated user's favorites list.
		case update

		// MARK: - Properties
		/// The endpoint value of the Favorites API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "me/favorites"
			case .update:
				return "me/favorites"
			}
		}
	}
}

// MARK: - Feed
extension KKEndpoint.Me {
	/// The set of available Feed Messages API endpoint types.
	internal enum Feed {
		// MARK: - Cases
		/// The endpoint to the authenticated user's feed messages list.
		case messages

		// MARK: - Properties
		/// The endpoint value of the Feed Messages API type.
		var endpointValue: String {
			switch self {
			case .messages:
				return "me/feed-messages"
			}
		}
	}
}

// MARK: - Library
extension KKEndpoint.Me {
	/// The set of available Library API endpoint types.
	internal enum Library {
		// MARK: - Cases
		/// The endpoint to get models/add models to the authenticated user's library.
		case index

		/// The endpoint to update a model in the authenticated user's library.
		case update

		/// The endpoint to delete a model from the authenticated user's library.
		case delete

		/// The endpoint to clear the authenticated user's library.
		case clear

		/// The endpoint to fetch the cursor-based delta sync of the authenticated user's library.
		case sync

		/// The endpoint to import an exported MyAnimeList file into the  authenticated user's library.
		case malImport

		/// The endpoint to import an exported library file into the  authenticated user's library.
		case `import`

		// MARK: - Properties
		/// The endpoint value of the Library API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "me/library"
			case .update:
				return "me/library/update"
			case .delete:
				return "me/library/delete"
			case .clear:
				return "me/library/clear"
			case .sync:
				return "me/library/sync"
			case .malImport:
				return "me/library/mal-import"
			case .`import`:
				return "me/library/import"
			}
		}
	}
}

// MARK: - Library Embeds
extension KKEndpoint.Me {
	/// The set of available Library Embeds API endpoint types.
	internal enum LibraryEmbeds {
		// MARK: - Cases
		/// The endpoint to the authenticated user's library embeds.
		case index

		/// The endpoint to the details of a library embed.
		case details(_ libraryEmbedID: String)

		/// The endpoint to update a library embed.
		case update(_ libraryEmbedID: String)

		/// The endpoint to delete a library embed.
		case delete(_ libraryEmbedID: String)

		// MARK: - Properties
		/// The endpoint value of the Library Embeds API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "me/library/embeds"
			case .details(let libraryEmbedID):
				return "me/library/embeds/\(libraryEmbedID)"
			case .update(let libraryEmbedID):
				return "me/library/embeds/\(libraryEmbedID)/update"
			case .delete(let libraryEmbedID):
				return "me/library/embeds/\(libraryEmbedID)/delete"
			}
		}
	}
}

// MARK: - Notifications
extension KKEndpoint.Me {
	/// The set of available Notifications API endpoint types.
	internal enum Notifications {
		// MARK: - Cases
		/// The endpoint to the authenticated user's notification list.
		case index

		/// The endpoint to the details of a notification.
		case details(_ notificationIdentity: KurozoraItem)

		/// The endpoint to delete one, multiple, or all notifications.
		case delete

		/// The endpoint to update a notification.
		case update

		// MARK: - Properties
		/// The endpoint value of the Notifications API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "me/notifications"
			case .details(let notificationID):
				return "me/notifications/\(notificationID.id)"
			case .delete:
				return "me/notifications/delete"
			case .update:
				return "me/notifications/update"
			}
		}
	}
}

// MARK: - Recap
extension KKEndpoint.Me {
	/// The set of available Recap API endpoints types.
	internal enum Recap {
		// MARK: - Cases
		/// The endpoint to the recap page.
		case index

		/// The endpoint to the details of a recap page.
		case details(_ year: String, _ month: String)

		/// The endpoint to the stats of a recap page.
		case stats(_ year: String, _ month: String)

		// MARK: - Properties
		/// The endpoint value of the Recap API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "me/recap"
			case .details(let year, let month):
				return "me/recap/\(year)/\(month)"
			case .stats(let year, let month):
				return "me/recap/\(year)/\(month)/stats"
			}
		}
	}
}

// MARK: - Digest
extension KKEndpoint.Me {
	/// The set of available Digest API endpoint types.
	internal enum Digest {
		// MARK: - Cases
		/// The endpoint to the authenticated user's weekly digest.
		case index

		// MARK: - Properties
		/// The endpoint value of the Digest API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "me/digest"
			}
		}
	}
}

// MARK: - Reminders
extension KKEndpoint.Me {
	/// The set of available Reminders API endpoint types.
	internal enum Reminders {
		// MARK: - Cases
		/// The endpoint to the authenticated user's reminders list.
		case index

		/// The endpoint to add or remove shows from the authenticated user's reminders list.
		case update

		/// The endpoint to download the authenticated user's reminders list calendar.
		case download

		// MARK: - Properties
		/// The endpoint value of the Reminder Show API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "me/reminders"
			case .update:
				return "me/reminders"
			case .download:
				return "me/reminders/download"
			}
		}
	}
}

// MARK: - Sessions
extension KKEndpoint.Me {
	/// The set of available Sessions API endpoint types.
	internal enum Sessions {
		// MARK: - Cases
		/// The endpoint to the authenticated user's sessions.
		case index

		/// The endpoint to the details of a session.
		case details(_ sessionIdentity: SessionIdentity)

		/// The endpoint to delete a session.
		case delete(_ sessionIdentity: SessionIdentity)

		/// The endpoint to delete multiple, or all, sessions.
		case deleteMultiple

		// MARK: - Properties
		/// The endpoint value of the Sessions API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "me/sessions"
			case .details(let sessionIdentity):
				return "me/sessions/\(sessionIdentity.id)"
			case .delete(let sessionIdentity):
				return "me/sessions/\(sessionIdentity.id)/delete"
			case .deleteMultiple:
				return "me/sessions/delete"
			}
		}
	}
}
