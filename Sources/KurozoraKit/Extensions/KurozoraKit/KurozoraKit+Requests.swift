//
//  KurozoraKit+Requests.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 14/04/2026.
//  MIT License
//

import Foundation
#if canImport(UIKit)
import UIKit
#endif

// MARK: - Detail & Batch Detail
extension KurozoraKit {
	/// Returns a request that fetches the details of a single fetchable resource.
	///
	/// - Parameter identity: The identity of the resource to fetch.
	///
	/// - Returns: A configured ``DetailRequest`` ready to be executed.
	public func detail<T: Fetchable>(_ identity: T) -> DetailRequest<T> {
		DetailRequest(context: RequestContext(from: self), identity: identity)
	}

	/// Returns a request that fetches the details of multiple fetchable resources.
	///
	/// - Parameter identities: The identities of the resources to fetch.
	///
	/// - Returns: A configured ``BatchDetailRequest`` ready to be executed.
	public func details<T: Fetchable>(_ identities: [T]) -> BatchDetailRequest<T> {
		BatchDetailRequest(context: RequestContext(from: self), identities: identities)
	}

	// MARK: Typed-Relationship Overloads
	/// Returns a request that fetches the details of a show, optionally
	/// including a set of related resources.
	///
	/// - Parameters:
	///    - identity: The identity of the show to fetch.
	///    - relationships: The relationships to include with the response.
	///
	/// - Returns: A configured ``DetailRequest`` ready to be executed.
	public func detail(_ identity: ShowIdentity, including relationships: [Show.Relationship] = []) -> DetailRequest<ShowIdentity> {
		DetailRequest(context: RequestContext(from: self), identity: identity).including(relationships.map(\.rawValue))
	}

	/// Returns a request that fetches the details of a game, optionally
	/// including a set of related resources.
	///
	/// - Parameters:
	///    - identity: The identity of the game to fetch.
	///    - relationships: The relationships to include with the response.
	///
	/// - Returns: A configured ``DetailRequest`` ready to be executed.
	public func detail(_ identity: GameIdentity, including relationships: [Game.Relationship] = []) -> DetailRequest<GameIdentity> {
		DetailRequest(context: RequestContext(from: self), identity: identity).including(relationships.map(\.rawValue))
	}

	/// Returns a request that fetches the details of a literature, optionally
	/// including a set of related resources.
	///
	/// - Parameters:
	///    - identity: The identity of the literature to fetch.
	///    - relationships: The relationships to include with the response.
	///
	/// - Returns: A configured ``DetailRequest`` ready to be executed.
	public func detail(_ identity: LiteratureIdentity, including relationships: [Literature.Relationship] = []) -> DetailRequest<LiteratureIdentity> {
		DetailRequest(context: RequestContext(from: self), identity: identity).including(relationships.map(\.rawValue))
	}

	/// Returns a request that fetches the details of a character, optionally
	/// including a set of related resources.
	///
	/// - Parameters:
	///    - identity: The identity of the character to fetch.
	///    - relationships: The relationships to include with the response.
	///
	/// - Returns: A configured ``DetailRequest`` ready to be executed.
	public func detail(_ identity: CharacterIdentity, including relationships: [Character.Relationship] = []) -> DetailRequest<CharacterIdentity> {
		DetailRequest(context: RequestContext(from: self), identity: identity).including(relationships.map(\.rawValue))
	}

	/// Returns a request that fetches the details of a person, optionally
	/// including a set of related resources.
	///
	/// - Parameters:
	///    - identity: The identity of the person to fetch.
	///    - relationships: The relationships to include with the response.
	///
	/// - Returns: A configured ``DetailRequest`` ready to be executed.
	public func detail(_ identity: PersonIdentity, including relationships: [Person.Relationship] = []) -> DetailRequest<PersonIdentity> {
		DetailRequest(context: RequestContext(from: self), identity: identity).including(relationships.map(\.rawValue))
	}

	/// Returns a request that fetches the details of an episode, optionally
	/// including a set of related resources.
	///
	/// - Parameters:
	///    - identity: The identity of the episode to fetch.
	///    - relationships: The relationships to include with the response.
	///
	/// - Returns: A configured ``DetailRequest`` ready to be executed.
	public func detail(_ identity: EpisodeIdentity, including relationships: [Episode.Relationship] = []) -> DetailRequest<EpisodeIdentity> {
		DetailRequest(context: RequestContext(from: self), identity: identity).including(relationships.map(\.rawValue))
	}

	/// Returns a request that fetches the details of a studio, optionally
	/// including a set of related resources.
	///
	/// - Parameters:
	///    - identity: The identity of the studio to fetch.
	///    - relationships: The relationships to include with the response.
	///
	/// - Returns: A configured ``DetailRequest`` ready to be executed.
	public func detail(_ identity: StudioIdentity, including relationships: [Studio.Relationship] = []) -> DetailRequest<StudioIdentity> {
		DetailRequest(context: RequestContext(from: self), identity: identity).including(relationships.map(\.rawValue))
	}

	/// Returns a request that fetches the details of a song, optionally
	/// including a set of related resources.
	///
	/// - Parameters:
	///    - identity: The identity of the song to fetch.
	///    - relationships: The relationships to include with the response.
	///
	/// - Returns: A configured ``DetailRequest`` ready to be executed.
	public func detail(_ identity: SongIdentity, including relationships: [Song.Relationship] = []) -> DetailRequest<SongIdentity> {
		DetailRequest(context: RequestContext(from: self), identity: identity).including(relationships.map(\.rawValue))
	}
}

// MARK: - List
extension KurozoraKit {
	/// Returns a paginated request that fetches the index of shows.
	public func shows() -> ListRequest<ShowIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.index.endpointValue)
	}

	/// Returns a paginated request that fetches the index of games.
	public func games() -> ListRequest<GameIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.index.endpointValue)
	}

	/// Returns a paginated request that fetches the index of literatures.
	public func literatures() -> ListRequest<LiteratureIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.index.endpointValue)
	}

	/// Returns a paginated request that fetches the index of characters.
	public func characters() -> ListRequest<CharacterIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Characters.index.endpointValue)
	}

	/// Returns a paginated request that fetches the index of people.
	public func people() -> ListRequest<PersonIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.People.index.endpointValue)
	}

	/// Returns a paginated request that fetches the index of songs.
	public func songs() -> ListRequest<SongIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Songs.index.endpointValue)
	}

	/// Returns a paginated request that fetches the index of studios.
	public func studios() -> ListRequest<StudioIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Studios.index.endpointValue)
	}

	/// Returns a paginated request that fetches the index of genres.
	public func genres() -> ListRequest<Genre> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Genres.index.endpointValue)
	}

	/// Returns a paginated request that fetches the index of themes.
	public func themes() -> ListRequest<Theme> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Themes.index.endpointValue)
	}

	/// Returns a paginated request that fetches the index of upcoming shows.
	public func upcomingShows() -> ListRequest<ShowIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.upcoming.endpointValue)
	}

	/// Returns a paginated request that fetches the index of upcoming games.
	public func upcomingGames() -> ListRequest<GameIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.upcoming.endpointValue)
	}

	/// Returns a paginated request that fetches the index of upcoming literatures.
	public func upcomingLiteratures() -> ListRequest<LiteratureIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.upcoming.endpointValue)
	}

	/// Returns a paginated request that fetches the index of games adapted to anime.
	///
	/// - Parameter filter: The airing status used to narrow the adapted games.
	public func adaptedGames(filter: AdaptedFilter = .airing) -> ListRequest<GameIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.adapted(filter).endpointValue)
	}

	/// Returns a paginated request that fetches the index of literatures adapted to anime.
	///
	/// - Parameter filter: The airing status used to narrow the adapted literatures.
	public func adaptedLiteratures(filter: AdaptedFilter = .airing) -> ListRequest<LiteratureIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.adapted(filter).endpointValue)
	}
}

// MARK: - Relationships (Shows)
extension KurozoraKit {
	/// Returns a request that fetches the cast of the specified show.
	///
	/// - Parameter show: The identity of the show whose cast to fetch.
	///
	/// - Returns: A configured ``CastRequest`` ready to be executed.
	public func cast(for show: ShowIdentity) -> CastRequest {
		CastRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.cast(show).endpointValue)
	}

	/// Returns a request that fetches the languages the cast of the specified show is voiced in.
	///
	/// - Parameter show: The identity of the show whose cast languages to fetch.
	///
	/// - Returns: A configured relationship request.
	public func castLanguages(for show: ShowIdentity) -> RelationshipRequest<ResourceCollection<Language>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.castLanguages(show).endpointValue)
	}

	/// Returns a request that fetches the languages of the specified show.
	///
	/// - Parameter show: The identity of the show whose languages to fetch.
	///
	/// - Returns: A configured relationship request.
	public func languages(for show: ShowIdentity) -> RelationshipRequest<ResourceCollection<SupportedLanguage>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.languages(show).endpointValue)
	}

	/// Returns a request that fetches the editorial of the specified show.
	///
	/// - Parameter show: The identity of the show whose editorial to fetch.
	///
	/// - Returns: A configured relationship request.
	public func editorial(for show: ShowIdentity) -> RelationshipRequest<ResourceCollection<Editorial>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.editorial(show).endpointValue)
	}

	/// Returns a request that fetches the characters of the specified show.
	///
	/// - Parameter show: The identity of the show whose characters to fetch.
	///
	/// - Returns: A configured relationship request.
	public func characters(for show: ShowIdentity) -> RelationshipRequest<ResourceCollection<CharacterIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.characters(show).endpointValue)
	}

	/// Returns a request that fetches the people of the specified show.
	///
	/// - Parameter show: The identity of the show whose people to fetch.
	///
	/// - Returns: A configured relationship request.
	public func people(for show: ShowIdentity) -> RelationshipRequest<ResourceCollection<PersonIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.people(show).endpointValue)
	}

	/// Returns a request that fetches the seasons of the specified show.
	///
	/// - Parameter show: The identity of the show whose seasons to fetch.
	///
	/// - Returns: A configured relationship request.
	public func seasons(for show: ShowIdentity) -> RelationshipRequest<ResourceCollection<SeasonIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.seasons(show).endpointValue)
	}

	/// Returns a request that fetches the songs of the specified show.
	///
	/// - Parameter show: The identity of the show whose songs to fetch.
	///
	/// - Returns: A configured relationship request.
	public func songs(for show: ShowIdentity) -> RelationshipRequest<ResourceCollection<ShowSong>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.songs(show).endpointValue)
	}

	/// Returns a request that fetches the studios of the specified show.
	///
	/// - Parameter show: The identity of the show whose studios to fetch.
	///
	/// - Returns: A configured relationship request.
	public func studios(for show: ShowIdentity) -> RelationshipRequest<ResourceCollection<StudioIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.studios(show).endpointValue)
	}

	/// Returns a request that fetches the shows related to the specified show.
	///
	/// - Parameter show: The identity of the show whose related shows to fetch.
	///
	/// - Returns: A configured relationship request.
	public func relatedShows(for show: ShowIdentity) -> RelationshipRequest<ResourceCollection<RelatedShow>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.relatedShows(show).endpointValue)
	}

	/// Returns a request that fetches the literatures related to the specified show.
	///
	/// - Parameter show: The identity of the show whose related literatures to fetch.
	///
	/// - Returns: A configured relationship request.
	public func relatedLiteratures(for show: ShowIdentity) -> RelationshipRequest<ResourceCollection<RelatedLiterature>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.relatedLiteratures(show).endpointValue)
	}

	/// Returns a request that fetches the games related to the specified show.
	///
	/// - Parameter show: The identity of the show whose related games to fetch.
	///
	/// - Returns: A configured relationship request.
	public func relatedGames(for show: ShowIdentity) -> RelationshipRequest<ResourceCollection<RelatedGame>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.relatedGames(show).endpointValue)
	}

	/// Returns a request that fetches the reviews of the specified show.
	///
	/// - Parameter show: The identity of the show whose reviews to fetch.
	///
	/// - Returns: A configured relationship request.
	public func reviews(for show: ShowIdentity) -> RelationshipRequest<ResourceCollection<Review>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.reviews(show).endpointValue)
	}

	/// Returns a request that fetches the staff of the specified show.
	///
	/// - Parameter show: The identity of the show whose staff to fetch.
	///
	/// - Returns: A configured relationship request.
	public func staff(for show: ShowIdentity) -> RelationshipRequest<ResourceCollection<Staff>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.staff(show).endpointValue)
	}

	/// Returns a request that fetches more shows from the same studio as the specified show.
	///
	/// - Parameter show: The identity of the show whose studio to use as the source.
	///
	/// - Returns: A configured relationship request.
	public func moreByStudio(for show: ShowIdentity) -> RelationshipRequest<ResourceCollection<ShowIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.moreByStudio(show).endpointValue)
	}
}

// MARK: - Relationships (Games)
extension KurozoraKit {
	/// Returns a request that fetches the cast of the specified game.
	///
	/// - Parameter game: The identity of the game whose cast to fetch.
	///
	/// - Returns: A configured ``CastRequest`` ready to be executed.
	public func cast(for game: GameIdentity) -> CastRequest {
		CastRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.cast(game).endpointValue)
	}

	/// Returns a request that fetches the languages the cast of the specified game is voiced in.
	///
	/// - Parameter game: The identity of the game whose cast languages to fetch.
	///
	/// - Returns: A configured relationship request.
	public func castLanguages(for game: GameIdentity) -> RelationshipRequest<ResourceCollection<Language>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.castLanguages(game).endpointValue)
	}

	/// Returns a request that fetches the languages of the specified game.
	///
	/// - Parameter game: The identity of the game whose languages to fetch.
	///
	/// - Returns: A configured relationship request.
	public func languages(for game: GameIdentity) -> RelationshipRequest<ResourceCollection<SupportedLanguage>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.languages(game).endpointValue)
	}

	/// Returns a request that fetches the editorial of the specified game.
	///
	/// - Parameter game: The identity of the game whose editorial to fetch.
	///
	/// - Returns: A configured relationship request.
	public func editorial(for game: GameIdentity) -> RelationshipRequest<ResourceCollection<Editorial>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.editorial(game).endpointValue)
	}

	/// Returns a request that fetches the characters of the specified game.
	///
	/// - Parameter game: The identity of the game whose characters to fetch.
	///
	/// - Returns: A configured relationship request.
	public func characters(for game: GameIdentity) -> RelationshipRequest<ResourceCollection<CharacterIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.characters(game).endpointValue)
	}

	/// Returns a request that fetches the people of the specified game.
	///
	/// - Parameter game: The identity of the game whose people to fetch.
	///
	/// - Returns: A configured relationship request.
	public func people(for game: GameIdentity) -> RelationshipRequest<ResourceCollection<PersonIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.people(game).endpointValue)
	}

	/// Returns a request that fetches the studios of the specified game.
	///
	/// - Parameter game: The identity of the game whose studios to fetch.
	///
	/// - Returns: A configured relationship request.
	public func studios(for game: GameIdentity) -> RelationshipRequest<ResourceCollection<StudioIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.studios(game).endpointValue)
	}

	/// Returns a request that fetches the shows related to the specified game.
	///
	/// - Parameter game: The identity of the game whose related shows to fetch.
	///
	/// - Returns: A configured relationship request.
	public func relatedShows(for game: GameIdentity) -> RelationshipRequest<ResourceCollection<RelatedShow>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.relatedShows(game).endpointValue)
	}

	/// Returns a request that fetches the literatures related to the specified game.
	///
	/// - Parameter game: The identity of the game whose related literatures to fetch.
	///
	/// - Returns: A configured relationship request.
	public func relatedLiteratures(for game: GameIdentity) -> RelationshipRequest<ResourceCollection<RelatedLiterature>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.relatedLiteratures(game).endpointValue)
	}

	/// Returns a request that fetches the games related to the specified game.
	///
	/// - Parameter game: The identity of the game whose related games to fetch.
	///
	/// - Returns: A configured relationship request.
	public func relatedGames(for game: GameIdentity) -> RelationshipRequest<ResourceCollection<RelatedGame>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.relatedGames(game).endpointValue)
	}

	/// Returns a request that fetches the reviews of the specified game.
	///
	/// - Parameter game: The identity of the game whose reviews to fetch.
	///
	/// - Returns: A configured relationship request.
	public func reviews(for game: GameIdentity) -> RelationshipRequest<ResourceCollection<Review>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.reviews(game).endpointValue)
	}

	/// Returns a request that fetches the staff of the specified game.
	///
	/// - Parameter game: The identity of the game whose staff to fetch.
	///
	/// - Returns: A configured relationship request.
	public func staff(for game: GameIdentity) -> RelationshipRequest<ResourceCollection<Staff>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.staff(game).endpointValue)
	}

	/// Returns a request that fetches more games from the same studio as the specified game.
	///
	/// - Parameter game: The identity of the game whose studio to use as the source.
	///
	/// - Returns: A configured relationship request.
	public func moreByStudio(for game: GameIdentity) -> RelationshipRequest<ResourceCollection<GameIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.moreByStudio(game).endpointValue)
	}
}

