//
//  KKEndpoint.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 10/03/2020.
//  MIT License
//

import Foundation

/// The namespace that contains the Kurozora API endpoints.
internal enum KKEndpoint {}

// MARK: - Explore
extension KKEndpoint {
	/// The set of available Explore API endpoints types.
	internal enum Explore {
		// MARK: - Cases
		/// The endpoint to the explore page.
		case index

		/// The endpoint to the details of an explore page.
		case details(_ exploreCategoryIdentity: ExploreCategoryIdentity)

		// MARK: - Properties
		/// The endpoint value of the Explore API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "explore"
			case .details(let exploreCategoryIdentity):
				return "explore/\(exploreCategoryIdentity.id)"
			}
		}
	}
}

// MARK: - Broadcasting
extension KKEndpoint {
	/// The set of available Broadcasting API endpoints.
	internal enum Broadcasting {
		// MARK: - Cases
		/// The endpoint that signs a private-channel subscription for the authenticated user.
		case auth

		// MARK: - Properties
		/// The endpoint value of the Broadcasting API type.
		var endpointValue: String {
			switch self {
			case .auth:
				return "broadcasting/auth"
			}
		}
	}
}

// MARK: - Misc
extension KKEndpoint {
	/// The set of available Misc API endpoints types.
	internal enum Misc {
		// MARK: - Cases
		/// The endpoint to info.
		case info

		/// The endpoint to settings.
		case settings

		// MARK: - Properties
		/// The endpoint value of the Misc API type.
		var endpointValue: String {
			switch self {
			case .info:
				return "info"
			case .settings:
				return "settings"
			}
		}
	}
}

// MARK: - Cast
extension KKEndpoint {
	/// The set of available Cast API endpoints.
	internal enum Cast {
		// MARK: - Cases
		/// The endpoint to the show cast index.
		case showCastIndex

		/// The endpoint to the details of a show cast.
		case showCast(_ castIdentity: CastIdentity)

		/// The endpoint to the literature cast index.
		case literatureCastIndex

		/// The endpoint to the details of a literature cast.
		case literatureCast(_ castIdentity: CastIdentity)

		/// The endpoint to the game cast index.
		case gameCastIndex

		/// The endpoint to the details of a game cast.
		case gameCast(_ castIdentity: CastIdentity)

		// MARK: - Properties
		/// The endpoint value of the Cast API type.
		var endpointValue: String {
			switch self {
			case .showCastIndex:
				return "show-cast"
			case .showCast(let castIdentity):
				return "show-cast/\(castIdentity.id)"
			case .literatureCastIndex:
				return "literature-cast"
			case .literatureCast(let castIdentity):
				return "literature-cast/\(castIdentity.id)"
			case .gameCastIndex:
				return "game-cast"
			case .gameCast(let castIdentity):
				return "game-cast/\(castIdentity.id)"
			}
		}
	}
}

// MARK: - Characters
extension KKEndpoint {
	/// The set of available Characters API endpoints.
	internal enum Characters {
		// MARK: - Cases
		/// The endpoint to the index of characters.
		case index

		/// The endpoint to the details of a character.
		case details(_ characterIdentity: CharacterIdentity)

		/// The endpoint to the people belonging to a character.
		case people(_ characterIdentity: CharacterIdentity)

		/// The endpoint to the episodes a character appears in.
		case episodes(_ characterIdentity: CharacterIdentity)

		/// The endpoint to the games belonging to a character.
		case games(_ characterIdentity: CharacterIdentity)

		/// The endpoint to the literatures belonging to a character.
		case literatures(_ characterIdentity: CharacterIdentity)

		/// The endpoint to the shows belonging to a character.
		case shows(_ characterIdentity: CharacterIdentity)

		/// The endpoint to the reviews belonging to a character.
		case reviews(_ characterIdentity: CharacterIdentity)

		/// The endpoint to leave a rating on a character.
		case rate(_ characterIdentity: CharacterIdentity)

		/// The endpoint to delete a character rating.
		case deleteRating(_ characterIdentity: CharacterIdentity)

		// MARK: - Properties
		/// The endpoint value of the Characters API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "characters"
			case .details(let characterIdentity):
				return "characters/\(characterIdentity.id)"
			case .people(let characterIdentity):
				return "characters/\(characterIdentity.id)/people"
			case .episodes(let characterIdentity):
				return "characters/\(characterIdentity.id)/episodes"
			case .games(let characterIdentity):
				return "characters/\(characterIdentity.id)/games"
			case .literatures(let characterIdentity):
				return "characters/\(characterIdentity.id)/literatures"
			case .shows(let characterIdentity):
				return "characters/\(characterIdentity.id)/anime"
			case .reviews(let characterIdentity):
				return "characters/\(characterIdentity.id)/reviews"
			case .rate(let characterIdentity):
				return "characters/\(characterIdentity.id)/rate"
			case .deleteRating(let characterIdentity):
				return "characters/\(characterIdentity.id)/rate"
			}
		}
	}
}

// MARK: - Episodes
extension KKEndpoint {
	/// The set of available Episodes API endpoints.
	internal enum Episodes {
		// MARK: - Cases
		/// The endpoint to the index of episodes.
		case index