// MARK: - Relationships (Literatures)
extension KurozoraKit {
	/// Returns a request that fetches the cast of the specified literature.
	///
	/// - Parameter literature: The identity of the literature whose cast to fetch.
	///
	/// - Returns: A configured relationship request.
	public func cast(for literature: LiteratureIdentity) -> RelationshipRequest<ResourceCollection<CastIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.cast(literature).endpointValue)
	}

	/// Returns a request that fetches the languages of the specified literature.
	///
	/// - Parameter literature: The identity of the literature whose languages to fetch.
	///
	/// - Returns: A configured relationship request.
	public func languages(for literature: LiteratureIdentity) -> RelationshipRequest<ResourceCollection<SupportedLanguage>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.languages(literature).endpointValue)
	}

	/// Returns a request that fetches the editorial of the specified literature.
	///
	/// - Parameter literature: The identity of the literature whose editorial to fetch.
	///
	/// - Returns: A configured relationship request.
	public func editorial(for literature: LiteratureIdentity) -> RelationshipRequest<ResourceCollection<Editorial>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.editorial(literature).endpointValue)
	}

	/// Returns a request that fetches the characters of the specified literature.
	///
	/// - Parameter literature: The identity of the literature whose characters to fetch.
	///
	/// - Returns: A configured relationship request.
	public func characters(for literature: LiteratureIdentity) -> RelationshipRequest<ResourceCollection<CharacterIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.characters(literature).endpointValue)
	}

	/// Returns a request that fetches the people of the specified literature.
	///
	/// - Parameter literature: The identity of the literature whose people to fetch.
	///
	/// - Returns: A configured relationship request.
	public func people(for literature: LiteratureIdentity) -> RelationshipRequest<ResourceCollection<PersonIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.people(literature).endpointValue)
	}

	/// Returns a request that fetches the studios of the specified literature.
	///
	/// - Parameter literature: The identity of the literature whose studios to fetch.
	///
	/// - Returns: A configured relationship request.
	public func studios(for literature: LiteratureIdentity) -> RelationshipRequest<ResourceCollection<StudioIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.studios(literature).endpointValue)
	}

	/// Returns a request that fetches the shows related to the specified literature.
	///
	/// - Parameter literature: The identity of the literature whose related shows to fetch.
	///
	/// - Returns: A configured relationship request.
	public func relatedShows(for literature: LiteratureIdentity) -> RelationshipRequest<ResourceCollection<RelatedShow>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.relatedShows(literature).endpointValue)
	}

	/// Returns a request that fetches the literatures related to the specified literature.
	///
	/// - Parameter literature: The identity of the literature whose related literatures to fetch.
	///
	/// - Returns: A configured relationship request.
	public func relatedLiteratures(for literature: LiteratureIdentity) -> RelationshipRequest<ResourceCollection<RelatedLiterature>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.relatedLiteratures(literature).endpointValue)
	}

	/// Returns a request that fetches the games related to the specified literature.
	///
	/// - Parameter literature: The identity of the literature whose related games to fetch.
	///
	/// - Returns: A configured relationship request.
	public func relatedGames(for literature: LiteratureIdentity) -> RelationshipRequest<ResourceCollection<RelatedGame>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.relatedGames(literature).endpointValue)
	}

	/// Returns a request that fetches the reviews of the specified literature.
	///
	/// - Parameter literature: The identity of the literature whose reviews to fetch.
	///
	/// - Returns: A configured relationship request.
	public func reviews(for literature: LiteratureIdentity) -> RelationshipRequest<ResourceCollection<Review>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.reviews(literature).endpointValue)
	}

	/// Returns a request that fetches the staff of the specified literature.
	///
	/// - Parameter literature: The identity of the literature whose staff to fetch.
	///
	/// - Returns: A configured relationship request.
	public func staff(for literature: LiteratureIdentity) -> RelationshipRequest<ResourceCollection<Staff>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.staff(literature).endpointValue)
	}

	/// Returns a request that fetches more literatures from the same studio
	/// as the specified literature.
	///
	/// - Parameter literature: The identity of the literature whose studio to use as the source.
	///
	/// - Returns: A configured relationship request.
	public func moreByStudio(for literature: LiteratureIdentity) -> RelationshipRequest<ResourceCollection<LiteratureIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.moreByStudio(literature).endpointValue)
	}
}

// MARK: - Relationships (Characters, People, Studios, Songs, Episodes)
extension KurozoraKit {
	/// Returns a request that fetches the people associated with the specified character.
	///
	/// - Parameter character: The identity of the character.
	///
	/// - Returns: A configured relationship request.
	public func people(for character: CharacterIdentity) -> RelationshipRequest<ResourceCollection<PersonIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Characters.people(character).endpointValue)
	}

	/// Returns a request that fetches the shows associated with the specified character.
	///
	/// - Parameter character: The identity of the character.
	///
	/// - Returns: A configured relationship request.
	public func shows(for character: CharacterIdentity) -> RelationshipRequest<ResourceCollection<ShowIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Characters.shows(character).endpointValue)
	}

	/// Returns a request that fetches the episodes the specified character appears in.
	///
	/// - Parameter character: The identity of the character.
	///
	/// - Returns: A configured relationship request.
	public func episodes(for character: CharacterIdentity) -> RelationshipRequest<ResourceCollection<EpisodeIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Characters.episodes(character).endpointValue)
	}

	/// Returns a request that fetches the games associated with the specified character.
	///
	/// - Parameter character: The identity of the character.
	///
	/// - Returns: A configured relationship request.
	public func games(for character: CharacterIdentity) -> RelationshipRequest<ResourceCollection<GameIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Characters.games(character).endpointValue)
	}

	/// Returns a request that fetches the literatures associated with the specified character.
	///
	/// - Parameter character: The identity of the character.
	///
	/// - Returns: A configured relationship request.
	public func literatures(for character: CharacterIdentity) -> RelationshipRequest<ResourceCollection<LiteratureIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Characters.literatures(character).endpointValue)
	}

	/// Returns a request that fetches the reviews of the specified character.
	///
	/// - Parameter character: The identity of the character.
	///
	/// - Returns: A configured relationship request.
	public func reviews(for character: CharacterIdentity) -> RelationshipRequest<ResourceCollection<Review>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Characters.reviews(character).endpointValue)
	}

	/// Returns a request that fetches the characters associated with the specified person.
	///
	/// - Parameter person: The identity of the person.
	///
	/// - Returns: A configured relationship request.
	public func characters(for person: PersonIdentity) -> RelationshipRequest<ResourceCollection<CharacterIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.People.characters(person).endpointValue)
	}

	/// Returns a request that fetches the shows associated with the specified person.
	///
	/// - Parameter person: The identity of the person.
	///
	/// - Returns: A configured relationship request.
	public func shows(for person: PersonIdentity) -> RelationshipRequest<ResourceCollection<ShowIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.People.shows(person).endpointValue)
	}

	/// Returns a request that fetches the episodes the specified person worked on.
	///
	/// - Parameter person: The identity of the person.
	///
	/// - Returns: A configured relationship request.
	public func episodes(for person: PersonIdentity) -> RelationshipRequest<ResourceCollection<EpisodeIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.People.episodes(person).endpointValue)
	}

	/// Returns a request that fetches the games associated with the specified person.
	///
	/// - Parameter person: The identity of the person.
	///
	/// - Returns: A configured relationship request.
	public func games(for person: PersonIdentity) -> RelationshipRequest<ResourceCollection<GameIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.People.games(person).endpointValue)
	}

	/// Returns a request that fetches the literatures associated with the specified person.
	///
	/// - Parameter person: The identity of the person.
	///
	/// - Returns: A configured relationship request.
	public func literatures(for person: PersonIdentity) -> RelationshipRequest<ResourceCollection<LiteratureIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.People.literatures(person).endpointValue)
	}

	/// Returns a request that fetches the reviews of the specified person.
	///
	/// - Parameter person: The identity of the person.
	///
	/// - Returns: A configured relationship request.
	public func reviews(for person: PersonIdentity) -> RelationshipRequest<ResourceCollection<Review>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.People.reviews(person).endpointValue)
	}

	/// Returns a request that fetches the relationships of the specified person.
	///
	/// - Parameter person: The identity of the person.
	///
	/// - Returns: A configured relationship request.
	public func relationships(for person: PersonIdentity) -> RelationshipRequest<ResourceCollection<PersonRelationship>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.People.relationships(person).endpointValue)
	}

	/// Returns a request that fetches the shows associated with the specified studio.
	///
	/// - Parameter studio: The identity of the studio.
	///
	/// - Returns: A configured relationship request.
	public func shows(for studio: StudioIdentity) -> RelationshipRequest<ResourceCollection<ShowIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Studios.shows(studio).endpointValue)
	}

	/// Returns a request that fetches the games associated with the specified studio.
	///
	/// - Parameter studio: The identity of the studio.
	///
	/// - Returns: A configured relationship request.
	public func games(for studio: StudioIdentity) -> RelationshipRequest<ResourceCollection<GameIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Studios.games(studio).endpointValue)
	}

	/// Returns a request that fetches the literatures associated with the specified studio.
	///
	/// - Parameter studio: The identity of the studio.
	///
	/// - Returns: A configured relationship request.
	public func literatures(for studio: StudioIdentity) -> RelationshipRequest<ResourceCollection<LiteratureIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Studios.literatures(studio).endpointValue)
	}

	/// Returns a request that fetches the reviews of the specified studio.
	///
	/// - Parameter studio: The identity of the studio.
	///
	/// - Returns: A configured relationship request.
	public func reviews(for studio: StudioIdentity) -> RelationshipRequest<ResourceCollection<Review>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Studios.reviews(studio).endpointValue)
	}

	/// Returns a request that fetches the shows associated with the specified song.
	///
	/// - Parameter song: The identity of the song.
	///
	/// - Returns: A configured relationship request.
	public func shows(for song: SongIdentity) -> RelationshipRequest<ResourceCollection<ShowIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Songs.shows(song).endpointValue)
	}

	/// Returns a request that fetches the games associated with the specified song.
	///
	/// - Parameter song: The identity of the song.
	///
	/// - Returns: A configured relationship request.
	public func games(for song: SongIdentity) -> RelationshipRequest<ResourceCollection<GameIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Songs.games(song).endpointValue)
	}

	/// Returns a request that fetches the reviews of the specified song.
	///
	/// - Parameter song: The identity of the song.
	///
	/// - Returns: A configured relationship request.
	public func reviews(for song: SongIdentity) -> RelationshipRequest<ResourceCollection<Review>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Songs.reviews(song).endpointValue)
	}

	/// Returns a request that fetches the synced lyrics of the specified song.
	///
	/// - Parameter song: The identity of the song.
	///
	/// - Returns: A configured relationship request.
	public func lyrics(for song: SongIdentity) -> RelationshipRequest<ResourceCollection<Lyrics>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Songs.lyrics(song).endpointValue)
	}

	/// Returns a request that fetches the reviews of the specified episode.
	///
	/// - Parameter episode: The identity of the episode.
	///
	/// - Returns: A configured relationship request.
	public func reviews(for episode: EpisodeIdentity) -> RelationshipRequest<ResourceCollection<Review>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Episodes.reviews(episode).endpointValue)
	}

	/// Returns a request that fetches the cast of the specified episode.
	///
	/// - Parameter episode: The identity of the episode.
	///
	/// - Returns: A configured ``CastRequest`` ready to be executed.
	public func cast(for episode: EpisodeIdentity) -> CastRequest {
		CastRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Episodes.cast(episode).endpointValue)
	}

	/// Returns a request that fetches the languages the cast of the specified episode is voiced in.
	///
	/// - Parameter episode: The identity of the episode.
	///
	/// - Returns: A configured relationship request.
	public func castLanguages(for episode: EpisodeIdentity) -> RelationshipRequest<ResourceCollection<Language>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Episodes.castLanguages(episode).endpointValue)
	}

	/// Returns a request that fetches the staff of the specified episode.
	///
	/// - Parameter episode: The identity of the episode.
	///
	/// - Returns: A configured relationship request.
	public func staff(for episode: EpisodeIdentity) -> RelationshipRequest<ResourceCollection<Staff>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Episodes.staff(episode).endpointValue)
	}

	/// Returns a request that fetches suggestions for the specified episode.
	///
	/// - Parameter episode: The identity of the episode.
	///
	/// - Returns: A configured relationship request.
	public func suggestions(for episode: EpisodeIdentity) -> RelationshipRequest<ResourceCollection<EpisodeIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Episodes.suggestions(episode).endpointValue)
	}
}

// MARK: - Search
extension KurozoraKit {
	/// Returns a request that performs a search.
	///
	/// - Parameters:
	///    - scope: The scope to search within.
	///    - types: The resource types to include in the search.
	///    - query: The text to search for.
	///
	/// - Returns: A configured ``SearchRequest`` ready to be executed.
	public func search(_ scope: SearchScope, types: [SearchType], query: String) -> SearchRequest {
		SearchRequest(context: RequestContext(from: self), scope: scope, types: types, query: query)
	}
}

// MARK: - Library
extension KurozoraKit {
	/// Returns a request that fetches the authenticated user's library
	/// filtered by kind and status.
	///
	/// - Parameters:
	///    - kind: The kind of library to fetch.
	///    - status: The status to filter on.
	///
	/// - Returns: A configured ``LibraryRequest`` ready to be executed.
	public func library(_ kind: LibraryKind, status: LibraryStatus) -> LibraryRequest {
		LibraryRequest(context: RequestContext(from: self), kind: kind, status: status)
	}

	/// Returns a request that fetches the authenticated user's library delta.
	///
	/// - Returns: A configured ``LibrarySyncRequest`` ready to be executed.
	public func librarySync() -> LibrarySyncRequest {
		LibrarySyncRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the watched-episode overlay for a bounded
	/// set of episode identifiers belonging to the given user.
	///
	/// - Parameters:
	///    - userIdentity: The user whose watched state to fetch.
	///    - episodeIDs: The identifiers of the episodes to look up.
	///
	/// - Returns: A configured ``WatchedOverlayRequest`` ready to be executed.
	public func watchedOverlay(forUser userIdentity: UserIdentity, episodes episodeIDs: [KurozoraItemID]) -> WatchedOverlayRequest {
		WatchedOverlayRequest(context: RequestContext(from: self), userIdentity: userIdentity, episodeIDs: episodeIDs)
	}

	/// Returns a request that fetches the favorites overlay for a bounded set of
	/// model identifiers belonging to the given user.
	///
	/// - Parameters:
	///    - userIdentity: The user whose favorites state to fetch.
	///    - kind: The kind of favorable model to look up.
	///    - itemIDs: The identifiers of the items to look up.
	///
	/// - Returns: A configured ``FavoritesOverlayRequest`` ready to be executed.
	public func favoritesOverlay(forUser userIdentity: UserIdentity, kind: FavoriteKind, itemIDs: [KurozoraItemID]) -> FavoritesOverlayRequest {
		FavoritesOverlayRequest(context: RequestContext(from: self), userIdentity: userIdentity, kind: kind, itemIDs: itemIDs)
	}

	/// Returns a request that fetches the user's notes for a bounded set of model IDs.
	///
	/// - Parameters:
	///    - userIdentity: The user whose notes to fetch.
	///    - kind: The kind of annotated model to look up.
	///    - itemIDs: The identifiers of the items to look up.
	///
	/// - Returns: A configured ``NotesOverlayRequest`` ready to be executed.
	public func notesOverlay(forUser userIdentity: UserIdentity, kind: ReviewKind, itemIDs: [KurozoraItemID]) -> NotesOverlayRequest {
		NotesOverlayRequest(context: RequestContext(from: self), userIdentity: userIdentity, kind: kind, itemIDs: itemIDs)
	}

	/// Returns a request that writes the authenticated user's note on an item.
	///
	/// - Parameters:
	///    - itemID: The identifier of the item to annotate.
	///    - kind: The kind of the annotated model.
	///    - body: The note to write. Pass `nil` or an empty string to clear it.
	///
	/// - Returns: A configured ``SetNoteRequest`` ready to be executed.
	public func setNote(on itemID: KurozoraItemID, kind: ReviewKind, body: String?) -> SetNoteRequest {
		SetNoteRequest(context: RequestContext(from: self), kind: kind, itemID: itemID, body: body)
	}

	/// Returns a request that fetches the reviews overlay for a bounded set of
	/// model identifiers belonging to the given user.
	///
	/// - Parameters:
	///    - userIdentity: The user whose reviews state to fetch.
	///    - kind: The kind of reviewable model to look up.
	///    - itemIDs: The identifiers of the items to look up.
	///
	/// - Returns: A configured ``ReviewsOverlayRequest`` ready to be executed.
	public func reviewsOverlay(forUser userIdentity: UserIdentity, kind: ReviewKind, itemIDs: [KurozoraItemID]) -> ReviewsOverlayRequest {
		ReviewsOverlayRequest(context: RequestContext(from: self), userIdentity: userIdentity, kind: kind, itemIDs: itemIDs)
	}

	/// Returns a request that adds one or more items to the authenticated
	/// user's library.
	///
	/// - Parameters:
	///    - kind: The kind of library to modify.
	///    - status: The status to assign to the items.
	///    - itemIDs: The identifiers of the items to add.
	///
	/// - Returns: A configured ``LibraryAddRequest`` ready to be executed.
	public func addToLibrary(_ kind: LibraryKind, status: LibraryStatus, itemIDs: [KurozoraItemID]) -> LibraryAddRequest {
		LibraryAddRequest(context: RequestContext(from: self), kind: kind, status: status, itemIDs: itemIDs)
	}

	/// Returns a request that updates one or more entries in the authenticated
	/// user's library.
	///
	/// - Parameters:
	///    - kind: The kind of library to modify.
	///    - itemIDs: The identifiers of the items to update.
	///
	/// - Returns: A configured ``LibraryUpdateRequest`` ready to be executed.
	public func updateInLibrary(_ kind: LibraryKind, itemIDs: [KurozoraItemID]) -> LibraryUpdateRequest {
		LibraryUpdateRequest(context: RequestContext(from: self), kind: kind, itemIDs: itemIDs)
	}

	/// Returns a request that removes one or more items from the authenticated
	/// user's library.
	///
	/// - Parameters:
	///    - kind: The kind of library to modify.
	///    - itemIDs: The identifiers of the items to remove.
	///
	/// - Returns: A configured ``LibraryRemoveRequest`` ready to be executed.
	public func removeFromLibrary(_ kind: LibraryKind, itemIDs: [KurozoraItemID]) -> LibraryRemoveRequest {
		LibraryRemoveRequest(context: RequestContext(from: self), kind: kind, itemIDs: itemIDs)
	}
}

// MARK: - Rate
extension KurozoraKit {
	/// Returns a request that fetches the rating categories of the specified review kind.
	///
	/// - Parameter kind: The review kind to fetch the rating categories of.
	///
	/// - Returns: A configured ``RatingCategoriesRequest`` ready to be executed.
	public func ratingCategories(for kind: ReviewKind) -> RatingCategoriesRequest {
		RatingCategoriesRequest(context: RequestContext(from: self), kind: kind)
	}

	/// Returns a request that submits a rating for the specified show.
	///
	/// - Parameters:
	///    - identity: The identity of the show to rate.
	///    - score: The rating to submit.
	///
	/// - Returns: A configured ``RateRequest`` ready to be executed.
	public func rate(_ identity: ShowIdentity, score: Double) -> RateRequest {
		RateRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.rate(identity).endpointValue, score: score)
	}

	/// Returns a request that submits a rating for the specified game.
	///
	/// - Parameters:
	///    - identity: The identity of the game to rate.
	///    - score: The rating to submit.
	///
	/// - Returns: A configured ``RateRequest`` ready to be executed.
	public func rate(_ identity: GameIdentity, score: Double) -> RateRequest {
		RateRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.rate(identity).endpointValue, score: score)
	}

	/// Returns a request that submits a rating for the specified literature.
	///
	/// - Parameters:
	///    - identity: The identity of the literature to rate.
	///    - score: The rating to submit.
	///
	/// - Returns: A configured ``RateRequest`` ready to be executed.
	public func rate(_ identity: LiteratureIdentity, score: Double) -> RateRequest {
		RateRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.rate(identity).endpointValue, score: score)
	}

	/// Returns a request that submits a rating for the specified character.
	///
	/// - Parameters:
	///    - identity: The identity of the character to rate.
	///    - score: The rating to submit.
	///
	/// - Returns: A configured ``RateRequest`` ready to be executed.
	public func rate(_ identity: CharacterIdentity, score: Double) -> RateRequest {
		RateRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Characters.rate(identity).endpointValue, score: score)
	}

	/// Returns a request that submits a rating for the specified person.
	///
	/// - Parameters:
	///    - identity: The identity of the person to rate.
	///    - score: The rating to submit.
	///
	/// - Returns: A configured ``RateRequest`` ready to be executed.
	public func rate(_ identity: PersonIdentity, score: Double) -> RateRequest {
		RateRequest(context: RequestContext(from: self), endpoint: KKEndpoint.People.rate(identity).endpointValue, score: score)
	}

	/// Returns a request that submits a rating for the specified song.
	///
	/// - Parameters:
	///    - identity: The identity of the song to rate.
	///    - score: The rating to submit.
	///
	/// - Returns: A configured ``RateRequest`` ready to be executed.
	public func rate(_ identity: SongIdentity, score: Double) -> RateRequest {
		RateRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Songs.rate(identity).endpointValue, score: score)
	}

	/// Returns a request that submits a rating for the specified episode.
	///
	/// - Parameters:
	///    - identity: The identity of the episode to rate.
	///    - score: The rating to submit.
	///
	/// - Returns: A configured ``RateRequest`` ready to be executed.
	public func rate(_ identity: EpisodeIdentity, score: Double) -> RateRequest {
		RateRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Episodes.rate(identity).endpointValue, score: score)
	}

	/// Returns a request that submits a rating for the specified studio.
	///
	/// - Parameters:
	///    - identity: The identity of the studio to rate.
	///    - score: The rating to submit.
	///
	/// - Returns: A configured ``RateRequest`` ready to be executed.
	public func rate(_ identity: StudioIdentity, score: Double) -> RateRequest {
		RateRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Studios.rate(identity).endpointValue, score: score)
	}

	/// Returns a request that deletes the rating for the specified show.
	///
	/// - Parameter identity: The identity of the show.
	///
	/// - Returns: A configured ``DeleteRatingRequest`` ready to be executed.
	public func deleteRating(_ identity: ShowIdentity) -> DeleteRatingRequest {
		DeleteRatingRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.rate(identity).endpointValue)
	}

	/// Returns a request that deletes the rating for the specified game.
	///
	/// - Parameter identity: The identity of the game.
	///
	/// - Returns: A configured ``DeleteRatingRequest`` ready to be executed.
	public func deleteRating(_ identity: GameIdentity) -> DeleteRatingRequest {
		DeleteRatingRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.rate(identity).endpointValue)
	}

	/// Returns a request that deletes the rating for the specified literature.
	///
	/// - Parameter identity: The identity of the literature.
	///
	/// - Returns: A configured ``DeleteRatingRequest`` ready to be executed.
	public func deleteRating(_ identity: LiteratureIdentity) -> DeleteRatingRequest {
		DeleteRatingRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.rate(identity).endpointValue)
	}

	/// Returns a request that deletes the rating for the specified character.
	///
	/// - Parameter identity: The identity of the character.
	///
	/// - Returns: A configured ``DeleteRatingRequest`` ready to be executed.
	public func deleteRating(_ identity: CharacterIdentity) -> DeleteRatingRequest {
		DeleteRatingRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Characters.rate(identity).endpointValue)
	}

	/// Returns a request that deletes the rating for the specified person.
	///
	/// - Parameter identity: The identity of the person.
	///
	/// - Returns: A configured ``DeleteRatingRequest`` ready to be executed.
	public func deleteRating(_ identity: PersonIdentity) -> DeleteRatingRequest {
		DeleteRatingRequest(context: RequestContext(from: self), endpoint: KKEndpoint.People.rate(identity).endpointValue)
	}

	/// Returns a request that deletes the rating for the specified song.
	///
	/// - Parameter identity: The identity of the song.
	///
	/// - Returns: A configured ``DeleteRatingRequest`` ready to be executed.
	public func deleteRating(_ identity: SongIdentity) -> DeleteRatingRequest {
		DeleteRatingRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Songs.rate(identity).endpointValue)
	}

	/// Returns a request that deletes the rating for the specified episode.
	///
	/// - Parameter identity: The identity of the episode.
	///
	/// - Returns: A configured ``DeleteRatingRequest`` ready to be executed.
	public func deleteRating(_ identity: EpisodeIdentity) -> DeleteRatingRequest {
		DeleteRatingRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Episodes.rate(identity).endpointValue)
	}

	/// Returns a request that deletes the rating for the specified studio.
	///
	/// - Parameter identity: The identity of the studio.
	///
	/// - Returns: A configured ``DeleteRatingRequest`` ready to be executed.
	public func deleteRating(_ identity: StudioIdentity) -> DeleteRatingRequest {
		DeleteRatingRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Studios.rate(identity).endpointValue)
	}
}

// MARK: - Stickers
extension KurozoraKit {
	/// The Kuro-chan sticker pack URL for Signal.
	public var signalStickerURL: URL {
		return URL(string: "https://signal.art/addstickers/#pack_id=a132f9a6b200d8978a5f5396decefdde&pack_key=db8680ea74e6f0fcb294bbad8dee75b9f27735a3cf81eb98f9c362a322df3177")
			?? URL(fileURLWithPath: "")
	}

	/// The Kuro-chan sticker pack URL for Telegram.
	public var telegramStickerURL: URL {
		return URL(string: "https://t.me/addstickers/KuroChanVT")
			?? URL(fileURLWithPath: "")
	}

	/// Returns a request that downloads the Kuro-chan WhatsApp sticker pack pasteboard bundle.
	///
	/// - Returns: A configured ``WhatsAppStickerBundleRequest`` ready to be executed.
	public func whatsAppStickerBundle() -> WhatsAppStickerBundleRequest {
		WhatsAppStickerBundleRequest(context: RequestContext(from: self))
	}
}

// MARK: - Favorite & Reminder
extension KurozoraKit {
	/// The reminder subscription URL for the authenticated user.
	public var reminderSubscriptionURL: URL {
		let path = KKEndpoint.Me.Reminders.download.endpointValue
		let base = self.apiEndpoint.baseURL
		return URL(string: path, relativeTo: URL(string: base))?.absoluteURL
			?? URL(string: base + path)
			?? URL(fileURLWithPath: "")
	}

	/// Returns a request that updates the favorite status of one or more library items.
	///
	/// - Parameters:
	///    - kind: The kind of library that contains the items.
	///    - itemIDs: The identifiers of the items to update.
	///
	/// - Returns: A configured ``FavoriteRequest`` ready to be executed.
	public func toggleFavorite(inLibrary kind: LibraryKind, itemIDs: [KurozoraItemID]) -> FavoriteRequest {
		FavoriteRequest(context: RequestContext(from: self), kind: kind, itemIDs: itemIDs)
	}

	/// Returns a request that updates the reminder status of one or more library items.
	///
	/// - Parameters:
	///    - kind: The kind of library that contains the items.
	///    - itemIDs: The identifiers of the items to update.
	///
	/// - Returns: A configured ``ReminderRequest`` ready to be executed.
	public func toggleReminder(inLibrary kind: LibraryKind, itemIDs: [KurozoraItemID]) -> ReminderRequest {
		ReminderRequest(context: RequestContext(from: self), kind: kind, itemIDs: itemIDs)
	}
}

// MARK: - Authentication
extension KurozoraKit {
	/// Returns a request that signs a user in with an email address and password.
	///
	/// - Parameters:
	///    - email: The user's email address.
	///    - password: The user's password.
	///
	/// - Returns: A configured ``SignInRequest`` ready to be executed.
	public func signIn(email: String, password: String) -> SignInRequest {
		SignInRequest(context: RequestContext(from: self), email: email, password: password)
	}

	/// Returns a request that signs a user in or registers a new account
	/// using Sign in with Apple.
	///
	/// - Parameter token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``SignInWithAppleRequest`` ready to be executed.
	public func signIn(withAppleIDToken token: String) -> SignInWithAppleRequest {
		SignInWithAppleRequest(context: RequestContext(from: self), token: token)
	}

	/// Returns a request that links Sign in with Apple to the authenticated user's account.
	///
	/// - Parameters:
	///    - token: The identity token returned by Sign in with Apple.
	///    - usesAppleEmail: Whether the account's email address is replaced with the Apple Account's email address.
	///
	/// - Returns: A configured ``SignInWithAppleLinkRequest`` ready to be executed.
	public func linkSignInWithApple(withAppleIDToken token: String, usesAppleEmail: Bool) -> SignInWithAppleLinkRequest {
		SignInWithAppleLinkRequest(context: RequestContext(from: self), token: token, usesAppleEmail: usesAppleEmail)
	}

	/// Returns a request that resolves a two-factor authentication challenge.
	///
	/// - Parameter token: The challenge token issued by ``SignInRequest``.
	///
	/// - Returns: A configured ``TwoFactorChallengeRequest`` ready to be executed.
	public func submitTwoFactorChallenge(token: String) -> TwoFactorChallengeRequest {
		TwoFactorChallengeRequest(context: RequestContext(from: self), challengeToken: token)
	}

	#if canImport(UIKit)
	/// Returns a request that registers a new user account.
	///
	/// - Parameters:
	///    - username: The username for the new account.
	///    - emailAddress: The email address for the new account.
	///    - password: The password for the new account.
	///    - profileImage: An optional profile image for the new account.
	///
	/// - Returns: A configured ``SignUpRequest`` ready to be executed.
	public func signUp(username: String, emailAddress: String, password: String, profileImage: UIImage? = nil) -> SignUpRequest {
		SignUpRequest(context: RequestContext(from: self), username: username, emailAddress: emailAddress, password: password, profileImage: profileImage)
	}
	#endif

	/// Returns a request that sends a password-reset link to the specified
	/// email address.
	///
	/// - Parameter emailAddress: The email address that should receive the reset link.
	///
	/// - Returns: A configured ``ResetPasswordRequest`` ready to be executed.
	public func resetPassword(emailAddress: String) -> ResetPasswordRequest {
		ResetPasswordRequest(context: RequestContext(from: self), emailAddress: emailAddress)
	}

	/// Returns a request that deletes the authenticated user's account.
	///
	/// - Parameter password: The user's password, used to confirm the deletion.
	///
	/// - Returns: A configured ``DeleteAccountRequest`` ready to be executed.
	public func deleteAccount(password: String) -> DeleteAccountRequest {
		DeleteAccountRequest(context: RequestContext(from: self), credential: .password(password))
	}

	/// Returns a request that deletes the authenticated user's account.
	///
	/// - Parameter token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``DeleteAccountRequest`` ready to be executed.
	public func deleteAccount(withAppleIDToken token: String) -> DeleteAccountRequest {
		DeleteAccountRequest(context: RequestContext(from: self), credential: .appleIDToken(token))
	}

	/// Returns a request that deletes the authenticated user's account.
	///
	/// - Parameter passkey: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``DeleteAccountRequest`` ready to be executed.
	public func deleteAccount(withPasskey passkey: String) -> DeleteAccountRequest {
		DeleteAccountRequest(context: RequestContext(from: self), credential: .passkey(passkey))
	}

	/// Returns a request that fetches the options for confirming with a passkey.
	///
	/// - Returns: A configured ``PasskeyConfirmationOptionsRequest`` ready to be executed.
	public func passkeyConfirmationOptions() -> PasskeyConfirmationOptionsRequest {
		PasskeyConfirmationOptionsRequest(context: RequestContext(from: self))
	}

	/// Returns a request that signs the authenticated user out by invalidating
	/// the current access token.
	///
	/// - Returns: A configured ``SignOutRequest`` ready to be executed.
	public func signOut() -> SignOutRequest {
		let tokenIdentifier = self.authenticationKey.components(separatedBy: "|")[0]
		return SignOutRequest(context: RequestContext(from: self), accessTokenIdentifier: tokenIdentifier)
	}
}

// MARK: - Passkeys
extension KurozoraKit {
	/// Returns a request that fetches the options for signing in with a passkey.
	///
	/// - Returns: A configured ``PasskeySignInOptionsRequest`` ready to be executed.
	public func passkeySignInOptions() -> PasskeySignInOptionsRequest {
		PasskeySignInOptionsRequest(context: RequestContext(from: self))
	}

	/// Returns a request that signs a user in with a passkey.
	///
	/// - Parameter credential: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``PasskeySignInRequest`` ready to be executed.
	public func signIn(withPasskey credential: String) -> PasskeySignInRequest {
		PasskeySignInRequest(context: RequestContext(from: self), credential: credential)
	}

	/// Returns a request that fetches the options for creating the passkey of a new account.
	///
	/// - Parameters:
	///   - username: The username of the new account.
	///   - emailAddress: The email address of the new account.
	///
	/// - Returns: A configured ``PasskeySignUpOptionsRequest`` ready to be executed.
	public func passkeySignUpOptions(username: String, emailAddress: String) -> PasskeySignUpOptionsRequest {
		PasskeySignUpOptionsRequest(context: RequestContext(from: self), username: username, emailAddress: emailAddress)
	}

	#if canImport(UIKit)
	/// Returns a request that creates a new account with a passkey.
	///
	/// - Parameters:
	///   - credential: The passkey registration encoded as WebAuthn JSON.
	///   - name: The name of the passkey.
	///   - profileImage: The profile image of the new account.
	///
	/// - Returns: A configured ``PasskeySignUpRequest`` ready to be executed.
	public func signUp(withPasskey credential: String, named name: String, profileImage: UIImage? = nil) -> PasskeySignUpRequest {
		PasskeySignUpRequest(context: RequestContext(from: self), name: name, credential: credential, profileImageData: profileImage?.jpegData(compressionQuality: 0.1))
	}
	#endif