		/// The endpoint to the details of an episode.
		case details(_ episodeIdentity: EpisodeIdentity)

		/// The endpoint to the cast of an episode.
		case cast(_ episodeIdentity: EpisodeIdentity)

		/// The endpoint to the languages the cast of an episode is voiced in.
		case castLanguages(_ episodeIdentity: EpisodeIdentity)

		/// The endpoint to the staff of an episode.
		case staff(_ episodeIdentity: EpisodeIdentity)

		/// The endpoint to the suggestions of an episode.
		case suggestions(_ episodeIdentity: EpisodeIdentity)

		/// The endpoint to update the watch status of an episode.
		case watched(_ episodeIdentity: EpisodeIdentity)

		/// The endpoint to leave a rating on an episode.
		case rate(_ episodeIdentity: EpisodeIdentity)

		/// The endpoint to the reviews belonging to an episode.
		case reviews(_ episodeIdentity: EpisodeIdentity)

		// MARK: - Properties
		/// The endpoint value of the Episodes API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "episodes"
			case .details(let episodeIdentity):
				return "episodes/\(episodeIdentity.id)"
			case .cast(let episodeIdentity):
				return "episodes/\(episodeIdentity.id)/cast"
			case .castLanguages(let episodeIdentity):
				return "episodes/\(episodeIdentity.id)/cast-languages"
			case .staff(let episodeIdentity):
				return "episodes/\(episodeIdentity.id)/staff"
			case .suggestions(let episodeIdentity):
				return "episodes/\(episodeIdentity.id)/suggestions"
			case .watched(let episodeIdentity):
				return "episodes/\(episodeIdentity.id)/watched"
			case .rate(let episodeIdentity):
				return "episodes/\(episodeIdentity.id)/rate"
			case .reviews(let episodeIdentity):
				return "episodes/\(episodeIdentity.id)/reviews"
			}
		}
	}
}

// MARK: - Genres
extension KKEndpoint {
	/// The set of available Genres API endpoints types.
	internal enum Genres {
		// MARK: - Cases
		/// The endpoint to the index of genres.
		case index

		/// The endpoint to the details of a genre.
		case details(_ genreIdentity: GenreIdentity)

		// MARK: - Properties
		/// The endpoint value of the Genres API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "genres"
			case .details(let genreIdentity):
				return "genres/\(genreIdentity.id)"
			}
		}
	}
}

// MARK: - People
extension KKEndpoint {
	/// The set of available People API endpoints.
	internal enum People {
		// MARK: - Cases
		/// The endpoint to the index of people.
		case index

		/// The endpoint to the details of a person.
		case details(_ personIdentity: PersonIdentity)

		/// The endpoint to the characters belonging to a person.
		case characters(_ personIdentity: PersonIdentity)

		/// The endpoint to the episodes a person worked on.
		case episodes(_ personIdentity: PersonIdentity)

		/// The endpoint to the games belonging to a person.
		case games(_ personIdentity: PersonIdentity)

		/// The endpoint to the literatures belonging to a person.
		case literatures(_ personIdentity: PersonIdentity)

		/// The endpoint to the shows belonging to a person.
		case shows(_ personIdentity: PersonIdentity)

		/// The endpoint to the reviews belonging to a studio.
		case reviews(_ personIdentity: PersonIdentity)

		/// The endpoint to the relationships belonging to a person.
		case relationships(_ personIdentity: PersonIdentity)

		/// The endpoint to leave a rating on a person.
		case rate(_ personIdentity: PersonIdentity)

		// MARK: - Properties
		/// The endpoint value of the People API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "people"
			case .details(let personIdentity):
				return "people/\(personIdentity.id)"
			case .characters(let personIdentity):
				return "people/\(personIdentity.id)/characters"
			case .episodes(let personIdentity):
				return "people/\(personIdentity.id)/episodes"
			case .games(let personIdentity):
				return "people/\(personIdentity.id)/games"
			case .literatures(let personIdentity):
				return "people/\(personIdentity.id)/literatures"
			case .shows(let personIdentity):
				return "people/\(personIdentity.id)/anime"
			case .reviews(let personIdentity):
				return "people/\(personIdentity.id)/reviews"
			case .relationships(let personIdentity):
				return "people/\(personIdentity.id)/relationships"
			case .rate(let personIdentity):
				return "people/\(personIdentity.id)/rate"
			}
		}
	}
}

// MARK: - Parental Guide
extension KKEndpoint {
	/// The set of available Parental Guide API endpoints types.
	internal enum ParentalGuide {
		// MARK: - Cases
		/// The endpoint to delete a parental guide entry.
		case deleteEntry(_ entryIdentity: ParentalGuideEntryIdentity)

		/// The endpoint to update a parental guide entry in place.
		case updateEntry(_ entryIdentity: ParentalGuideEntryIdentity)

		/// The endpoint to vote on a parental guide entry.
		case voteEntry(_ entryIdentity: ParentalGuideEntryIdentity)

		/// The endpoint to report a parental guide entry.
		case reportEntry(_ entryIdentity: ParentalGuideEntryIdentity)

		// MARK: - Properties
		/// The endpoint value of the Parental Guide API type.
		var endpointValue: String {
			switch self {
			case .deleteEntry(let entryIdentity):
				return "parentalguide/entries/\(entryIdentity.id)/delete"
			case .updateEntry(let entryIdentity):
				return "parentalguide/entries/\(entryIdentity.id)/update"
			case .voteEntry(let entryIdentity):
				return "parentalguide/entries/\(entryIdentity.id)/vote"
			case .reportEntry(let entryIdentity):
				return "parentalguide/entries/\(entryIdentity.id)/report"
			}
		}
	}
}

// MARK: - Reviews
extension KKEndpoint {
	/// The set of available Reviews API endpoints types.
	internal enum Reviews {
		// MARK: - Cases
		/// The endpoint to a single review.
		case details(_ reviewIdentity: ReviewIdentity)

		/// The endpoint to delete a review.
		case delete(_ reviewIdentity: ReviewIdentity)

		/// The endpoint to the superseded versions of a review.
		case revisions(_ reviewIdentity: ReviewIdentity)

		/// The endpoint to toggle a review's Editor's Choice slot.
		case elevate(_ reviewIdentity: ReviewIdentity)

		/// The endpoint to vote on a review.
		case vote(_ reviewIdentity: ReviewIdentity)

		/// The endpoint to file a report against a review.
		case report(_ reviewIdentity: ReviewIdentity)

		/// The endpoint to the rating categories of a review kind.
		case categories

		// MARK: - Properties
		/// The endpoint value of the Reviews API type.
		var endpointValue: String {
			switch self {
			case .details(let reviewIdentity):
				return "reviews/\(reviewIdentity.id)"
			case .delete(let reviewIdentity):
				return "reviews/\(reviewIdentity.id)/delete"
			case .revisions(let reviewIdentity):
				return "reviews/\(reviewIdentity.id)/revisions"
			case .elevate(let reviewIdentity):
				return "reviews/\(reviewIdentity.id)/elevate"
			case .vote(let reviewIdentity):
				return "reviews/\(reviewIdentity.id)/vote"
			case .report(let reviewIdentity):
				return "reviews/\(reviewIdentity.id)/report"
			case .categories:
				return "reviews/categories"
			}
		}
	}
}

// MARK: - Schedule
extension KKEndpoint {
	/// The set of available Schedule API endpoints types.
	internal enum Schedule {
		// MARK: - Cases
		/// The endpoint to the schedule page.
		case index

		// MARK: - Properties
		/// The endpoint value of the Schedule API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "schedule"
			}
		}
	}
}

// MARK: - BrowseSeason
extension KKEndpoint {
	/// The set of available BrowseSeason API endpoints types.
	internal enum BrowseSeason {
		// MARK: - Cases
		/// The endpoint to the seasonal browse page for a given kind.
		case index(kind: BrowseSeasonType)

		// MARK: - Properties
		/// The endpoint value of the BrowseSeason API type.
		var endpointValue: String {
			switch self {
			case .index(let browseSeasonType):
				return "\(browseSeasonType.pathPrefix)/seasons"
			}
		}
	}
}

// MARK: - Museum
extension KKEndpoint {
	/// The set of available Museum API endpoints types.
	internal enum Museum {
		// MARK: - Cases
		/// The endpoint to the museum years of a library kind.
		case index(_ libraryKind: LibraryKind)

		/// The endpoint to the museum entries of a library kind for a given year.
		case year(_ libraryKind: LibraryKind, _ year: Int)

		// MARK: - Properties
		/// The endpoint value of the Museum API type.
		var endpointValue: String {
			let pathPrefix: String
			switch self.libraryKind {
			case .shows:
				pathPrefix = "anime"
			case .literatures:
				pathPrefix = "manga"
			case .games:
				pathPrefix = "games"
			}

			switch self {
			case .index:
				return "\(pathPrefix)/museum"
			case .year(_, let year):
				return "\(pathPrefix)/museum/\(year)"
			}
		}

		/// The library kind of the Museum API type.
		private var libraryKind: LibraryKind {
			switch self {
			case .index(let libraryKind), .year(let libraryKind, _):
				return libraryKind
			}
		}
	}
}

// MARK: - Charts
extension KKEndpoint {
	/// The set of available Charts API endpoints types.
	internal enum Charts {
		// MARK: - Cases
		/// The endpoint to the top chart of a given kind.
		case index(_ chartKind: ChartKind)

		// MARK: - Properties
		/// The endpoint value of the Charts API type.
		var endpointValue: String {
			switch self {
			case .index(let chartKind):
				return "charts/\(chartKind.pathPrefix)"
			}
		}
	}
}

// MARK: - Leaderboards
extension KKEndpoint {
	/// The set of available Leaderboards API endpoints types.
	internal enum Leaderboards {
		// MARK: - Cases
		/// The endpoint to the users ranked by reputation.
		case reputation

		// MARK: - Properties
		/// The endpoint value of the Leaderboards API type.
		var endpointValue: String {
			switch self {
			case .reputation:
				return "leaderboards/reputation"
			}
		}
	}
}

// MARK: - Shows
extension KKEndpoint {
	/// The set of available Shows API endpoints types.
	internal enum Shows {
		// MARK: - Cases
		/// The endpoint to the index of shows.
		case index