	/// Returns a request that fetches the authenticated user's passkeys.
	///
	/// - Returns: A configured ``PasskeysRequest`` ready to be executed.
	public func passkeys() -> PasskeysRequest {
		PasskeysRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the options for adding a passkey.
	///
	/// - Parameter password: The user's password.
	///
	/// - Returns: A configured ``PasskeyRegistrationOptionsRequest`` ready to be executed.
	public func passkeyRegistrationOptions(password: String) -> PasskeyRegistrationOptionsRequest {
		PasskeyRegistrationOptionsRequest(context: RequestContext(from: self), credential: .password(password))
	}

	/// Returns a request that fetches the options for adding a passkey.
	///
	/// - Parameter token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``PasskeyRegistrationOptionsRequest`` ready to be executed.
	public func passkeyRegistrationOptions(withAppleIDToken token: String) -> PasskeyRegistrationOptionsRequest {
		PasskeyRegistrationOptionsRequest(context: RequestContext(from: self), credential: .appleIDToken(token))
	}

	/// Returns a request that fetches the options for adding a passkey.
	///
	/// - Parameter passkey: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``PasskeyRegistrationOptionsRequest`` ready to be executed.
	public func passkeyRegistrationOptions(withPasskey passkey: String) -> PasskeyRegistrationOptionsRequest {
		PasskeyRegistrationOptionsRequest(context: RequestContext(from: self), credential: .passkey(passkey))
	}

	/// Returns a request that adds a passkey to the authenticated user.
	///
	/// - Parameters:
	///   - credential: The passkey registration encoded as WebAuthn JSON.
	///   - name: The name of the passkey.
	///
	/// - Returns: A configured ``AddPasskeyRequest`` ready to be executed.
	public func addPasskey(_ credential: String, named name: String) -> AddPasskeyRequest {
		AddPasskeyRequest(context: RequestContext(from: self), name: name, credential: credential)
	}

	/// Returns a request that removes a passkey from the authenticated user.
	///
	/// - Parameters:
	///   - passkey: The passkey to remove.
	///   - password: The user's password.
	///
	/// - Returns: A configured ``DeletePasskeyRequest`` ready to be executed.
	public func deletePasskey(_ passkey: Passkey, password: String) -> DeletePasskeyRequest {
		DeletePasskeyRequest(context: RequestContext(from: self), passkeyID: passkey.id, credential: .password(password))
	}

	/// Returns a request that removes a passkey from the authenticated user.
	///
	/// - Parameters:
	///   - passkey: The passkey to remove.
	///   - token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``DeletePasskeyRequest`` ready to be executed.
	public func deletePasskey(_ passkey: Passkey, withAppleIDToken token: String) -> DeletePasskeyRequest {
		DeletePasskeyRequest(context: RequestContext(from: self), passkeyID: passkey.id, credential: .appleIDToken(token))
	}

	/// Returns a request that removes a passkey from the authenticated user.
	///
	/// - Parameters:
	///   - passkey: The passkey to remove.
	///   - assertion: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``DeletePasskeyRequest`` ready to be executed.
	public func deletePasskey(_ passkey: Passkey, withPasskey assertion: String) -> DeletePasskeyRequest {
		DeletePasskeyRequest(context: RequestContext(from: self), passkeyID: passkey.id, credential: .passkey(assertion))
	}
}

// MARK: - Password
extension KurozoraKit {
	/// Returns a request that changes the authenticated user's password.
	///
	/// - Parameters:
	///   - newPassword: The new password.
	///   - confirmation: The new password typed a second time.
	///   - password: The user's current password.
	///
	/// - Returns: A configured ``UpdatePasswordRequest`` ready to be executed.
	public func updatePassword(to newPassword: String, confirmation: String, password: String) -> UpdatePasswordRequest {
		UpdatePasswordRequest(context: RequestContext(from: self), newPassword: newPassword, newPasswordConfirmation: confirmation, credential: .password(password))
	}

	/// Returns a request that changes the authenticated user's password.
	///
	/// - Parameters:
	///   - newPassword: The new password.
	///   - confirmation: The new password typed a second time.
	///   - token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``UpdatePasswordRequest`` ready to be executed.
	public func updatePassword(to newPassword: String, confirmation: String, withAppleIDToken token: String) -> UpdatePasswordRequest {
		UpdatePasswordRequest(context: RequestContext(from: self), newPassword: newPassword, newPasswordConfirmation: confirmation, credential: .appleIDToken(token))
	}

	/// Returns a request that changes the authenticated user's password.
	///
	/// - Parameters:
	///   - newPassword: The new password.
	///   - confirmation: The new password typed a second time.
	///   - passkey: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``UpdatePasswordRequest`` ready to be executed.
	public func updatePassword(to newPassword: String, confirmation: String, withPasskey passkey: String) -> UpdatePasswordRequest {
		UpdatePasswordRequest(context: RequestContext(from: self), newPassword: newPassword, newPasswordConfirmation: confirmation, credential: .passkey(passkey))
	}
}

// MARK: - Two-Factor Authentication
extension KurozoraKit {
	/// Returns a request that starts setting up two-factor authentication.
	///
	/// - Parameter password: The user's password.
	///
	/// - Returns: A configured ``EnableTwoFactorRequest`` ready to be executed.
	public func enableTwoFactor(password: String) -> EnableTwoFactorRequest {
		EnableTwoFactorRequest(context: RequestContext(from: self), credential: .password(password))
	}

	/// Returns a request that starts setting up two-factor authentication.
	///
	/// - Parameter token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``EnableTwoFactorRequest`` ready to be executed.
	public func enableTwoFactor(withAppleIDToken token: String) -> EnableTwoFactorRequest {
		EnableTwoFactorRequest(context: RequestContext(from: self), credential: .appleIDToken(token))
	}

	/// Returns a request that starts setting up two-factor authentication.
	///
	/// - Parameter passkey: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``EnableTwoFactorRequest`` ready to be executed.
	public func enableTwoFactor(withPasskey passkey: String) -> EnableTwoFactorRequest {
		EnableTwoFactorRequest(context: RequestContext(from: self), credential: .passkey(passkey))
	}

	/// Returns a request that finishes setting up two-factor authentication.
	///
	/// - Parameter code: The verification code from the authenticator app.
	///
	/// - Returns: A configured ``ConfirmTwoFactorRequest`` ready to be executed.
	public func confirmTwoFactor(code: String) -> ConfirmTwoFactorRequest {
		ConfirmTwoFactorRequest(context: RequestContext(from: self), code: code)
	}

	/// Returns a request that fetches the recovery codes.
	///
	/// - Parameter password: The user's password.
	///
	/// - Returns: A configured ``TwoFactorRecoveryCodesRequest`` ready to be executed.
	public func twoFactorRecoveryCodes(password: String) -> TwoFactorRecoveryCodesRequest {
		TwoFactorRecoveryCodesRequest(context: RequestContext(from: self), regenerates: false, credential: .password(password))
	}

	/// Returns a request that fetches the recovery codes.
	///
	/// - Parameter token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``TwoFactorRecoveryCodesRequest`` ready to be executed.
	public func twoFactorRecoveryCodes(withAppleIDToken token: String) -> TwoFactorRecoveryCodesRequest {
		TwoFactorRecoveryCodesRequest(context: RequestContext(from: self), regenerates: false, credential: .appleIDToken(token))
	}

	/// Returns a request that fetches the recovery codes.
	///
	/// - Parameter passkey: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``TwoFactorRecoveryCodesRequest`` ready to be executed.
	public func twoFactorRecoveryCodes(withPasskey passkey: String) -> TwoFactorRecoveryCodesRequest {
		TwoFactorRecoveryCodesRequest(context: RequestContext(from: self), regenerates: false, credential: .passkey(passkey))
	}

	/// Returns a request that replaces the recovery codes.
	///
	/// - Parameter password: The user's password.
	///
	/// - Returns: A configured ``TwoFactorRecoveryCodesRequest`` ready to be executed.
	public func regenerateTwoFactorRecoveryCodes(password: String) -> TwoFactorRecoveryCodesRequest {
		TwoFactorRecoveryCodesRequest(context: RequestContext(from: self), regenerates: true, credential: .password(password))
	}

	/// Returns a request that replaces the recovery codes.
	///
	/// - Parameter token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``TwoFactorRecoveryCodesRequest`` ready to be executed.
	public func regenerateTwoFactorRecoveryCodes(withAppleIDToken token: String) -> TwoFactorRecoveryCodesRequest {
		TwoFactorRecoveryCodesRequest(context: RequestContext(from: self), regenerates: true, credential: .appleIDToken(token))
	}

	/// Returns a request that replaces the recovery codes.
	///
	/// - Parameter passkey: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``TwoFactorRecoveryCodesRequest`` ready to be executed.
	public func regenerateTwoFactorRecoveryCodes(withPasskey passkey: String) -> TwoFactorRecoveryCodesRequest {
		TwoFactorRecoveryCodesRequest(context: RequestContext(from: self), regenerates: true, credential: .passkey(passkey))
	}

	/// Returns a request that turns off two-factor authentication.
	///
	/// - Parameter password: The user's password.
	///
	/// - Returns: A configured ``DisableTwoFactorRequest`` ready to be executed.
	public func disableTwoFactor(password: String) -> DisableTwoFactorRequest {
		DisableTwoFactorRequest(context: RequestContext(from: self), credential: .password(password))
	}

	/// Returns a request that turns off two-factor authentication.
	///
	/// - Parameter token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``DisableTwoFactorRequest`` ready to be executed.
	public func disableTwoFactor(withAppleIDToken token: String) -> DisableTwoFactorRequest {
		DisableTwoFactorRequest(context: RequestContext(from: self), credential: .appleIDToken(token))
	}

	/// Returns a request that turns off two-factor authentication.
	///
	/// - Parameter passkey: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``DisableTwoFactorRequest`` ready to be executed.
	public func disableTwoFactor(withPasskey passkey: String) -> DisableTwoFactorRequest {
		DisableTwoFactorRequest(context: RequestContext(from: self), credential: .passkey(passkey))
	}
}

// MARK: - Profile (Me)
extension KurozoraKit {
	/// Returns a request that fetches the authenticated user's profile details.
	public func profileDetails() -> ProfileDetailsRequest {
		ProfileDetailsRequest(context: RequestContext(from: self))
	}

	#if canImport(UIKit)
	/// Returns a request that updates the authenticated user's profile information.
	///
	/// - Parameter update: The profile fields to update.
	///
	/// - Returns: A configured ``UpdateProfileRequest`` ready to be executed.
	public func updateProfile(_ update: ProfileUpdateRequest) -> UpdateProfileRequest {
		UpdateProfileRequest(context: RequestContext(from: self), update: update)
	}
	#endif

	/// Returns a request that fetches the authenticated user's settings.
	///
	/// - Returns: A configured ``MeSettingsRequest`` ready to be executed.
	public func mySettings() -> MeSettingsRequest {
		MeSettingsRequest(context: RequestContext(from: self))
	}