		/// The endpoint to the details of a show.
		case details(_ showIdentity: ShowIdentity)

		/// The endpoint to the cast belonging to a show.
		case cast(_ showIdentity: ShowIdentity)

		/// The endpoint to the languages the cast of a show is voiced in.
		case castLanguages(_ showIdentity: ShowIdentity)

		/// The endpoint to the languages belonging to a show.
		case languages(_ showIdentity: ShowIdentity)

		/// The endpoint to the editorial belonging to a show.
		case editorial(_ showIdentity: ShowIdentity)

		/// The endpoint to the characters belonging to a show.
		case characters(_ showIdentity: ShowIdentity)

		/// The endpoint to the people belonging to a show.
		case people(_ showIdentity: ShowIdentity)

		/// The endpoint to the parental guide stats and entries of a show.
		case parentalGuide(_ showIdentity: ShowIdentity)

		/// The endpoint to leave a rating on a show.
		case rate(_ showIdentity: ShowIdentity)

		/// The endpoint to the related shows belonging to a show.
		case relatedShows(_ showIdentity: ShowIdentity)

		/// The endpoint to the related literatures belonging to a show.
		case relatedLiteratures(_ showIdentity: ShowIdentity)

		/// The endpoint to the related games belonging to a show.
		case relatedGames(_ showIdentity: ShowIdentity)

		/// The endpoint to the reviews belonging to a show.
		case reviews(_ showIdentity: ShowIdentity)

		/// The endpoint to the seasons belonging to a show.
		case seasons(_ showIdentity: ShowIdentity)

		/// The endpoint to the songs belonging to a show.
		case songs(_ showIdentity: ShowIdentity)

		/// The endpoint to the staff belonging to a show.
		case staff(_ showIdentity: ShowIdentity)

		/// The endpoint to the studios belonging to a show.
		case studios(_ showIdentity: ShowIdentity)

		/// The endpoint to the studio shows related to a show.
		case moreByStudio(_ showIdentity: ShowIdentity)

		/// The endpoint to upcoming shows.
		case upcoming

		/// The endpoint to shows that have a trailer.
		case trailers

		// MARK: - Properties
		/// The endpoint value of the Shows API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "anime"
			case .details(let showIdentity):
				return "anime/\(showIdentity.id)"
			case .cast(let showIdentity):
				return "anime/\(showIdentity.id)/cast"
			case .castLanguages(let showIdentity):
				return "anime/\(showIdentity.id)/cast-languages"
			case .languages(let showIdentity):
				return "anime/\(showIdentity.id)/languages"
			case .editorial(let showIdentity):
				return "anime/\(showIdentity.id)/editorial"
			case .characters(let showIdentity):
				return "anime/\(showIdentity.id)/characters"
			case .people(let showIdentity):
				return "anime/\(showIdentity.id)/people"
			case .parentalGuide(let showIdentity):
				return "anime/\(showIdentity.id)/parentalguide"
			case .rate(let showIdentity):
				return "anime/\(showIdentity.id)/rate"
			case .relatedShows(let showIdentity):
				return "anime/\(showIdentity.id)/related-shows"
			case .relatedLiteratures(let showIdentity):
				return "anime/\(showIdentity.id)/related-literatures"
			case .relatedGames(let showIdentity):
				return "anime/\(showIdentity.id)/related-games"
			case .reviews(let showIdentity):
				return "anime/\(showIdentity.id)/reviews"
			case .seasons(let showIdentity):
				return "anime/\(showIdentity.id)/seasons"
			case .songs(let showIdentity):
				return "anime/\(showIdentity.id)/songs"
			case .staff(let showIdentity):
				return "anime/\(showIdentity.id)/staff"
			case .studios(let showIdentity):
				return "anime/\(showIdentity.id)/studios"
			case .moreByStudio(let showIdentity):
				return "anime/\(showIdentity.id)/more-by-studio"
			case .upcoming:
				return "anime/upcoming"
			case .trailers:
				return "anime/trailers"
			}
		}
	}
}

// MARK: - Themes
extension KKEndpoint {
	/// The set of available Themes API endpoint types.
	internal enum Themes {
		// MARK: - Cases
		/// The endpoint to the index of themes.
		case index

		/// The endpoint to the details of a theme.
		case details(_ themeIdentity: ThemeIdentity)

		// MARK: - Properties
		/// The endpoint value of the Themes API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "themes"
			case .details(let themeIdentity):
				return "themes/\(themeIdentity.id)"
			}
		}
	}
}

// MARK: - Literatures
extension KKEndpoint {
	/// The set of available Literature API endpoints types.
	internal enum Literatures {
		// MARK: - Cases
		/// The endpoint to the index of literatures.
		case index

		/// The endpoint to the details of a literature.
		case details(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to the cast belonging to a literature.
		case cast(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to the languages belonging to a literature.
		case languages(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to the editorial belonging to a literature.
		case editorial(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to the characters belonging to a literature.
		case characters(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to the people belonging to a literature.
		case people(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to the parental guide stats and entries of a literature.
		case parentalGuide(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to leave a rating on a literature.
		case rate(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to the related shows belonging to a literature.
		case relatedShows(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to the related literature belonging to a literature.
		case relatedLiteratures(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to the related games belonging to a literature.
		case relatedGames(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to the reviews belonging to a literature.
		case reviews(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to the staff belonging to a literature.
		case staff(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to the studios belonging to a literature.
		case studios(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to the studio shows related to a literature.
		case moreByStudio(_ literatureIdentity: LiteratureIdentity)

		/// The endpoint to upcoming literatures.
		case upcoming

		/// The endpoint to literatures that have an anime adaptation.
		case adapted(_ filter: AdaptedFilter)

		// MARK: - Properties
		/// The endpoint value of the Literatures API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "manga"
			case .details(let literatureIdentity):
				return "manga/\(literatureIdentity.id)"
			case .cast(let literatureIdentity):
				return "manga/\(literatureIdentity.id)/cast"
			case .languages(let literatureIdentity):
				return "manga/\(literatureIdentity.id)/languages"
			case .editorial(let literatureIdentity):
				return "manga/\(literatureIdentity.id)/editorial"
			case .characters(let literatureIdentity):
				return "manga/\(literatureIdentity.id)/characters"
			case .people(let literatureIdentity):
				return "manga/\(literatureIdentity.id)/people"
			case .parentalGuide(let literatureIdentity):
				return "manga/\(literatureIdentity.id)/parentalguide"
			case .rate(let literatureIdentity):
				return "manga/\(literatureIdentity.id)/rate"
			case .relatedShows(let literatureIdentity):
				return "manga/\(literatureIdentity.id)/related-shows"
			case .relatedLiteratures(let literatureIdentity):
				return "manga/\(literatureIdentity.id)/related-literatures"
			case .relatedGames(let literatureIdentity):
				return "manga/\(literatureIdentity.id)/related-games"
			case .reviews(let literatureIdentity):
				return "manga/\(literatureIdentity.id)/reviews"
			case .staff(let literatureIdentity):
				return "manga/\(literatureIdentity.id)/staff"
			case .studios(let literatureIdentity):
				return "manga/\(literatureIdentity.id)/studios"
			case .moreByStudio(let literatureIdentity):
				return "manga/\(literatureIdentity.id)/more-by-studio"
			case .upcoming:
				return "manga/upcoming"
			case .adapted(let filter):
				return "manga/adapted?filter=\(filter.rawValue)"
			}
		}
	}
}

// MARK: - Games
extension KKEndpoint {
	/// The set of available Games API endpoints types.
	internal enum Games {
		// MARK: - Cases
		/// The endpoint to the index of games.
		case index

		/// The endpoint to the details of a game.
		case details(_ gameIdentity: GameIdentity)

		/// The endpoint to the cast belonging to a game.
		case cast(_ gameIdentity: GameIdentity)

		/// The endpoint to the languages the cast of a game is voiced in.
		case castLanguages(_ gameIdentity: GameIdentity)

		/// The endpoint to the languages belonging to a game.
		case languages(_ gameIdentity: GameIdentity)

		/// The endpoint to the editorial belonging to a game.
		case editorial(_ gameIdentity: GameIdentity)

		/// The endpoint to the characters belonging to a game.
		case characters(_ gameIdentity: GameIdentity)

		/// The endpoint to the people belonging to a game.
		case people(_ gameIdentity: GameIdentity)

		/// The endpoint to the parental guide stats and entries of a game.
		case parentalGuide(_ gameIdentity: GameIdentity)

		/// The endpoint to leave a rating on a literature.
		case rate(_ gameIdentity: GameIdentity)

		/// The endpoint to the related shows belonging to a game.
		case relatedShows(_ gameIdentity: GameIdentity)

		/// The endpoint to the related literature belonging to a game.
		case relatedLiteratures(_ gameIdentity: GameIdentity)

		/// The endpoint to the related games belonging to a game.
		case relatedGames(_ gameIdentity: GameIdentity)

		/// The endpoint to the reviews belonging to a game.
		case reviews(_ gameIdentity: GameIdentity)

		/// The endpoint to the staff belonging to a game.
		case staff(_ gameIdentity: GameIdentity)

		/// The endpoint to the studios belonging to a game.
		case studios(_ gameIdentity: GameIdentity)

		/// The endpoint to the studio shows related to a game.
		case moreByStudio(_ gameIdentity: GameIdentity)

		/// The endpoint to upcoming games.
		case upcoming

		/// The endpoint to games that have an anime adaptation.
		case adapted(_ filter: AdaptedFilter)

		/// The endpoint to games that have a trailer.
		case trailers

		// MARK: - Properties
		/// The endpoint value of the Games API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "games"
			case .details(let gameIdentity):
				return "games/\(gameIdentity.id)"
			case .cast(let gameIdentity):
				return "games/\(gameIdentity.id)/cast"
			case .castLanguages(let gameIdentity):
				return "games/\(gameIdentity.id)/cast-languages"
			case .languages(let gameIdentity):
				return "games/\(gameIdentity.id)/languages"
			case .editorial(let gameIdentity):
				return "games/\(gameIdentity.id)/editorial"
			case .characters(let gameIdentity):
				return "games/\(gameIdentity.id)/characters"
			case .people(let gameIdentity):
				return "games/\(gameIdentity.id)/people"
			case .parentalGuide(let gameIdentity):
				return "games/\(gameIdentity.id)/parentalguide"
			case .rate(let gameIdentity):
				return "games/\(gameIdentity.id)/rate"
			case .relatedShows(let gameIdentity):
				return "games/\(gameIdentity.id)/related-shows"
			case .relatedLiteratures(let gameIdentity):
				return "games/\(gameIdentity.id)/related-literatures"
			case .relatedGames(let gameIdentity):
				return "games/\(gameIdentity.id)/related-games"
			case .reviews(let gameIdentity):
				return "games/\(gameIdentity.id)/reviews"
			case .staff(let gameIdentity):
				return "games/\(gameIdentity.id)/staff"
			case .studios(let gameIdentity):
				return "games/\(gameIdentity.id)/studios"
			case .moreByStudio(let gameIdentity):
				return "games/\(gameIdentity.id)/more-by-studio"
			case .upcoming:
				return "games/upcoming"
			case .adapted(let filter):
				return "games/adapted?filter=\(filter.rawValue)"
			case .trailers:
				return "games/trailers"
			}
		}
	}
}

// MARK: - Songs
extension KKEndpoint {
	/// The set of available Songs API endpoints.
	internal enum Songs {
		// MARK: - Cases
		/// The endpoint to the index of songs.
		case index

		/// The endpoint to the details of a song.
		case details(_ songIdentity: SongIdentity)

		/// The endpoint to the shows of a song.
		case shows(_ songIdentity: SongIdentity)

		/// The endpoint to the games of a song.
		case games(_ songIdentity: SongIdentity)

		/// The endpoint to leave a rating on a song.
		case rate(_ songIdentity: SongIdentity)

		/// The endpoint to the reviews belonging to a song.
		case reviews(_ songIdentity: SongIdentity)

		/// The endpoint to the lyrics of a song.
		case lyrics(_ songIdentity: SongIdentity)

		// MARK: - Properties
		/// The endpoint value of the Songs API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "songs"
			case .details(let songIdentity):
				return "songs/\(songIdentity.id)"
			case .shows(let songIdentity):
				return "songs/\(songIdentity.id)/anime"
			case .games(let songIdentity):
				return "songs/\(songIdentity.id)/games"
			case .rate(let songIdentity):
				return "songs/\(songIdentity.id)/rate"
			case .reviews(let songIdentity):
				return "songs/\(songIdentity.id)/reviews"
			case .lyrics(let songIdentity):
				return "songs/\(songIdentity.id)/lyrics"
			}
		}
	}
}

// MARK: - Feed
extension KKEndpoint {
	/// The set of available Feed API endpoints types.
	internal enum Feed {
		// MARK: - Cases
		/// The endpoint to the explore feed.
		case explore

		/// The endpoint to the user's home feed.
		case home

		/// The endpoint to the posts in the feed.
		case post

		// MARK: - Properties
		/// The endpoint value of the Feed API type.
		var endpointValue: String {
			switch self {
			case .explore:
				return "feed/explore"
			case .home:
				return "feed/home"
			case .post:
				return "feed"
			}
		}
	}
}

// MARK: - Image
extension KKEndpoint {
	/// The set of available Image API endpoints types.
	internal enum Images {
		// MARK: - Cases
		/// The endpoint to random images.
		case random

		// MARK: - Properties
		/// The endpoint value of the Image API type.
		var endpointValue: String {
			switch self {
			case .random:
				return "images/random"
			}
		}
	}
}

// MARK: - Search
extension KKEndpoint {
	/// The set of available Search API endpoint types.
	internal enum Search {
		// MARK: - Cases
		/// The endpoint for searching a resource.
		case index

		/// The endpoint for search suggestions.
		case suggestions

		// MARK: - Properties
		/// The endpoint value of the Search API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "search/"
			case .suggestions:
				return "search/suggestions"
			}
		}
	}
}

// MARK: - Store
extension KKEndpoint {
	/// The set of available Store API endpoint types.
	internal enum Store {
		// MARK: - Cases
		/// The endpoint to verify a receipt.
		case verify

		/// The endpoint to fetch StoreKit transactions.
		case transactions

		// MARK: - Properties
		/// The endpoint value of the Store API type.
		var endpointValue: String {
			switch self {
			case .verify:
				return "store/verify"
			case .transactions:
				return "store/transactions"
			}
		}
	}
}

// MARK: - Studios
extension KKEndpoint {
	/// The set of available Studios API endpoints.
	internal enum Studios {
		// MARK: - Cases
		/// The endpoint to the index of studios.
		case index

		/// The endpoint to the details of a studio.
		case details(_ studioIdentity: StudioIdentity)

		/// The enpoint to the shows belonging to a studio.
		case games(_ studioIdentity: StudioIdentity)

		/// The enpoint to the shows belonging to a studio.
		case literatures(_ studioIdentity: StudioIdentity)

		/// The enpoint to the shows belonging to a studio.
		case shows(_ studioIdentity: StudioIdentity)

		/// The endpoint to the reviews belonging to a studio.
		case reviews(_ studioIdentity: StudioIdentity)

		/// The endpoint to leave a rating on a studio.
		case rate(_ studioIdentity: StudioIdentity)

		// MARK: - Properties
		/// The endpoint value of the Studios API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "studios"
			case .details(let studioIdentity):
				return "studios/\(studioIdentity.id)"
			case .games(let studioIdentity):
				return "studios/\(studioIdentity.id)/games"
			case .literatures(let studioIdentity):
				return "studios/\(studioIdentity.id)/literatures"
			case .shows(let studioIdentity):
				return "studios/\(studioIdentity.id)/anime"
			case .reviews(let studioIdentity):
				return "studios/\(studioIdentity.id)/reviews"
			case .rate(let studioIdentity):
				return "studios/\(studioIdentity.id)/rate"
			}
		}
	}
}

// MARK: - Theme Store
extension KKEndpoint {
	/// The set of available Theme Store API endpoint types.
	internal enum ThemeStore {
		// MARK: - Cases
		/// The endpoint to the index of theme store.
		case index

		/// The endpoint to the details of a theme store item.
		case details(_ appThemeID: KurozoraItemID)

		/// The endpoint to download a theme store item.
		case download(_ appThemeID: KurozoraItemID)

		// MARK: - Properties
		/// The endpoint value of the Theme Store API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "theme-store"
			case .details(let appThemeID):
				return "theme-store/\(appThemeID)"
			case .download(let appThemeID):
				return "theme-store/\(appThemeID)/download"
			}
		}
	}
}

// MARK: - Users
extension KKEndpoint {
	/// The set of available Users API endpoint types.
	internal enum Users {
		// MARK: - Cases
		/// The endpoint to the index of users.
		case index