	/// Returns a request that updates the authenticated user's settings.
	///
	/// - Returns: A configured ``UpdateMeSettingsRequest`` ready to be executed.
	public func updateSettings() -> UpdateMeSettingsRequest {
		UpdateMeSettingsRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the authenticated user's followers or
	/// following list.
	///
	/// - Parameter listType: The follow list to fetch.
	///
	/// - Returns: A configured ``MyFollowListRequest`` ready to be executed.
	public func myFollowList(_ listType: UsersListType) -> MyFollowListRequest {
		MyFollowListRequest(context: RequestContext(from: self), listType: listType)
	}

	/// Returns a request that fetches the authenticated user's blocked users list.
	///
	/// - Returns: A configured ``MyBlockListRequest`` ready to be executed.
	public func myBlockList() -> MyBlockListRequest {
		MyBlockListRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the authenticated user's up-next episodes.
	///
	/// - Parameter showIdentity: An optional show to scope the up-next list to.
	///
	/// - Returns: A configured ``UpNextEpisodesRequest`` ready to be executed.
	public func upNextEpisodes(for showIdentity: ShowIdentity? = nil) -> UpNextEpisodesRequest {
		UpNextEpisodesRequest(context: RequestContext(from: self), showIdentity: showIdentity)
	}

	/// Returns a request that fetches the authenticated user's recently watched episodes.
	///
	/// - Parameter showIdentity: An optional show to scope the watched list to.
	///
	/// - Returns: A configured ``WatchedEpisodesRequest`` ready to be executed.
	public func watchedEpisodes(for showIdentity: ShowIdentity? = nil) -> WatchedEpisodesRequest {
		WatchedEpisodesRequest(context: RequestContext(from: self), showIdentity: showIdentity)
	}
}

// MARK: - Email Verification
extension KurozoraKit {
	/// Returns a request that sends a new email verification link to the authenticated user.
	///
	/// - Returns: A configured ``SendEmailVerificationRequest`` ready to be executed.
	public func sendEmailVerification() -> SendEmailVerificationRequest {
		SendEmailVerificationRequest(context: RequestContext(from: self))
	}
}

// MARK: - Family
extension KurozoraKit {
	/// Returns a request that fetches the authenticated user's child accounts.
	///
	/// - Returns: A configured ``FamilyRequest`` ready to be executed.
	public func family() -> FamilyRequest {
		FamilyRequest(context: RequestContext(from: self))
	}

	#if canImport(UIKit)
	/// Returns a request that creates a child account in the authenticated user's family.
	///
	/// - Parameters:
	///    - username: The username for the child account.
	///    - emailAddress: The email address for the child account.
	///    - password: The password for the child account.
	///    - profileImage: An optional profile image for the child account.
	///
	/// - Returns: A configured ``CreateChildAccountRequest`` ready to be executed.
	public func createChildAccount(username: String, emailAddress: String, password: String, profileImage: UIImage? = nil) -> CreateChildAccountRequest {
		CreateChildAccountRequest(context: RequestContext(from: self), username: username, emailAddress: emailAddress, password: password, profileImage: profileImage)
	}
	#endif

	/// Returns a request that invites an account to the authenticated user's family.
	///
	/// - Parameter emailAddress: The email address of the account to invite.
	///
	/// - Returns: A configured ``InviteToFamilyRequest`` ready to be executed.
	public func inviteToFamily(emailAddress: String) -> InviteToFamilyRequest {
		InviteToFamilyRequest(context: RequestContext(from: self), emailAddress: emailAddress)
	}

	/// Returns a request that updates the preferences of a child account.
	///
	/// - Parameter userIdentity: The child account to update.
	///
	/// - Returns: A configured ``UpdateChildAccountRequest`` ready to be executed.
	public func updateChildAccount(_ userIdentity: UserIdentity) -> UpdateChildAccountRequest {
		UpdateChildAccountRequest(context: RequestContext(from: self), userIdentity: userIdentity)
	}

	/// Returns a request that disconnects a child account from the authenticated user's family.
	///
	/// - Parameters:
	///   - userIdentity: The child account to disconnect.
	///   - password: The user's password.
	///
	/// - Returns: A configured ``DisconnectChildAccountRequest`` ready to be executed.
	public func disconnectChildAccount(_ userIdentity: UserIdentity, password: String) -> DisconnectChildAccountRequest {
		DisconnectChildAccountRequest(context: RequestContext(from: self), userIdentity: userIdentity, credential: .password(password))
	}

	/// Returns a request that disconnects a child account from the authenticated user's family.
	///
	/// - Parameters:
	///   - userIdentity: The child account to disconnect.
	///   - token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``DisconnectChildAccountRequest`` ready to be executed.
	public func disconnectChildAccount(_ userIdentity: UserIdentity, withAppleIDToken token: String) -> DisconnectChildAccountRequest {
		DisconnectChildAccountRequest(context: RequestContext(from: self), userIdentity: userIdentity, credential: .appleIDToken(token))
	}

	/// Returns a request that disconnects a child account from the authenticated user's family.
	///
	/// - Parameters:
	///   - userIdentity: The child account to disconnect.
	///   - passkey: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``DisconnectChildAccountRequest`` ready to be executed.
	public func disconnectChildAccount(_ userIdentity: UserIdentity, withPasskey passkey: String) -> DisconnectChildAccountRequest {
		DisconnectChildAccountRequest(context: RequestContext(from: self), userIdentity: userIdentity, credential: .passkey(passkey))
	}
}

// MARK: - Sessions & Access Tokens
extension KurozoraKit {
	/// Returns a request that fetches the authenticated user's access tokens.
	public func accessTokens() -> AccessTokensRequest {
		AccessTokensRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the details for the specified access token.
	///
	/// - Parameter accessToken: The access token whose details to fetch.
	///
	/// - Returns: A configured ``AccessTokenDetailRequest`` ready to be executed.
	public func accessTokenDetail(_ accessToken: String) -> AccessTokenDetailRequest {
		AccessTokenDetailRequest(context: RequestContext(from: self), accessToken: accessToken)
	}

	/// Returns a request that registers an APN device token with the current
	/// access token.
	///
	/// - Parameter apnDeviceToken: The APN device token to register.
	///
	/// - Returns: A configured ``UpdateAPNTokenRequest`` ready to be executed.
	public func updateAccessToken(withAPNToken apnDeviceToken: String) -> UpdateAPNTokenRequest {
		let tokenID = self.authenticationKey.components(separatedBy: "|")[0]
		return UpdateAPNTokenRequest(context: RequestContext(from: self), accessTokenID: tokenID, apnDeviceToken: apnDeviceToken)
	}

	/// Returns a request that deletes the specified access token from the
	/// authenticated user's active sessions.
	///
	/// - Parameter accessToken: The access token to delete.
	///
	/// - Returns: A configured ``DeleteAccessTokenRequest`` ready to be executed.
	public func deleteAccessToken(_ accessToken: String) -> DeleteAccessTokenRequest {
		let tokenID = accessToken.components(separatedBy: "|")[0]
		return DeleteAccessTokenRequest(context: RequestContext(from: self), accessTokenID: tokenID)
	}

	/// Returns a request that deletes the specified access tokens from the
	/// authenticated user's active sessions.
	///
	/// - Parameters:
	///    - accessTokens: The access tokens to delete.
	///    - password: The authenticated user's password, used to confirm the action.
	///
	/// - Returns: A configured ``DeleteAccessTokensRequest`` ready to be executed.
	public func deleteAccessTokens(_ accessTokens: [AccessToken], password: String) -> DeleteAccessTokensRequest {
		DeleteAccessTokensRequest(context: RequestContext(from: self), accessTokens: accessTokens, credential: .password(password))
	}

	/// Returns a request that deletes the specified access tokens.
	///
	/// - Parameters:
	///    - accessTokens: The access tokens to delete.
	///    - token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``DeleteAccessTokensRequest`` ready to be executed.
	public func deleteAccessTokens(_ accessTokens: [AccessToken], withAppleIDToken token: String) -> DeleteAccessTokensRequest {
		DeleteAccessTokensRequest(context: RequestContext(from: self), accessTokens: accessTokens, credential: .appleIDToken(token))
	}

	/// Returns a request that deletes the specified access tokens.
	///
	/// - Parameters:
	///    - accessTokens: The access tokens to delete.
	///    - passkey: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``DeleteAccessTokensRequest`` ready to be executed.
	public func deleteAccessTokens(_ accessTokens: [AccessToken], withPasskey passkey: String) -> DeleteAccessTokensRequest {
		DeleteAccessTokensRequest(context: RequestContext(from: self), accessTokens: accessTokens, credential: .passkey(passkey))
	}

	/// Returns a request that deletes every access token except the current one from the
	/// authenticated user's active sessions.
	///
	/// - Parameter password: The authenticated user's password, used to confirm the action.
	///
	/// - Returns: A configured ``DeleteAccessTokensRequest`` ready to be executed.
	public func deleteAllAccessTokens(password: String) -> DeleteAccessTokensRequest {
		DeleteAccessTokensRequest(context: RequestContext(from: self), deleteAll: true, credential: .password(password))
	}

	/// Returns a request that deletes every access token except the current one.
	///
	/// - Parameter token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``DeleteAccessTokensRequest`` ready to be executed.
	public func deleteAllAccessTokens(withAppleIDToken token: String) -> DeleteAccessTokensRequest {
		DeleteAccessTokensRequest(context: RequestContext(from: self), deleteAll: true, credential: .appleIDToken(token))
	}

	/// Returns a request that deletes every access token except the current one.
	///
	/// - Parameter passkey: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``DeleteAccessTokensRequest`` ready to be executed.
	public func deleteAllAccessTokens(withPasskey passkey: String) -> DeleteAccessTokensRequest {
		DeleteAccessTokensRequest(context: RequestContext(from: self), deleteAll: true, credential: .passkey(passkey))
	}

	/// Returns a request that fetches the authenticated user's sessions.
	public func sessions() -> SessionsRequest {
		SessionsRequest(context: RequestContext(from: self))
	}

	/// Returns a request that deletes the specified session from the
	/// authenticated user's active sessions.
	///
	/// - Parameter sessionIdentity: The identity of the session to delete.
	///
	/// - Returns: A configured ``DeleteSessionRequest`` ready to be executed.
	public func deleteSession(_ sessionIdentity: SessionIdentity) -> DeleteSessionRequest {
		DeleteSessionRequest(context: RequestContext(from: self), sessionIdentity: sessionIdentity)
	}

	/// Returns a request that deletes the specified sessions from the
	/// authenticated user's active sessions.
	///
	/// - Parameters:
	///    - sessionIdentities: The identities of the sessions to delete.
	///    - password: The authenticated user's password, used to confirm the action.
	///
	/// - Returns: A configured ``DeleteSessionsRequest`` ready to be executed.
	public func deleteSessions(_ sessionIdentities: [SessionIdentity], password: String) -> DeleteSessionsRequest {
		DeleteSessionsRequest(context: RequestContext(from: self), identities: sessionIdentities, credential: .password(password))
	}

	/// Returns a request that deletes the specified sessions.
	///
	/// - Parameters:
	///    - sessionIdentities: The identities of the sessions to delete.
	///    - token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``DeleteSessionsRequest`` ready to be executed.
	public func deleteSessions(_ sessionIdentities: [SessionIdentity], withAppleIDToken token: String) -> DeleteSessionsRequest {
		DeleteSessionsRequest(context: RequestContext(from: self), identities: sessionIdentities, credential: .appleIDToken(token))
	}

	/// Returns a request that deletes the specified sessions.
	///
	/// - Parameters:
	///    - sessionIdentities: The identities of the sessions to delete.
	///    - passkey: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``DeleteSessionsRequest`` ready to be executed.
	public func deleteSessions(_ sessionIdentities: [SessionIdentity], withPasskey passkey: String) -> DeleteSessionsRequest {
		DeleteSessionsRequest(context: RequestContext(from: self), identities: sessionIdentities, credential: .passkey(passkey))
	}

	/// Returns a request that deletes every session from the authenticated user's active sessions.
	///
	/// - Parameter password: The authenticated user's password, used to confirm the action.
	///
	/// - Returns: A configured ``DeleteSessionsRequest`` ready to be executed.
	public func deleteAllSessions(password: String) -> DeleteSessionsRequest {
		DeleteSessionsRequest(context: RequestContext(from: self), deleteAll: true, credential: .password(password))
	}

	/// Returns a request that deletes every session from the authenticated user's active sessions.
	///
	/// - Parameter token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``DeleteSessionsRequest`` ready to be executed.
	public func deleteAllSessions(withAppleIDToken token: String) -> DeleteSessionsRequest {
		DeleteSessionsRequest(context: RequestContext(from: self), deleteAll: true, credential: .appleIDToken(token))
	}

	/// Returns a request that deletes every session from the authenticated user's active sessions.
	///
	/// - Parameter passkey: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``DeleteSessionsRequest`` ready to be executed.
	public func deleteAllSessions(withPasskey passkey: String) -> DeleteSessionsRequest {
		DeleteSessionsRequest(context: RequestContext(from: self), deleteAll: true, credential: .passkey(passkey))
	}
}

// MARK: - Library Extras
extension KurozoraKit {
	/// Returns a request that clears all items from the authenticated user's
	/// library for the specified kind.
	///
	/// - Parameters:
	///    - kind: The kind of library to clear.
	///    - password: The user's password, used to confirm the clear.
	///
	/// - Returns: A configured ``ClearLibraryRequest`` ready to be executed.
	public func clearLibrary(_ kind: LibraryKind, password: String) -> ClearLibraryRequest {
		ClearLibraryRequest(context: RequestContext(from: self), kind: kind, credential: .password(password))
	}

	/// Returns a request that clears the authenticated user's library of the specified kind.
	///
	/// - Parameters:
	///    - kind: The kind of library to clear.
	///    - token: The identity token returned by Sign in with Apple.
	///
	/// - Returns: A configured ``ClearLibraryRequest`` ready to be executed.
	public func clearLibrary(_ kind: LibraryKind, withAppleIDToken token: String) -> ClearLibraryRequest {
		ClearLibraryRequest(context: RequestContext(from: self), kind: kind, credential: .appleIDToken(token))
	}

	/// Returns a request that clears the authenticated user's library of the specified kind.
	///
	/// - Parameters:
	///    - kind: The kind of library to clear.
	///    - passkey: The passkey assertion encoded as WebAuthn JSON.
	///
	/// - Returns: A configured ``ClearLibraryRequest`` ready to be executed.
	public func clearLibrary(_ kind: LibraryKind, withPasskey passkey: String) -> ClearLibraryRequest {
		ClearLibraryRequest(context: RequestContext(from: self), kind: kind, credential: .passkey(passkey))
	}

	/// Returns a request that imports a library file into the authenticated
	/// user's library.
	///
	/// - Parameters:
	///    - kind: The kind of library to import into. Use `nil` to identify from the file.
	///    - service: The source service that produced the file.
	///    - behavior: The merge behavior to apply during import.
	///    - filePath: The location of the file to import.
	///
	/// - Returns: A configured ``ImportLibraryRequest`` ready to be executed.
	public func importLibrary(_ kind: LibraryKind? = nil, service: LibraryImport.Service, behavior: LibraryImport.Behavior, filePath: URL) -> ImportLibraryRequest {
		ImportLibraryRequest(context: RequestContext(from: self), kind: kind, service: service, behavior: behavior, filePath: filePath)
	}

	/// Returns a request that fetches the authenticated user's favorites for
	/// the specified library kind.
	///
	/// - Parameter kind: The kind of library to fetch favorites for.
	///
	/// - Returns: A configured ``MyFavoritesRequest`` ready to be executed.
	public func myFavorites(_ kind: LibraryKind) -> MyFavoritesRequest {
		MyFavoritesRequest(context: RequestContext(from: self), kind: kind)
	}

	/// Returns a request that fetches the authenticated user's reminders for
	/// the specified library kind.
	///
	/// - Parameter kind: The kind of library to fetch reminders for.
	///
	/// - Returns: A configured ``MyRemindersRequest`` ready to be executed.
	public func myReminders(_ kind: LibraryKind) -> MyRemindersRequest {
		MyRemindersRequest(context: RequestContext(from: self), kind: kind)
	}
}

// MARK: - Library Embeds
extension KurozoraKit {
	/// Returns a request that fetches the authenticated user's library embeds.
	///
	/// - Returns: A configured ``LibraryEmbedsRequest`` ready to be executed.
	public func libraryEmbeds() -> LibraryEmbedsRequest {
		LibraryEmbedsRequest(context: RequestContext(from: self))
	}

	/// Returns a request that adds a library embed to the authenticated user.
	///
	/// - Returns: A configured ``AddLibraryEmbedRequest`` ready to be executed.
	public func addLibraryEmbed() -> AddLibraryEmbedRequest {
		AddLibraryEmbedRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the details of a library embed.
	///
	/// - Parameter libraryEmbed: The library embed to fetch.
	///
	/// - Returns: A configured ``LibraryEmbedDetailRequest`` ready to be executed.
	public func libraryEmbedDetail(_ libraryEmbed: LibraryEmbed) -> LibraryEmbedDetailRequest {
		LibraryEmbedDetailRequest(context: RequestContext(from: self), libraryEmbedID: libraryEmbed.id.rawValue)
	}

	/// Returns a request that updates the options of a library embed.
	///
	/// - Parameter libraryEmbed: The library embed to update.
	///
	/// - Returns: A configured ``UpdateLibraryEmbedRequest`` ready to be executed.
	public func updateLibraryEmbed(_ libraryEmbed: LibraryEmbed) -> UpdateLibraryEmbedRequest {
		UpdateLibraryEmbedRequest(context: RequestContext(from: self), libraryEmbedID: libraryEmbed.id.rawValue)
	}

	/// Returns a request that removes a library embed from the authenticated user.
	///
	/// - Parameter libraryEmbed: The library embed to remove.
	///
	/// - Returns: A configured ``DeleteLibraryEmbedRequest`` ready to be executed.
	public func deleteLibraryEmbed(_ libraryEmbed: LibraryEmbed) -> DeleteLibraryEmbedRequest {
		DeleteLibraryEmbedRequest(context: RequestContext(from: self), libraryEmbedID: libraryEmbed.id.rawValue)
	}
}

// MARK: - Broadcasting
extension KurozoraKit {
	/// Returns a request that signs the authenticated user's private realtime channel for the given socket identifier.
	///
	/// - Parameter socketID: The socket identifier issued during the realtime handshake.
	public func broadcastingAuth(socketID: String) -> BroadcastingAuthRequest {
		BroadcastingAuthRequest(context: RequestContext(from: self), socketID: socketID)
	}
}

// MARK: - Notifications
extension KurozoraKit {
	/// Returns a request that fetches the authenticated user's notifications.
	public func notifications() -> NotificationsRequest {
		NotificationsRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the details of a notification.
	///
	/// - Parameter identity: The identity of the notification to fetch.
	///
	/// - Returns: A configured ``NotificationDetailRequest`` ready to be executed.
	public func notificationDetail(_ identity: any KurozoraItem) -> NotificationDetailRequest {
		NotificationDetailRequest(context: RequestContext(from: self), identity: identity)
	}

	/// Returns a request that updates the read status of a notification.
	///
	/// - Parameters:
	///    - notificationID: The identifier of the notification to update.
	///    - readStatus: The new read status for the notification.
	///
	/// - Returns: A configured ``UpdateNotificationRequest`` ready to be executed.
	public func updateNotification(_ notificationID: String, readStatus: ReadStatus) -> UpdateNotificationRequest {
		UpdateNotificationRequest(context: RequestContext(from: self), notificationID: notificationID, readStatus: readStatus)
	}

	/// Returns a request that deletes a notification.
	///
	/// - Parameter identity: The identity of the notification to delete.
	///
	/// - Returns: A configured ``DeleteNotificationRequest`` ready to be executed.
	public func deleteNotification(_ identity: any KurozoraItem) -> DeleteNotificationRequest {
		DeleteNotificationRequest(context: RequestContext(from: self), identity: identity)
	}

	/// Returns a request that deletes multiple notifications in a single call.
	///
	/// - Parameter identities: The identities of the notifications to delete.
	///
	/// - Returns: A configured ``DeleteNotificationRequest`` ready to be executed.
	public func deleteNotifications(_ identities: [any KurozoraItem]) -> DeleteNotificationRequest {
		DeleteNotificationRequest(context: RequestContext(from: self), identities: identities)
	}

	/// Returns a request that deletes every notification belonging to the authenticated user.
	///
	/// - Returns: A configured ``DeleteNotificationRequest`` ready to be executed.
	public func deleteAllNotifications() -> DeleteNotificationRequest {
		DeleteNotificationRequest(context: RequestContext(from: self), deleteAll: true)
	}
}

// MARK: - User Relations
extension KurozoraKit {
	/// Returns a request that fetches the global user index.
	///
	/// - Returns: A configured ``UserIndexRequest`` ready to be executed.
	public func userIndex() -> UserIndexRequest {
		UserIndexRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the users ranked by reputation.
	///
	/// - Returns: A configured ``ReputationLeaderboardRequest`` ready to be executed.
	public func reputationLeaderboard() -> ReputationLeaderboardRequest {
		ReputationLeaderboardRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches a user's followers or following list.
	///
	/// - Parameters:
	///    - userIdentity: The identity of the user.
	///    - listType: The follow list to fetch.
	///
	/// - Returns: A configured ``UserFollowListRequest`` ready to be executed.
	public func followList(forUser userIdentity: UserIdentity, _ listType: UsersListType) -> UserFollowListRequest {
		UserFollowListRequest(context: RequestContext(from: self), userIdentity: userIdentity, listType: listType)
	}

	/// Returns a request that fetches a user's block list.
	///
	/// - Parameter userIdentity: The identity of the user.
	///
	/// - Returns: A configured ``UserBlockListRequest`` ready to be executed.
	public func blockList(forUser userIdentity: UserIdentity) -> UserBlockListRequest {
		UserBlockListRequest(context: RequestContext(from: self), userIdentity: userIdentity)
	}

	/// Returns a request that toggles the follow status for the specified user.
	///
	/// - Parameter userIdentity: The identity of the user to follow or unfollow.
	///
	/// - Returns: A configured ``ToggleFollowRequest`` ready to be executed.
	public func toggleFollow(_ userIdentity: UserIdentity) -> ToggleFollowRequest {
		ToggleFollowRequest(context: RequestContext(from: self), userIdentity: userIdentity)
	}

	/// Returns a request that toggles the block status for the specified user.
	///
	/// - Parameter userIdentity: The identity of the user to block or unblock.
	///
	/// - Returns: A configured ``ToggleBlockRequest`` ready to be executed.
	public func toggleBlock(_ userIdentity: UserIdentity) -> ToggleBlockRequest {
		ToggleBlockRequest(context: RequestContext(from: self), userIdentity: userIdentity)
	}

	/// Returns a request that issues a moderation timeout against the specified user.
	///
	/// - Parameters:
	///    - userIdentity: The identity of the user to time out.
	///    - duration: The preset duration of the timeout, or ``TimeoutDuration/permanent`` for a permanent ban.
	///    - reason: The category of the reason the timeout is being issued.
	///    - note: An optional staff-authored note attached to the timeout.
	///
	/// - Returns: A configured ``IssueTimeoutRequest`` ready to be executed.
	public func issueTimeout(_ userIdentity: UserIdentity, duration: TimeoutDuration, reason: TimeoutReason, note: String? = nil) -> IssueTimeoutRequest {
		IssueTimeoutRequest(context: RequestContext(from: self), userIdentity: userIdentity, duration: duration, reason: reason, note: note)
	}

	/// Returns a request that revokes the currently active moderation timeout on the specified user.
	///
	/// - Parameter userIdentity: The identity of the user whose timeout should be revoked.
	///
	/// - Returns: A configured ``RevokeTimeoutRequest`` ready to be executed.
	public func revokeTimeout(_ userIdentity: UserIdentity) -> RevokeTimeoutRequest {
		RevokeTimeoutRequest(context: RequestContext(from: self), userIdentity: userIdentity)
	}

	/// Returns a request that files an appeal against the authenticated user's currently active timeout.
	///
	/// - Parameter message: The user-authored appeal message.
	///
	/// - Returns: A configured ``AppealTimeoutRequest`` ready to be executed.
	public func appealTimeout(message: String) -> AppealTimeoutRequest {
		AppealTimeoutRequest(context: RequestContext(from: self), message: message)
	}

	/// Returns a request that updates the authenticated user's existing timeout appeal.
	///
	/// - Parameter message: The replacement appeal message.
	///
	/// - Returns: A configured ``UpdateTimeoutAppealRequest`` ready to be executed.
	public func updateAppealTimeout(message: String) -> UpdateTimeoutAppealRequest {
		UpdateTimeoutAppealRequest(context: RequestContext(from: self), message: message)
	}

	/// Returns a request that fetches a user's favorites filtered by library kind.
	///
	/// - Parameters:
	///    - userIdentity: The identity of the user.
	///    - kind: The kind of library to fetch favorites for.
	///
	/// - Returns: A configured ``UserFavoritesRequest`` ready to be executed.
	public func favorites(forUser userIdentity: UserIdentity, kind: LibraryKind) -> UserFavoritesRequest {
		UserFavoritesRequest(context: RequestContext(from: self), userIdentity: userIdentity, kind: kind)
	}

	/// Returns a request that fetches a user's library entries with the
	/// specified filters.
	///
	/// - Parameters:
	///    - userIdentity: The identity of the user.
	///    - kind: The kind of library to fetch.
	///    - status: The status to filter on.
	///
	/// - Returns: A configured ``UserLibraryRequest`` ready to be executed.
	public func library(forUser userIdentity: UserIdentity, kind: LibraryKind, status: LibraryStatus) -> UserLibraryRequest {
		UserLibraryRequest(context: RequestContext(from: self), userIdentity: userIdentity, kind: kind, status: status)
	}

	/// Returns a request that fetches the complete index of a user's library for one kind.
	///
	/// - Parameters:
	///    - userIdentity: The identity of the user.
	///    - kind: The kind of library to index.
	///
	/// - Returns: A configured ``LibraryIndexRequest`` ready to be executed.
	public func libraryIndex(forUser userIdentity: UserIdentity, kind: LibraryKind) -> LibraryIndexRequest {
		LibraryIndexRequest(context: RequestContext(from: self), userIdentity: userIdentity, kind: kind)
	}

	/// Returns a request that fetches the reviews written by the specified user.
	///
	/// - Parameter userIdentity: The identity of the user.
	///
	/// - Returns: A configured ``UserReviewsRequest`` ready to be executed.
	public func reviews(forUser userIdentity: UserIdentity) -> UserReviewsRequest {
		UserReviewsRequest(context: RequestContext(from: self), userIdentity: userIdentity)
	}

	/// Returns a request that fetches the achievements available to the specified user, including each achievement's locked or unlocked state.
	///
	/// - Parameter userIdentity: The identity of the user.
	///
	/// - Returns: A configured ``UserAchievementsRequest`` ready to be executed.
	public func achievements(forUser userIdentity: UserIdentity) -> UserAchievementsRequest {
		UserAchievementsRequest(context: RequestContext(from: self), userIdentity: userIdentity)
	}

	/// Returns a request that searches for users matching the specified username.
	///
	/// - Parameter username: The username to search for.
	///
	/// - Returns: A configured ``SearchUsersRequest`` ready to be executed.
	public func searchUsers(_ username: String) -> SearchUsersRequest {
		SearchUsersRequest(context: RequestContext(from: self), username: username)
	}
}

// MARK: - Feed Messages
extension KurozoraKit {
	/// Returns a request that fetches feed messages for the specified user.
	///
	/// - Parameter userIdentity: The identity of the user.
	///
	/// - Returns: A configured ``UserFeedMessagesRequest`` ready to be executed.
	public func feedMessages(forUser userIdentity: UserIdentity) -> UserFeedMessagesRequest {
		UserFeedMessagesRequest(context: RequestContext(from: self), userIdentity: userIdentity)
	}

	/// Returns a request that fetches the authenticated user's feed messages.
	public func myFeedMessages() -> MyFeedMessagesRequest {
		MyFeedMessagesRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the home feed messages.
	public func feedHome() -> FeedHomeRequest {
		FeedHomeRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the explore feed messages.
	public func feedExplore() -> FeedExploreRequest {
		FeedExploreRequest(context: RequestContext(from: self))
	}

	/// Returns a request that posts a new feed message.
	///
	/// - Parameter message: The message to post.
	///
	/// - Returns: A configured ``PostFeedMessageRequest`` ready to be executed.
	public func postFeedMessage(_ message: FeedMessageRequest) -> PostFeedMessageRequest {
		PostFeedMessageRequest(context: RequestContext(from: self), message: message)
	}

	/// Returns a request that fetches the details of a feed message.
	///
	/// - Parameter messageIdentity: The identity of the feed message.
	///
	/// - Returns: A configured ``FeedMessageDetailRequest`` ready to be executed.
	public func feedMessageDetail(_ messageIdentity: FeedMessageIdentity) -> FeedMessageDetailRequest {
		FeedMessageDetailRequest(context: RequestContext(from: self), messageIdentity: messageIdentity)
	}

	/// Returns a request that fetches the replies of a feed message.
	///
	/// - Parameter messageIdentity: The identity of the feed message.
	///
	/// - Returns: A configured ``FeedMessageRepliesRequest`` ready to be executed.
	public func replies(forFeedMessage messageIdentity: FeedMessageIdentity) -> FeedMessageRepliesRequest {
		FeedMessageRepliesRequest(context: RequestContext(from: self), messageIdentity: messageIdentity)
	}

	/// Returns a request that fetches the quote re-shares of a feed message.
	///
	/// - Parameter messageIdentity: The identity of the feed message.
	///
	/// - Returns: A configured ``FeedMessageQuotesRequest`` ready to be executed.
	public func quotes(forFeedMessage messageIdentity: FeedMessageIdentity) -> FeedMessageQuotesRequest {
		FeedMessageQuotesRequest(context: RequestContext(from: self), messageIdentity: messageIdentity)
	}

	/// Returns a request that fetches the simple re-shares of a feed message.
	///
	/// - Parameter messageIdentity: The identity of the feed message.
	///
	/// - Returns: A configured ``FeedMessageReSharesRequest`` ready to be executed.
	public func reShares(forFeedMessage messageIdentity: FeedMessageIdentity) -> FeedMessageReSharesRequest {
		FeedMessageReSharesRequest(context: RequestContext(from: self), messageIdentity: messageIdentity)
	}

	/// Returns a request that updates a feed message.
	///
	/// - Parameter update: The update to apply to the feed message.
	///
	/// - Returns: A configured ``UpdateFeedMessageRequest`` ready to be executed.
	public func updateFeedMessage(_ update: FeedMessageUpdateRequest) -> UpdateFeedMessageRequest {
		UpdateFeedMessageRequest(context: RequestContext(from: self), update: update)
	}

	/// Returns a request that hearts or un-hearts a feed message.
	///
	/// - Parameter messageIdentity: The identity of the feed message.
	///
	/// - Returns: A configured ``HeartFeedMessageRequest`` ready to be executed.
	public func heartFeedMessage(_ messageIdentity: FeedMessageIdentity) -> HeartFeedMessageRequest {
		HeartFeedMessageRequest(context: RequestContext(from: self), messageIdentity: messageIdentity)
	}

	/// Returns a request that pins or unpins a feed message.
	///
	/// - Parameter messageIdentity: The identity of the feed message.
	///
	/// - Returns: A configured ``PinFeedMessageRequest`` ready to be executed.
	public func pinFeedMessage(_ messageIdentity: FeedMessageIdentity) -> PinFeedMessageRequest {
		PinFeedMessageRequest(context: RequestContext(from: self), messageIdentity: messageIdentity)
	}

	/// Returns a request that deletes a feed message.
	///
	/// - Parameter messageIdentity: The identity of the feed message to delete.
	///
	/// - Returns: A configured ``DeleteFeedMessageRequest`` ready to be executed.
	public func deleteFeedMessage(_ messageIdentity: FeedMessageIdentity) -> DeleteFeedMessageRequest {
		DeleteFeedMessageRequest(context: RequestContext(from: self), messageIdentity: messageIdentity)
	}

	/// Returns a request that files a report against a feed message.
	///
	/// - Parameters:
	///    - messageIdentity: The identity of the feed message to report.
	///    - reason: The reason for the report.
	///    - details: The free-text details. Required when `reason` is ``ReportReason/other``.
	///
	/// - Returns: A configured ``ReportFeedMessageRequest`` ready to be executed.
	public func reportFeedMessage(_ messageIdentity: FeedMessageIdentity, reason: ReportReason, details: String?) -> ReportFeedMessageRequest {
		ReportFeedMessageRequest(context: RequestContext(from: self), messageIdentity: messageIdentity, reason: reason, details: details)
	}
}

// MARK: - Watch Status & Season Episodes
extension KurozoraKit {
	/// Returns a request that toggles the watch status of an episode.
	///
	/// - Parameter episodeIdentity: The identity of the episode.
	///
	/// - Returns: A configured ``UpdateEpisodeWatchStatusRequest`` ready to be executed.
	public func updateWatchStatus(forEpisode episodeIdentity: EpisodeIdentity) -> UpdateEpisodeWatchStatusRequest {
		UpdateEpisodeWatchStatusRequest(context: RequestContext(from: self), episodeIdentity: episodeIdentity)
	}

	/// Returns a request that updates the watch status of one or more episodes.
	///
	/// - Parameters:
	///    - episodeIDs: The identifiers of the episodes to update.
	///    - isWatched: Whether the episodes are watched.
	///
	/// - Returns: A configured ``UpdateEpisodesWatchStatusRequest`` ready to be executed.
	public func updateWatchStatus(forEpisodes episodeIDs: [KurozoraItemID], isWatched: Bool) -> UpdateEpisodesWatchStatusRequest {
		UpdateEpisodesWatchStatusRequest(context: RequestContext(from: self), episodeIDs: episodeIDs, isWatched: isWatched)
	}

	/// Returns a request that toggles the watch status of a season.
	///
	/// - Parameter seasonIdentity: The identity of the season.
	///
	/// - Returns: A configured ``UpdateSeasonWatchStatusRequest`` ready to be executed.
	public func updateWatchStatus(forSeason seasonIdentity: SeasonIdentity) -> UpdateSeasonWatchStatusRequest {
		UpdateSeasonWatchStatusRequest(context: RequestContext(from: self), seasonIdentity: seasonIdentity)
	}

	/// Returns a request that fetches the episodes for a season.
	///
	/// - Parameter seasonIdentity: The identity of the season.
	///
	/// - Returns: A configured ``SeasonEpisodesRequest`` ready to be executed.
	public func episodes(for seasonIdentity: SeasonIdentity) -> SeasonEpisodesRequest {
		SeasonEpisodesRequest(context: RequestContext(from: self), seasonIdentity: seasonIdentity)
	}

	/// Returns a request that fetches the characters cast in a season's episodes.
	///
	/// - Parameter seasonIdentity: The identity of the season.
	///
	/// - Returns: A configured relationship request.
	public func characters(for seasonIdentity: SeasonIdentity) -> RelationshipRequest<ResourceCollection<CharacterIdentity>> {
		RelationshipRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.Seasons.characters(seasonIdentity).endpointValue)
	}
}

// MARK: - Episode Viewings
extension KurozoraKit {
	/// Returns a request that fetches the authenticated user's episode viewings.
	///
	/// - Parameter episodeIDs: The identifiers of the episodes whose viewings to fetch.
	///
	/// - Returns: A configured ``EpisodeViewingsRequest`` ready to be executed.
	public func episodeViewings(for episodeIDs: [KurozoraItemID] = []) -> EpisodeViewingsRequest {
		EpisodeViewingsRequest(context: RequestContext(from: self), episodeIDs: episodeIDs)
	}

	/// Returns a request that adds viewings to one or more episodes.
	///
	/// - Parameters:
	///    - episodeIDs: The identifiers of the episodes to add viewings to.
	///    - datePrecision: The precision of the viewings' date.
	///
	/// - Returns: A configured ``AddEpisodeViewingsRequest`` ready to be executed.
	public func addEpisodeViewings(to episodeIDs: [KurozoraItemID], datePrecision: ViewingDatePrecision) -> AddEpisodeViewingsRequest {
		AddEpisodeViewingsRequest(context: RequestContext(from: self), episodeIDs: episodeIDs, datePrecision: datePrecision)
	}

	/// Returns a request that changes the date of one or more episode viewings.
	///
	/// - Parameters:
	///    - viewingIDs: The identifiers of the viewings to update.
	///    - datePrecision: The precision of the viewings' date.
	///
	/// - Returns: A configured ``UpdateEpisodeViewingsRequest`` ready to be executed.
	public func updateEpisodeViewings(_ viewingIDs: [KurozoraItemID], datePrecision: ViewingDatePrecision) -> UpdateEpisodeViewingsRequest {
		UpdateEpisodeViewingsRequest(context: RequestContext(from: self), viewingIDs: viewingIDs, datePrecision: datePrecision)
	}

	/// Returns a request that removes one or more episode viewings.
	///
	/// - Parameter viewingIDs: The identifiers of the viewings to remove.
	///
	/// - Returns: A configured ``DeleteEpisodeViewingsRequest`` ready to be executed.
	public func deleteEpisodeViewings(_ viewingIDs: [KurozoraItemID]) -> DeleteEpisodeViewingsRequest {
		DeleteEpisodeViewingsRequest(context: RequestContext(from: self), viewingIDs: viewingIDs)
	}
}

// MARK: - Browse
extension KurozoraKit {
	/// Returns a request that fetches the explore page content.
	public func explore() -> ExploreRequest {
		ExploreRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the contents of an explore category.
	///
	/// - Parameter categoryIdentity: The identity of the explore category to fetch.
	///
	/// - Returns: A configured ``ExploreCategoryRequest`` ready to be executed.
	public func exploreCategory(_ categoryIdentity: ExploreCategoryIdentity) -> ExploreCategoryRequest {
		ExploreCategoryRequest(context: RequestContext(from: self), categoryIdentity: categoryIdentity)
	}

	/// Returns a request that fetches the schedule for the specified type and date.
	///
	/// - Parameters:
	///    - type: The kind of schedule to fetch.
	///    - date: The date to fetch the schedule for.
	///
	/// - Returns: A configured ``ScheduleRequest`` ready to be executed.
	public func schedule(for type: KKScheduleType, in date: Date) -> ScheduleRequest {
		ScheduleRequest(context: RequestContext(from: self), type: type, date: date)
	}

	/// Returns a request that fetches the seasonal browse listing for the specified kind, year and season.
	///
	/// - Parameters:
	///    - kind: The kind of items to browse (shows, literatures or games).
	///    - year: The year of the season.
	///    - season: The season of the year.
	///    - mediaTypeIDs: An optional list of media type identifiers to filter by.
	///
	/// - Returns: A configured ``BrowseSeasonRequest`` ready to be executed.
	public func browseSeason(_ kind: BrowseSeasonType, year: Int, season: SeasonOfYear, mediaTypeIDs: [Int] = []) -> BrowseSeasonRequest {
		BrowseSeasonRequest(context: RequestContext(from: self), kind: kind, year: year, season: season, mediaTypeIDs: mediaTypeIDs)
	}

	/// Returns a request that fetches the list of available recaps.
	public func recaps() -> RecapsRequest {
		RecapsRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the recap for the specified year and month.
	///
	/// - Parameters:
	///    - year: The year of the recap.
	///    - month: The month of the recap.
	///
	/// - Returns: A configured ``RecapDetailRequest`` ready to be executed.
	public func recap(year: String, month: String) -> RecapDetailRequest {
		RecapDetailRequest(context: RequestContext(from: self), year: year, month: month)
	}

	/// Returns a request that fetches the recap stats for the specified year and month.
	///
	/// - Parameters:
	///    - year: The year of the recap.
	///    - month: The month of the recap.
	///
	/// - Returns: A configured ``RecapStatsRequest`` ready to be executed.
	public func recapStats(year: String, month: String) -> RecapStatsRequest {
		RecapStatsRequest(context: RequestContext(from: self), year: year, month: month)
	}

	/// Returns a request that fetches the authenticated user's weekly digest.
	public func weeklyDigest() -> WeeklyDigestRequest {
		WeeklyDigestRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches search suggestions for the specified query.
	///
	/// - Parameters:
	///    - scope: The scope to search within.
	///    - types: The resource types to include in the suggestions.
	///    - query: The text to suggest results for.
	///
	/// - Returns: A configured ``SearchSuggestionsRequest`` ready to be executed.
	public func searchSuggestions(_ scope: SearchScope, types: [SearchType], query: String) -> SearchSuggestionsRequest {
		SearchSuggestionsRequest(context: RequestContext(from: self), scope: scope, types: types, query: query)
	}
}

// MARK: - Misc
extension KurozoraKit {
	/// Returns a request that fetches service meta information.
	public func info() -> InfoRequest {
		InfoRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the application settings.
	public func settings() -> SettingsRequest {
		SettingsRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches a collection of random images for the
	/// specified kind and collection.
	///
	/// - Parameters:
	///    - kind: The kind of media.
	///    - collection: The collection to draw images from.
	///
	/// - Returns: A configured ``RandomImagesRequest`` ready to be executed.
	public func randomImages(of kind: MediaKind, from collection: MediaCollection) -> RandomImagesRequest {
		RandomImagesRequest(context: RequestContext(from: self), kind: kind, collection: collection)
	}

	/// Returns a request that fetches the latest privacy policy.
	public func privacyPolicy() -> PrivacyPolicyRequest {
		PrivacyPolicyRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the latest terms of use.
	public func termsOfUse() -> TermsOfUseRequest {
		TermsOfUseRequest(context: RequestContext(from: self))
	}

	/// Returns a request that verifies a transaction receipt.
	///
	/// - Parameter receipt: The transaction receipt to verify.
	///
	/// - Returns: A configured ``VerifyReceiptRequest`` ready to be executed.
	public func verifyReceipt(_ receipt: String) -> VerifyReceiptRequest {
		VerifyReceiptRequest(context: RequestContext(from: self), receipt: receipt)
	}

	/// Returns a request that verifies StoreKit 2 signed JWS transactions and syncs the user's entitlements.
	///
	/// - Parameter transactions: The signed JWS strings produced by StoreKit 2 to submit for verification.
	///
	/// - Returns: A configured ``VerifyTransactionsRequest`` ready to be executed.
	public func verifyTransactions(_ transactions: [String]) -> VerifyTransactionsRequest {
		VerifyTransactionsRequest(context: RequestContext(from: self), transactions: transactions)
	}

	/// Returns a request for the user's StoreKit transactions.
	public func storeTransactions() -> StoreTransactionsRequest {
		StoreTransactionsRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the list of application themes from the theme store.
	public func themeStore() -> ThemeStoreRequest {
		ThemeStoreRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the details for the specified application theme.
	///
	/// - Parameter appThemeID: The identifier of the application theme.
	///
	/// - Returns: A configured ``ThemeStoreDetailRequest`` ready to be executed.
	public func themeStoreDetail(_ appThemeID: KurozoraItemID) -> ThemeStoreDetailRequest {
		ThemeStoreDetailRequest(context: RequestContext(from: self), appThemeID: appThemeID)
	}

	/// Returns a request that downloads the binary file for the specified application theme.
	///
	/// - Parameter appThemeID: The identifier of the application theme.
	///
	/// - Returns: A configured ``ThemeDownloadRequest`` ready to be executed.
	public func themeDownload(_ appThemeID: KurozoraItemID) -> ThemeDownloadRequest {
		ThemeDownloadRequest(context: RequestContext(from: self), appThemeID: appThemeID)
	}

	/// Returns a request that deletes a review.
	///
	/// - Parameter reviewIdentity: The identity of the review to delete.
	///
	/// - Returns: A configured ``DeleteReviewRequest`` ready to be executed.
	public func deleteReview(_ reviewIdentity: ReviewIdentity) -> DeleteReviewRequest {
		DeleteReviewRequest(context: RequestContext(from: self), reviewIdentity: reviewIdentity)
	}

	/// Returns a request that fetches a single review.
	///
	/// - Parameter reviewIdentity: The identity of the review to fetch.
	///
	/// - Returns: A configured ``ReviewDetailsRequest`` ready to be executed.
	public func review(_ reviewIdentity: ReviewIdentity) -> ReviewDetailsRequest {
		ReviewDetailsRequest(context: RequestContext(from: self), reviewIdentity: reviewIdentity)
	}

	/// Returns a request that fetches the superseded versions of a review.
	///
	/// - Parameter reviewIdentity: The identity of the review whose revisions to fetch.
	///
	/// - Returns: A configured ``ReviewRevisionsRequest`` ready to be executed.
	public func revisions(for reviewIdentity: ReviewIdentity) -> ReviewRevisionsRequest {
		ReviewRevisionsRequest(context: RequestContext(from: self), reviewIdentity: reviewIdentity)
	}

	/// Returns a request that toggles a review's Editor's Choice slot.
	///
	/// - Parameter reviewIdentity: The identity of the review to elevate.
	///
	/// - Returns: A configured ``ElevateReviewRequest`` ready to be executed.
	public func elevateReview(_ reviewIdentity: ReviewIdentity) -> ElevateReviewRequest {
		ElevateReviewRequest(context: RequestContext(from: self), reviewIdentity: reviewIdentity)
	}

	/// Returns a request that casts (or clears) a helpful / unhelpful vote on a review.
	///
	/// - Parameters:
	///    - reviewIdentity: The identity of the review to vote on.
	///    - request: The vote payload. Pass `nil` to clear the existing vote.
	///
	/// - Returns: A configured ``VoteOnReviewRequest`` ready to be executed.
	public func voteReview(_ reviewIdentity: ReviewIdentity, request: ReviewVoteRequest) -> VoteOnReviewRequest {
		VoteOnReviewRequest(context: RequestContext(from: self), reviewIdentity: reviewIdentity, vote: request.vote)
	}

	/// Returns a request that files a report against a review.
	///
	/// - Parameters:
	///    - reviewIdentity: The identity of the review to report.
	///    - reason: The reason for the report.
	///    - details: The free-text details. Required when `reason` is ``ReportReason/other``.
	///
	/// - Returns: A configured ``ReportReviewRequest`` ready to be executed.
	public func reportReview(_ reviewIdentity: ReviewIdentity, reason: ReportReason, details: String?) -> ReportReviewRequest {
		ReportReviewRequest(context: RequestContext(from: self), reviewIdentity: reviewIdentity, reason: reason, details: details)
	}
}

// MARK: - Parental Guide
extension KurozoraKit {
	/// Returns a request that fetches the parental guide stats and entries for the specified show.
	///
	/// - Parameter show: The identity of the show whose parental guide to fetch.
	///
	/// - Returns: A configured ``FetchParentalGuideRequest`` ready to be executed.
	public func parentalGuide(for show: ShowIdentity) -> FetchParentalGuideRequest {
		FetchParentalGuideRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.parentalGuide(show).endpointValue)
	}

	/// Returns a request that fetches the parental guide stats and entries for the specified literature.
	///
	/// - Parameter literature: The identity of the literature whose parental guide to fetch.
	///
	/// - Returns: A configured ``FetchParentalGuideRequest`` ready to be executed.
	public func parentalGuide(for literature: LiteratureIdentity) -> FetchParentalGuideRequest {
		FetchParentalGuideRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.parentalGuide(literature).endpointValue)
	}

	/// Returns a request that fetches the parental guide stats and entries for the specified game.
	///
	/// - Parameter game: The identity of the game whose parental guide to fetch.
	///
	/// - Returns: A configured ``FetchParentalGuideRequest`` ready to be executed.
	public func parentalGuide(for game: GameIdentity) -> FetchParentalGuideRequest {
		FetchParentalGuideRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.parentalGuide(game).endpointValue)
	}

	/// Returns a request that submits (or upserts) the authenticated user's parental guide entry on a show.
	///
	/// - Parameters:
	///    - show: The identity of the show to submit the entry for.
	///    - request: The parental guide entry payload.
	///
	/// - Returns: A configured ``SubmitParentalGuideEntryRequest`` ready to be executed.
	public func submitParentalGuideEntry(for show: ShowIdentity, request: ParentalGuideEntryRequest) -> SubmitParentalGuideEntryRequest {
		SubmitParentalGuideEntryRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.parentalGuide(show).endpointValue, payload: request)
	}

	/// Returns a request that submits (or upserts) the authenticated user's parental guide entry on a literature.
	///
	/// - Parameters:
	///    - literature: The identity of the literature to submit the entry for.
	///    - request: The parental guide entry payload.
	///
	/// - Returns: A configured ``SubmitParentalGuideEntryRequest`` ready to be executed.
	public func submitParentalGuideEntry(for literature: LiteratureIdentity, request: ParentalGuideEntryRequest) -> SubmitParentalGuideEntryRequest {
		SubmitParentalGuideEntryRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Literatures.parentalGuide(literature).endpointValue, payload: request)
	}

	/// Returns a request that submits (or upserts) the authenticated user's parental guide entry on a game.
	///
	/// - Parameters:
	///    - game: The identity of the game to submit the entry for.
	///    - request: The parental guide entry payload.
	///
	/// - Returns: A configured ``SubmitParentalGuideEntryRequest`` ready to be executed.
	public func submitParentalGuideEntry(for game: GameIdentity, request: ParentalGuideEntryRequest) -> SubmitParentalGuideEntryRequest {
		SubmitParentalGuideEntryRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.parentalGuide(game).endpointValue, payload: request)
	}

	/// Returns a request that deletes the specified parental guide entry.
	///
	/// - Parameter entryIdentity: The identity of the parental guide entry to delete.
	///
	/// - Returns: A configured ``DeleteParentalGuideEntryRequest`` ready to be executed.
	public func deleteParentalGuideEntry(_ entryIdentity: ParentalGuideEntryIdentity) -> DeleteParentalGuideEntryRequest {
		DeleteParentalGuideEntryRequest(context: RequestContext(from: self), entryIdentity: entryIdentity)
	}

	/// Returns a request that casts (or clears) a helpful / unhelpful vote on a parental guide entry.
	///
	/// - Parameters:
	///    - entryIdentity: The identity of the parental guide entry to vote on.
	///    - request: The vote payload. Pass `nil` to clear the existing vote.
	///
	/// - Returns: A configured ``VoteOnParentalGuideEntryRequest`` ready to be executed.
	public func voteParentalGuideEntry(_ entryIdentity: ParentalGuideEntryIdentity, request: ParentalGuideVoteRequest) -> VoteOnParentalGuideEntryRequest {
		VoteOnParentalGuideEntryRequest(context: RequestContext(from: self), entryIdentity: entryIdentity, vote: request.vote)
	}

	/// Returns a request that updates an existing parental guide entry in place.
	///
	/// - Parameters:
	///    - entryIdentity: The identity of the parental guide entry to update.
	///    - request: The submission payload describing the new values.
	///
	/// - Returns: A configured ``UpdateParentalGuideEntryRequest`` ready to be executed.
	public func updateParentalGuideEntry(_ entryIdentity: ParentalGuideEntryIdentity, request: ParentalGuideEntryRequest) -> UpdateParentalGuideEntryRequest {
		UpdateParentalGuideEntryRequest(context: RequestContext(from: self), entryIdentity: entryIdentity, payload: request)
	}

	/// Returns a request that files a report against a parental guide entry.
	///
	/// - Parameters:
	///    - entryIdentity: The identity of the parental guide entry to report.
	///    - reason: The reason for the report.
	///    - details: The free-text details. Required when `reason` is ``ParentalGuideReportReason/other``.
	///
	/// - Returns: A configured ``ReportParentalGuideEntryRequest`` ready to be executed.
	public func reportParentalGuideEntry(_ entryIdentity: ParentalGuideEntryIdentity, reason: ParentalGuideReportReason, details: String?) -> ReportParentalGuideEntryRequest {
		ReportParentalGuideEntryRequest(context: RequestContext(from: self), entryIdentity: entryIdentity, reason: reason, details: details)
	}

	// MARK: - Realtime
	/// A stream of typed activity-status events for the given user received via the realtime channel.
	///
	/// - Parameter userID: The identifier of the user to observe.
	///
	/// - Returns: An asynchronous sequence of ``UserStatus/Event`` values.
	public func userStatusEvents(for userID: Int) -> AsyncStream<UserStatus.Event> {
		guard let webSocket = self.services._webSocket else {
			return AsyncStream { $0.finish() }
		}

		return AsyncStream { continuation in
			let task = Task {
				for await event in await webSocket.userStatusEvents(for: userID) {
					continuation.yield(event)
				}

				continuation.finish()
			}

			continuation.onTermination = { _ in task.cancel() }
		}
	}
}

// MARK: - Kotodama
extension KurozoraKit {
	/// Returns a request that fetches today's Kotodama puzzle and the authenticated user's game for it.
	public func kotodamaDaily() -> KotodamaDailyRequest {
		KotodamaDailyRequest(context: RequestContext(from: self))
	}

	/// Returns a request that starts a new Kotodama practice game.
	public func kotodamaUnlimited() -> KotodamaUnlimitedRequest {
		KotodamaUnlimitedRequest(context: RequestContext(from: self))
	}

	/// Returns a request that fetches the Kotodama puzzles available to replay.
	///
	/// - Parameter limit: The number of entries to fetch per page.
	///
	/// - Returns: A configured ``KotodamaArchiveIndexRequest`` ready to be executed.
	public func kotodamaArchive(limit: Int = 25) -> KotodamaArchiveIndexRequest {
		KotodamaArchiveIndexRequest(context: RequestContext(from: self), limit: limit)
	}

	/// Returns a request that fetches a past Kotodama puzzle and the authenticated user's game for it.
	///
	/// - Parameter date: The date of the puzzle to replay.
	///
	/// - Returns: A configured ``KotodamaArchiveRequest`` ready to be executed.
	public func kotodamaArchive(on date: Date) -> KotodamaArchiveRequest {
		KotodamaArchiveRequest(context: RequestContext(from: self), date: date)
	}

	/// Returns a request that creates a Kotodama versus game with a shareable seed.
	public func createKotodamaVersus() -> CreateKotodamaVersusRequest {
		CreateKotodamaVersusRequest(context: RequestContext(from: self))
	}

	/// Returns a request that joins a Kotodama versus game.
	///
	/// - Parameter seed: The seed shared by the challenger.
	///
	/// - Returns: A configured ``JoinKotodamaVersusRequest`` ready to be executed.
	public func joinKotodamaVersus(seed: String) -> JoinKotodamaVersusRequest {
		JoinKotodamaVersusRequest(context: RequestContext(from: self), seed: seed)
	}

	/// Returns a request that submits a guess against a Kotodama game.
	///
	/// - Parameters:
	///    - gameID: The id of the game to guess against.
	///    - guess: The guessed word.
	///
	/// - Returns: A configured ``SubmitKotodamaGuessRequest`` ready to be executed.
	public func submitKotodamaGuess(gameID: KurozoraItemID, guess: String) -> SubmitKotodamaGuessRequest {
		SubmitKotodamaGuessRequest(context: RequestContext(from: self), gameID: gameID, guess: guess)
	}

	/// Returns a request that abandons an in-progress Kotodama game.
	///
	/// - Parameter gameID: The id of the game to abandon.
	///
	/// - Returns: A configured ``AbandonKotodamaGameRequest`` ready to be executed.
	public func abandonKotodamaGame(gameID: KurozoraItemID) -> AbandonKotodamaGameRequest {
		AbandonKotodamaGameRequest(context: RequestContext(from: self), gameID: gameID)
	}

	/// Returns a request that fetches the leaderboard of a Kotodama daily puzzle.
	///
	/// - Parameters:
	///    - date: The date of the puzzle, or `nil` for today.
	///    - limit: The number of entries to fetch.
	///
	/// - Returns: A configured ``KotodamaDailyLeaderboardRequest`` ready to be executed.
	public func kotodamaDailyLeaderboard(on date: Date? = nil, limit: Int = 25) -> KotodamaDailyLeaderboardRequest {
		KotodamaDailyLeaderboardRequest(context: RequestContext(from: self), date: date, limit: limit)
	}

	/// Returns a request that fetches the all-time Kotodama streak leaderboard.
	///
	/// - Parameter limit: The number of entries to fetch.
	///
	/// - Returns: A configured ``KotodamaStreakLeaderboardRequest`` ready to be executed.
	public func kotodamaStreakLeaderboard(limit: Int = 25) -> KotodamaStreakLeaderboardRequest {
		KotodamaStreakLeaderboardRequest(context: RequestContext(from: self), limit: limit)
	}

	/// Returns a request that fetches the authenticated user's Kotodama stats.
	public func myKotodamaStats() -> MyKotodamaStatsRequest {
		MyKotodamaStatsRequest(context: RequestContext(from: self))
	}
}

// MARK: - Museum
extension KurozoraKit {
	/// Returns a request that fetches the museum years for the specified library kind.
	///
	/// - Parameter libraryKind: The kind of library to fetch museum years for.
	///
	/// - Returns: A configured ``MuseumIndexRequest`` ready to be executed.
	public func museum(for libraryKind: LibraryKind) -> MuseumIndexRequest {
		MuseumIndexRequest(context: RequestContext(from: self), libraryKind: libraryKind)
	}

	/// Returns a request that fetches the museum entries for the specified library kind and year.
	///
	/// - Parameters:
	///    - libraryKind: The kind of library to fetch museum entries for.
	///    - year: The release year to fetch entries for.
	///
	/// - Returns: A configured ``MuseumYearRequest`` ready to be executed.
	public func museum(for libraryKind: LibraryKind, in year: Int) -> MuseumYearRequest {
		MuseumYearRequest(context: RequestContext(from: self), libraryKind: libraryKind, year: year)
	}
}

// MARK: - Charts
extension KurozoraKit {
	/// Returns a request that fetches the top ranked shows.
	///
	/// - Returns: A configured ``ListRequest`` ready to be executed.
	public func topShows() -> ListRequest<ShowIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Charts.index(.shows).endpointValue)
	}

	/// Returns a request that fetches the top ranked characters.
	///
	/// - Returns: A configured ``ListRequest`` ready to be executed.
	public func topCharacters() -> ListRequest<CharacterIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Charts.index(.characters).endpointValue)
	}

	/// Returns a request that fetches the top ranked episodes.
	///
	/// - Returns: A configured ``ListRequest`` ready to be executed.
	public func topEpisodes() -> ListRequest<EpisodeIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Charts.index(.episodes).endpointValue)
	}

	/// Returns a request that fetches the top ranked games.
	///
	/// - Returns: A configured ``ListRequest`` ready to be executed.
	public func topGames() -> ListRequest<GameIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Charts.index(.games).endpointValue)
	}

	/// Returns a request that fetches the top ranked literatures.
	///
	/// - Returns: A configured ``ListRequest`` ready to be executed.
	public func topLiteratures() -> ListRequest<LiteratureIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Charts.index(.literatures).endpointValue)
	}