		/// The endpoint to sign up a user.
		case signUp

		/// The endpoint to sign in a user.
		case signIn

		/// The endpoint to sign in a user using Sign in with Apple.
		case siwaSignIn

		/// The endpoint to link Sign in with Apple to the authenticated user.
		case siwaLink

		/// The endpoint for resolving a two-factor authentication challenge.
		case twoFactorChallenge

		/// The endpoint to reset a user's password.
		case resetPassword

		/// The endpoint to the options for signing in with a passkey.
		case passkeySignInOptions

		/// The endpoint to sign in a user with a passkey.
		case passkeySignIn

		/// The endpoint to the options for creating the passkey of a new account.
		case passkeySignUpOptions

		/// The endpoint to sign up a user with a passkey.
		case passkeySignUp

		/// The endpoint to block or unblock a user.
		case block(_ userIdentity: UserIdentity)

		/// The endpoint to a user's blocking list.
		case blocking(_ userIdentity: UserIdentity)

		/// The endpoint to a user's achievements.
		case achievements(_ userIdentity: UserIdentity)

		/// The endpoint to the feed messages.
		case feedMessages(_ userIdentity: UserIdentity)

		/// The endpoint to follow or unfollow a user.
		case follow(_ userIdentity: UserIdentity)

		/// The endpoint to a user's followers list.
		case followers(_ userIdentity: UserIdentity)

		/// The endpoint to a user's following list.
		case following(_ userIdentity: UserIdentity)

		/// The endpoint to view a user's favorites.
		case favorites(_ userIdentity: UserIdentity)

		/// The endpoint to view a user's library.
		case library(_ userIdentity: UserIdentity)

		/// The endpoint to fetch the complete index of a user's library.
		case libraryIndex(_ userIdentity: UserIdentity)

		/// The endpoint to a user's profile.
		case profile(_ userIdentity: UserIdentity)

		/// The endpoint to fetch the user's notes for a bounded set of model IDs.
		case notes(_ userIdentity: UserIdentity)

		/// The endpoint to view a user's reviews.
		case reviews(_ userIdentity: UserIdentity)

		/// The endpoint to fetch the user's watched-episode overlay for a bounded set of episode IDs.
		case watched(_ userIdentity: UserIdentity)

		/// The endpoint to search for a user.
		case search(_ username: String)

		/// The endpoint to delete a user's account.
		case delete

		/// The endpoint to issue or revoke a moderation timeout on a user.
		case timeout(_ userIdentity: UserIdentity)

		// MARK: - Properties
		/// The endpoint value of the Users API type.
		var endpointValue: String {
			switch self {
			case .index:
				return "users"
			case .signUp:
				return "users"
			case .signIn:
				return "users/signin"
			case .siwaSignIn:
				return "users/siwa/signin"
			case .siwaLink:
				return "users/siwa/link"
			case .twoFactorChallenge:
				return "users/two-factor-challenge"
			case .resetPassword:
				return "users/reset-password"
			case .passkeySignInOptions:
				return "users/passkeys/signin/options"
			case .passkeySignIn:
				return "users/passkeys/signin"
			case .passkeySignUpOptions:
				return "users/passkeys/signup/options"
			case .passkeySignUp:
				return "users/passkeys/signup"
			case .block(let userIdentity):
				return "users/\(userIdentity.id)/block"
			case .blocking(let userIdentity):
				return "users/\(userIdentity.id)/blocking"
			case .achievements(let userIdentity):
				return "users/\(userIdentity.id)/achievements"
			case .feedMessages(let userIdentity):
				return "users/\(userIdentity.id)/feed-messages"
			case .follow(let userIdentity):
				return "users/\(userIdentity.id)/follow"
			case .followers(let userIdentity):
				return "users/\(userIdentity.id)/followers"
			case .following(let userIdentity):
				return "users/\(userIdentity.id)/following"
			case .favorites(let userIdentity):
				return "users/\(userIdentity.id)/favorites"
			case .library(let userIdentity):
				return "users/\(userIdentity.id)/library"
			case .libraryIndex(let userIdentity):
				return "users/\(userIdentity.id)/library/index"
			case .profile(let userIdentity):
				return "users/\(userIdentity.id)/profile"
			case .notes(let userIdentity):
				return "users/\(userIdentity.id)/notes"
			case .reviews(let userIdentity):
				return "users/\(userIdentity.id)/reviews"
			case .watched(let userIdentity):
				return "users/\(userIdentity.id)/watched"
			case .search(let username):
				return "users/search/\(username)"
			case .delete:
				return "users/delete"
			case .timeout(let userIdentity):
				return "users/\(userIdentity.id)/timeout"
			}
		}
	}
}

// MARK: - Me
extension KKEndpoint {
	/// The set of available Me API endpoint types.
	internal enum Me {
		// MARK: - Cases
		/// The endpoint to the authenticated user's details.
		case profile