	/// Returns a request that fetches the top ranked people.
	///
	/// - Returns: A configured ``ListRequest`` ready to be executed.
	public func topPeople() -> ListRequest<PersonIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Charts.index(.people).endpointValue)
	}

	/// Returns a request that fetches the top ranked songs.
	///
	/// - Returns: A configured ``ListRequest`` ready to be executed.
	public func topSongs() -> ListRequest<SongIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Charts.index(.songs).endpointValue)
	}

	/// Returns a request that fetches the top ranked studios.
	///
	/// - Returns: A configured ``ListRequest`` ready to be executed.
	public func topStudios() -> ListRequest<StudioIdentity> {
		ListRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Charts.index(.studios).endpointValue)
	}
}

// MARK: - Trailers
extension KurozoraKit {
	/// Returns a request that fetches the shows that have a trailer.
	///
	/// - Parameter sort: The order the trailers are returned in.
	///
	/// - Returns: A configured ``TrailersRequest`` ready to be executed.
	public func showTrailers(sortedBy sort: TrailerSort = .justAdded) -> TrailersRequest<Trailer<ShowIdentity>> {
		TrailersRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Shows.trailers.endpointValue, sort: sort)
	}

	/// Returns a request that fetches the games that have a trailer.
	///
	/// - Parameter sort: The order the trailers are returned in.
	///
	/// - Returns: A configured ``TrailersRequest`` ready to be executed.
	public func gameTrailers(sortedBy sort: TrailerSort = .justAdded) -> TrailersRequest<Trailer<GameIdentity>> {
		TrailersRequest(context: RequestContext(from: self), endpoint: KKEndpoint.Games.trailers.endpointValue, sort: sort)
	}
}