		/// The endpoint to update the authenticated user's information.
		case update

		/// The endpoint to the authenticated user's settings.
		case settings

		/// The endpoint to update the authenticated user's settings.
		case settingsUpdate

		/// The endpoint to the options for confirming it's the authenticated user with a passkey.
		case passkeyConfirmationOptions

		/// The endpoint to the authenticated user's passkeys.
		case passkeys

		/// The endpoint to the options for adding a passkey to the authenticated user.
		case passkeyRegistrationOptions

		/// The endpoint to remove a passkey from the authenticated user.
		case passkeyDelete(_ credentialID: String)

		/// The endpoint to change the authenticated user's password.
		case passwordUpdate

		/// The endpoint to start setting up two-factor authentication.
		case twoFactorEnable

		/// The endpoint to finish setting up two-factor authentication.
		case twoFactorConfirm

		/// The endpoint to the two-factor authentication recovery codes.
		case twoFactorRecoveryCodes

		/// The endpoint to replace the two-factor authentication recovery codes.
		case twoFactorRecoveryCodesUpdate

		/// The endpoint to turn off two-factor authentication.
		case twoFactorDelete

		/// The endpoint to the authenticated user's followers list.
		case followers

		/// The endpoint to the authenticated user's following list.
		case following

		/// The endpoint to the authenticated user's blocked users list.
		case blocked

		/// The endpoint to write the authenticated user's note on an item.
		case notes

		/// The endpoint for filing an appeal against the authenticated user's active timeout.
		case timeoutAppeal

		/// The endpoint for updating the authenticated user's existing appeal.
		case timeoutAppealUpdate

		// MARK: - Properties
		/// The endpoint value of the Me API type.
		var endpointValue: String {
			switch self {
			case .profile:
				return "me"
			case .update:
				return "me"
			case .settings:
				return "me/settings"
			case .settingsUpdate:
				return "me/settings"
			case .passkeyConfirmationOptions:
				return "me/passkeys/confirm/options"
			case .passkeys:
				return "me/passkeys"
			case .passkeyRegistrationOptions:
				return "me/passkeys/options"
			case .passkeyDelete(let credentialID):
				return "me/passkeys/\(credentialID)/delete"
			case .passwordUpdate:
				return "me/password"
			case .twoFactorEnable:
				return "me/two-factor"
			case .twoFactorConfirm:
				return "me/two-factor/confirm"
			case .twoFactorRecoveryCodes:
				return "me/two-factor/recovery-codes"
			case .twoFactorRecoveryCodesUpdate:
				return "me/two-factor/recovery-codes/update"
			case .twoFactorDelete:
				return "me/two-factor/delete"
			case .followers:
				return "me/followers"
			case .following:
				return "me/following"
			case .blocked:
				return "me/blocked"
			case .notes:
				return "me/notes"
			case .timeoutAppeal:
				return "me/timeout/appeal"
			case .timeoutAppealUpdate:
				return "me/timeout/appeal/update"
			}
		}
	}
}

// MARK: - Stickers
extension KKEndpoint {
	/// The set of available Stickers API endpoint types.
	internal enum Stickers {}
}

// MARK: - Minigames
extension KKEndpoint {
	/// The set of available Minigames API endpoint types.
	internal enum Minigames {}
}

// MARK: - Legal
extension KKEndpoint {
	/// The set of available Legal API endpoint types.
	internal enum Legal {
		// MARK: - Cases
		/// The endpoint to the Privacy Policy.
		case privacyPolicy

		/// The endpoint to the Terms of Use.
		case termsOfUse

		// MARK: - Properties
		/// The endpoint value of the Legal API type.
		var endpointValue: String {
			switch self {
			case .privacyPolicy:
				return "legal/privacy-policy"
			case .termsOfUse:
				return "legal/terms-of-use"
			}
		}
	}
}