// MARK: - Contributions
extension KurozoraKit {
	/// Returns a request that fetches the fields people can edit on an entry.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///
	/// - Returns: A configured ``EditableFieldsRequest`` ready to be executed.
	public func editableFields(of kind: ContributionEntryKind, entryID: String) -> EditableFieldsRequest {
		EditableFieldsRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.edit(kind, entryID).endpointValue)
	}

	/// Returns a request that fetches the fields of a new entry.
	///
	/// - Parameter kind: The kind of the new entry.
	///
	/// - Returns: A configured ``EditableFieldsRequest`` ready to be executed.
	public func newEntryFields(of kind: ContributionEntryKind) -> EditableFieldsRequest {
		EditableFieldsRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.newEntry(kind).endpointValue)
	}

	/// Returns a request that fetches the fields of a new season of a show.
	///
	/// - Parameter showID: The identifier of the show.
	///
	/// - Returns: A configured ``EditableFieldsRequest`` ready to be executed.
	public func newSeasonFields(showID: String) -> EditableFieldsRequest {
		EditableFieldsRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.newSeason(showID).endpointValue)
	}

	/// Returns a request that fetches the fields of a new episode of a season.
	///
	/// - Parameter seasonID: The identifier of the season.
	///
	/// - Returns: A configured ``EditableFieldsRequest`` ready to be executed.
	public func newEpisodeFields(seasonID: String) -> EditableFieldsRequest {
		EditableFieldsRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.newEpisode(seasonID).endpointValue)
	}

	/// Returns a request that submits changes to an entry.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///    - values: The new value of each changed field.
	///    - seenValues: The value of each changed field when the form opened.
	///
	/// - Returns: A configured ``SubmitEditRequest`` ready to be executed.
	public func submitEdit(of kind: ContributionEntryKind, entryID: String, values: [String: ContributionValue], seenValues: [String: ContributionValue]) -> SubmitEditRequest {
		SubmitEditRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.edit(kind, entryID).endpointValue, values: values, seenValues: seenValues)
	}

	/// Returns a request that suggests a new entry.
	///
	/// - Parameters:
	///    - kind: The kind of the new entry.
	///    - values: The value of each filled in field.
	///
	/// - Returns: A configured ``SubmitEditRequest`` ready to be executed.
	public func submitNewEntry(of kind: ContributionEntryKind, values: [String: ContributionValue]) -> SubmitEditRequest {
		SubmitEditRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.newEntry(kind).endpointValue, values: values, seenValues: nil)
	}

	/// Returns a request that suggests a new season of a show.
	///
	/// - Parameters:
	///    - showID: The identifier of the show.
	///    - values: The value of each filled in field.
	///
	/// - Returns: A configured ``SubmitEditRequest`` ready to be executed.
	public func submitNewSeason(showID: String, values: [String: ContributionValue]) -> SubmitEditRequest {
		SubmitEditRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.createSeason(showID).endpointValue, values: values, seenValues: nil)
	}

	/// Returns a request that suggests a new episode of a season.
	///
	/// - Parameters:
	///    - seasonID: The identifier of the season.
	///    - values: The value of each filled in field.
	///
	/// - Returns: A configured ``SubmitEditRequest`` ready to be executed.
	public func submitNewEpisode(seasonID: String, values: [String: ContributionValue]) -> SubmitEditRequest {
		SubmitEditRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.createEpisode(seasonID).endpointValue, values: values, seenValues: nil)
	}

	/// Returns a request that searches the records a field of an entry can pick.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///    - field: The key of the field.
	///    - column: The key of the row list column.
	///    - query: The text to search for.
	///
	/// - Returns: A configured ``EditableMatchesRequest`` ready to be executed.
	public func editableMatches(of kind: ContributionEntryKind, entryID: String, field: String, column: String?, query: String) -> EditableMatchesRequest {
		EditableMatchesRequest(context: RequestContext(from: self), kind: kind, entryID: entryID, field: field, column: column, query: query)
	}

	/// Returns a request that returns the text of a drafted row of an entry's row list.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///    - field: The key of the row list.
	///    - row: The value of each column of the row.
	///
	/// - Returns: A configured ``EditableRowRequest`` ready to be executed.
	public func editableRow(of kind: ContributionEntryKind, entryID: String, field: String, row: [String: ContributionValue]) -> EditableRowRequest {
		EditableRowRequest(context: RequestContext(from: self), kind: kind, entryID: entryID, field: field, row: row)
	}

	/// Returns a request that uploads an image an edit of an entry can add.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///    - collection: The collection the image belongs to.
	///    - imageData: The data of the image.
	///    - mimeType: The type of the image file.
	///
	/// - Returns: A configured ``StageEditImageRequest`` ready to be executed.
	public func stageEditImage(of kind: ContributionEntryKind, entryID: String, collection: MediaCollection, imageData: Data, mimeType: String) -> StageEditImageRequest {
		StageEditImageRequest(context: RequestContext(from: self), kind: kind, entryID: entryID, collection: collection, imageData: imageData, mimeType: mimeType)
	}

	/// Returns a request that deletes an image uploaded for an edit of an entry.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///    - uuid: The identifier of the uploaded image.
	///
	/// - Returns: A configured ``RemoveStagedEditImageRequest`` ready to be executed.
	public func removeStagedEditImage(of kind: ContributionEntryKind, entryID: String, uuid: String) -> RemoveStagedEditImageRequest {
		RemoveStagedEditImageRequest(context: RequestContext(from: self), kind: kind, entryID: entryID, uuid: uuid)
	}

	/// Returns a request that fetches the authenticated user's contributions.
	///
	/// - Returns: A configured ``ContributionListRequest`` ready to be executed.
	public func myContributions() -> ContributionListRequest {
		ContributionListRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.myContributions.endpointValue)
	}

	/// Returns a request that fetches where the authenticated user stands in the contributor tiers.
	///
	/// - Returns: A configured ``ContributorProgressRequest`` ready to be executed.
	public func contributorProgress() -> ContributorProgressRequest {
		ContributorProgressRequest(context: RequestContext(from: self))
	}

	/// Returns a request that withdraws a change of the authenticated user while it waits for review.
	///
	/// - Parameter changeID: The identifier of the change.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func withdrawChange(_ changeID: String) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.withdraw(changeID).endpointValue)
	}

	/// Returns a request that fetches the changes waiting for community review.
	///
	/// - Returns: A configured ``ContributionListRequest`` ready to be executed.
	public func communityReview() -> ContributionListRequest {
		ContributionListRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.communityReview.endpointValue)
	}

	/// Returns a request that votes on a change waiting for community review.
	///
	/// - Parameters:
	///    - changeID: The identifier of the change.
	///    - isApproved: Whether the vote approves the change.
	///    - note: The reviewer's note.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func voteOnChange(_ changeID: String, isApproved: Bool, note: String?) -> ContributionActionRequest {
		var parameters: [String: KKFormValue] = ["vote": .int(isApproved ? 1 : 0)]

		if let note, !note.isEmpty {
			parameters["note"] = .string(note)
		}

		return ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.vote(changeID).endpointValue, parameters: parameters)
	}

	/// Returns a request that fetches the history of an entry.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///
	/// - Returns: A configured ``ContributionListRequest`` ready to be executed.
	public func entryHistory(of kind: ContributionEntryKind, entryID: String) -> ContributionListRequest {
		ContributionListRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.history(kind, entryID).endpointValue)
	}

	/// Returns a request that sets a field of an entry back to the value a change replaced.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///    - changeID: The identifier of the change.
	///    - note: The reason for the revert.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func revertChange(of kind: ContributionEntryKind, entryID: String, changeID: String, note: String) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.revert(kind, entryID, changeID).endpointValue, parameters: ["note": .string(note)])
	}

	/// Returns a request that fetches the locks on an entry.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///
	/// - Returns: A configured ``ResourceListRequest`` ready to be executed.
	public func entryLocks(of kind: ContributionEntryKind, entryID: String) -> ResourceListRequest<FieldLock> {
		ResourceListRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.locks(kind, entryID).endpointValue)
	}

	/// Returns a request that fetches the fields of an entry a lock can cover.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///
	/// - Returns: A configured ``ResourceListRequest`` ready to be executed.
	public func lockableFields(of kind: ContributionEntryKind, entryID: String) -> ResourceListRequest<LockableField> {
		ResourceListRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.lockableFields(kind, entryID).endpointValue)
	}

	/// Returns a request that locks a field of an entry, or the whole entry.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///    - field: The key of the field, empty for the whole entry.
	///    - isBlockingImporters: Whether the lock keeps importers out.
	///    - isBlockingContributors: Whether the lock keeps contributors out.
	///    - reason: The reason for the lock.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func lockField(of kind: ContributionEntryKind, entryID: String, field: String?, isBlockingImporters: Bool, isBlockingContributors: Bool, reason: String) -> ContributionActionRequest {
		var parameters: [String: KKFormValue] = [
			"blocks": .int((isBlockingImporters ? 1 : 0) | (isBlockingContributors ? 2 : 0)),
			"reason": .string(reason)
		]

		if let field {
			parameters["field"] = .string(field)
		}

		return ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.locks(kind, entryID).endpointValue, parameters: parameters)
	}

	/// Returns a request that releases a lock on an entry.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///    - lockID: The identifier of the lock.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func releaseLock(of kind: ContributionEntryKind, entryID: String, lockID: String) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.releaseLock(kind, entryID, lockID).endpointValue)
	}

	/// Returns a request that fetches the sources an entry can be refreshed from.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///
	/// - Returns: A configured ``ResourceListRequest`` ready to be executed.
	public func refreshSources(of kind: ContributionEntryKind, entryID: String) -> ResourceListRequest<RefreshSource> {
		ResourceListRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.refresh(kind, entryID).endpointValue)
	}

	/// Returns a request that refreshes an entry from sources in the background.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///    - sources: The keys of the sources.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func refreshEntry(of kind: ContributionEntryKind, entryID: String, sources: [String]) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.refresh(kind, entryID).endpointValue, parameters: ["sources": .texts(sources)])
	}

	/// Returns a request that fetches the contributions waiting for staff review.
	///
	/// - Returns: A configured ``ContributionListRequest`` ready to be executed.
	public func staffReview() -> ContributionListRequest {
		ContributionListRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.staffReview.endpointValue)
	}

	/// Returns a request that approves changes of a contribution.
	///
	/// - Parameters:
	///    - contributionID: The identifier of the contribution.
	///    - changeIDs: The identifiers of the changes to approve.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func approveContribution(_ contributionID: String, changeIDs: [Int]) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.approve(contributionID).endpointValue, parameters: ["changes": .ints(changeIDs)])
	}

	/// Returns a request that rejects changes of a contribution.
	///
	/// - Parameters:
	///    - contributionID: The identifier of the contribution.
	///    - changeIDs: The identifiers of the changes to reject.
	///    - note: The reason for the rejection.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func rejectContribution(_ contributionID: String, changeIDs: [Int], note: String) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.reject(contributionID).endpointValue, parameters: ["changes": .ints(changeIDs), "note": .string(note)])
	}

	/// Returns a request that fetches the values importers found for locked fields.
	///
	/// - Returns: A configured ``ResourceListRequest`` ready to be executed.
	public func suggestions() -> ResourceListRequest<Suggestion> {
		ResourceListRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.suggestions.endpointValue)
	}

	/// Returns a request that applies an importer's value.
	///
	/// - Parameter suggestionID: The identifier of the suggestion.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func acceptSuggestion(_ suggestionID: String) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.acceptSuggestion(suggestionID).endpointValue)
	}

	/// Returns a request that dismisses an importer's value.
	///
	/// - Parameter suggestionID: The identifier of the suggestion.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func dismissSuggestion(_ suggestionID: String) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.dismissSuggestion(suggestionID).endpointValue)
	}

	/// Returns a request that fetches the deleted entries.
	///
	/// - Returns: A configured ``ContributionListRequest`` ready to be executed.
	public func deletedEntries() -> ContributionListRequest {
		ContributionListRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.deletedEntries.endpointValue)
	}

	/// Returns a request that deletes an entry after the waiting period.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///    - duplicateIDs: The identifiers of the entries the entry duplicates.
	///    - note: The reason for the deletion.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func deleteEntry(of kind: ContributionEntryKind, entryID: String, duplicateIDs: [Int], note: String) -> ContributionActionRequest {
		var parameters: [String: KKFormValue] = ["reason": .int(duplicateIDs.isEmpty ? 2 : 1), "note": .string(note)]

		if !duplicateIDs.isEmpty {
			parameters["duplicate_of"] = .ints(duplicateIDs)
		}

		return ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.delete(kind, entryID).endpointValue, parameters: parameters)
	}

	/// Returns a request that fetches what merging an entry into another would do.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the merged entry.
	///    - keeperID: The identifier of the entry that stays.
	///
	/// - Returns: A configured ``MergePlanRequest`` ready to be executed.
	public func mergePlan(of kind: ContributionEntryKind, entryID: String, keeperID: String) -> MergePlanRequest {
		MergePlanRequest(context: RequestContext(from: self), kind: kind, entryID: entryID, keeperID: keeperID)
	}

	/// Returns a request that merges an entry into another.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the merged entry.
	///    - keeperID: The identifier of the entry that stays.
	///    - note: The reason for the merge.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func mergeEntry(of kind: ContributionEntryKind, entryID: String, keeperID: Int, note: String) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.merge(kind, entryID).endpointValue, parameters: ["keeper_id": .int(keeperID), "note": .string(note)])
	}

	/// Returns a request that fetches the episode tools of a season with a tool's inputs and preview.
	///
	/// - Parameters:
	///    - seasonID: The identifier of the season.
	///    - tool: The key of the chosen tool.
	///    - options: The value of each input of the tool.
	///
	/// - Returns: A configured ``EpisodeToolFormRequest`` ready to be executed.
	public func episodeToolForm(seasonID: String, tool: String, options: [String: String]) -> EpisodeToolFormRequest {
		EpisodeToolFormRequest(context: RequestContext(from: self), seasonID: seasonID, tool: tool, options: options)
	}

	/// Returns a request that runs an episode tool on a season.
	///
	/// - Parameters:
	///    - seasonID: The identifier of the season.
	///    - tool: The key of the tool.
	///    - options: The value of each input of the tool.
	///    - note: The reason for the changes.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func useEpisodeTool(seasonID: String, tool: String, options: [String: String], note: String?) -> ContributionActionRequest {
		var parameters: [String: KKFormValue] = ["options": .strings(options)]

		if let note, !note.isEmpty {
			parameters["note"] = .string(note)
		}

		return ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.episodeTool(seasonID, tool).endpointValue, parameters: parameters)
	}

	/// Returns a request that fetches what renumbering a season's episodes would change.
	///
	/// - Parameters:
	///    - seasonID: The identifier of the season.
	///    - isAiredOrder: Whether the episodes are numbered by air date.
	///    - isNumberingOverall: Whether the overall numbers change too.
	///
	/// - Returns: A configured ``EpisodeRenumberingRequest`` ready to be executed.
	public func episodeRenumbering(seasonID: String, isAiredOrder: Bool, isNumberingOverall: Bool) -> EpisodeRenumberingRequest {
		EpisodeRenumberingRequest(context: RequestContext(from: self), seasonID: seasonID, isAiredOrder: isAiredOrder, isNumberingOverall: isNumberingOverall)
	}

	/// Returns a request that renumbers a season's episodes.
	///
	/// - Parameters:
	///    - seasonID: The identifier of the season.
	///    - isAiredOrder: Whether the episodes are numbered by air date.
	///    - isNumberingOverall: Whether the overall numbers change too.
	///    - note: The reason for the renumbering.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func renumberEpisodes(seasonID: String, isAiredOrder: Bool, isNumberingOverall: Bool, note: String) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.renumberEpisodes(seasonID).endpointValue, parameters: [
			"order": .string(isAiredOrder ? "aired" : "number"),
			"number_overall": .int(isNumberingOverall ? 1 : 0),
			"note": .string(note)
		])
	}

	/// Returns a request that fetches an entry's waiting delete.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///
	/// - Returns: A configured ``ContributionListRequest`` ready to be executed.
	public func pendingDelete(of kind: ContributionEntryKind, entryID: String) -> ContributionListRequest {
		ContributionListRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.delete(kind, entryID).endpointValue)
	}

	/// Returns a request that fetches an entry's waiting merge.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///
	/// - Returns: A configured ``ContributionListRequest`` ready to be executed.
	public func pendingMerge(of kind: ContributionEntryKind, entryID: String) -> ContributionListRequest {
		ContributionListRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.merge(kind, entryID).endpointValue)
	}

	/// Returns a request that withdraws or rejects an entry's waiting delete.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func cancelDelete(of kind: ContributionEntryKind, entryID: String) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.cancelDelete(kind, entryID).endpointValue)
	}

	/// Returns a request that applies an entry's delete that waits for the owner.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func approveDelete(of kind: ContributionEntryKind, entryID: String) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.approveDelete(kind, entryID).endpointValue)
	}

	/// Returns a request that withdraws or rejects an entry's waiting merge.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func cancelMerge(of kind: ContributionEntryKind, entryID: String) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.cancelMerge(kind, entryID).endpointValue)
	}

	/// Returns a request that applies an entry's merge that waits for the owner.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func approveMerge(of kind: ContributionEntryKind, entryID: String) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.approveMerge(kind, entryID).endpointValue)
	}

	/// Returns a request that puts a merged entry back with everything the merge moved.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the merged entry.
	///    - note: The reason for the undo.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func undoMerge(of kind: ContributionEntryKind, entryID: String, note: String) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.undoMerge(kind, entryID).endpointValue, parameters: ["note": .string(note)])
	}

	/// Returns a request that restores a deleted entry.
	///
	/// - Parameters:
	///    - kind: The kind of the entry.
	///    - entryID: The identifier of the entry.
	///    - note: The reason for the restore.
	///
	/// - Returns: A configured ``ContributionActionRequest`` ready to be executed.
	public func restoreEntry(of kind: ContributionEntryKind, entryID: String, note: String) -> ContributionActionRequest {
		ContributionActionRequest(context: RequestContext(from: self), path: KKEndpoint.Contributions.restore(kind, entryID).endpointValue, parameters: ["note": .string(note)])
	}
}
