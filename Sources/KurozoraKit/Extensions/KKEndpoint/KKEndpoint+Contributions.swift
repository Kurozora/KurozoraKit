//
//  KKEndpoint+Contributions.swift
//  KurozoraKit
//
//  Created by Khoren Katklian on 16/12/2026.
//  MIT License
//

import Foundation

// MARK: - Contributions
extension KKEndpoint {
	/// The set of available Contributions API endpoint types.
	internal enum Contributions {
		// MARK: - Cases
		/// The endpoint to the editable fields of an entry.
		case edit(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to stage an image for an entry's edit.
		case editImages(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to an image staged for an entry's edit.
		case editImage(_ kind: ContributionEntryKind, _ entryID: String, _ uuid: String)

		/// The endpoint to the records a field of an entry can pick.
		case editSearch(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to the text of a drafted row of an entry.
		case editRow(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to the history of an entry.
		case history(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to revert a change of an entry.
		case revert(_ kind: ContributionEntryKind, _ entryID: String, _ changeID: String)

		/// The endpoint to the locks of an entry.
		case locks(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to the fields of an entry a lock can cover.
		case lockableFields(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to release a lock of an entry.
		case releaseLock(_ kind: ContributionEntryKind, _ entryID: String, _ lockID: String)

		/// The endpoint to refresh an entry from its sources.
		case refresh(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to the deletion of an entry.
		case delete(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to approve the deletion of an entry.
		case approveDelete(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to cancel the deletion of an entry.
		case cancelDelete(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to restore a deleted entry.
		case restore(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to the merge of an entry.
		case merge(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to the plan of a merge.
		case mergePlan(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to approve the merge of an entry.
		case approveMerge(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to cancel the merge of an entry.
		case cancelMerge(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to undo the merge of an entry.
		case undoMerge(_ kind: ContributionEntryKind, _ entryID: String)

		/// The endpoint to the fields of a new entry.
		case newEntry(_ kind: ContributionEntryKind)

		/// The endpoint to add a season to a show.
		case createSeason(_ showID: String)

		/// The endpoint to the fields of a new season of a show.
		case newSeason(_ showID: String)

		/// The endpoint to add an episode to a season.
		case createEpisode(_ seasonID: String)

		/// The endpoint to the fields of a new episode of a season.
		case newEpisode(_ seasonID: String)

		/// The endpoint to renumber the episodes of a season.
		case renumberEpisodes(_ seasonID: String)

		/// The endpoint to an episode tool of a season.
		case episodeTool(_ seasonID: String, _ tool: String)

		/// The endpoint to the episode tools of a season.
		case episodeTools(_ seasonID: String)

		/// The endpoint to the authenticated user's contributions.
		case myContributions

		/// The endpoint to where the authenticated user stands in the contributor tiers.
		case contributorProgress

		/// The endpoint to withdraw a change of the authenticated user.
		case withdraw(_ changeID: String)

		/// The endpoint to the changes waiting for community review.
		case communityReview

		/// The endpoint to vote on a change waiting for community review.
		case vote(_ changeID: String)

		/// The endpoint to the changes waiting for staff review.
		case staffReview

		/// The endpoint to approve a contribution waiting for staff review.
		case approve(_ contributionID: String)

		/// The endpoint to reject a contribution waiting for staff review.
		case reject(_ contributionID: String)

		/// The endpoint to the suggestions importers made.
		case suggestions

		/// The endpoint to accept a suggestion.
		case acceptSuggestion(_ suggestionID: String)

		/// The endpoint to dismiss a suggestion.
		case dismissSuggestion(_ suggestionID: String)

		/// The endpoint to the deleted entries.
		case deletedEntries

		// MARK: - Properties
		/// The endpoint value of the Contributions API type.
		var endpointValue: String {
			switch self {
			case .edit(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/edit"
			case .editImages(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/edit/images"
			case .editImage(let kind, let entryID, let uuid):
				return "\(kind.rawValue)/\(entryID)/edit/images/\(uuid.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? uuid)"
			case .editSearch(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/edit/search"
			case .editRow(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/edit/row"
			case .history(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/history"
			case .revert(let kind, let entryID, let changeID):
				return "\(kind.rawValue)/\(entryID)/history/\(changeID)/revert"
			case .locks(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/locks"
			case .lockableFields(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/locks/fields"
			case .releaseLock(let kind, let entryID, let lockID):
				return "\(kind.rawValue)/\(entryID)/locks/\(lockID)/release"
			case .refresh(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/refresh"
			case .delete(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/delete"
			case .approveDelete(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/delete/approve"
			case .cancelDelete(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/delete/cancel"
			case .restore(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/restore"
			case .merge(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/merge"
			case .mergePlan(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/merge/plan"
			case .approveMerge(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/merge/approve"
			case .cancelMerge(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/merge/cancel"
			case .undoMerge(let kind, let entryID):
				return "\(kind.rawValue)/\(entryID)/merge/undo"
			case .newEntry(let kind):
				return "contributions/new/\(kind.rawValue)"
			case .createSeason(let showID):
				return "anime/\(showID)/seasons"
			case .newSeason(let showID):
				return "anime/\(showID)/seasons/new"
			case .createEpisode(let seasonID):
				return "seasons/\(seasonID)/episodes"
			case .newEpisode(let seasonID):
				return "seasons/\(seasonID)/episodes/new"
			case .renumberEpisodes(let seasonID):
				return "seasons/\(seasonID)/episodes/renumber"
			case .episodeTool(let seasonID, let tool):
				return "seasons/\(seasonID)/episodes/tools/\(tool)"
			case .episodeTools(let seasonID):
				return "seasons/\(seasonID)/episodes/tools"
			case .myContributions:
				return "me/contributions"
			case .contributorProgress:
				return "me/contributions/progress"
			case .withdraw(let changeID):
				return "me/contributions/\(changeID)/withdraw"
			case .communityReview:
				return "contributions/review"
			case .vote(let changeID):
				return "contributions/review/\(changeID)/vote"
			case .staffReview:
				return "staff/review"
			case .approve(let contributionID):
				return "staff/review/\(contributionID)/approve"
			case .reject(let contributionID):
				return "staff/review/\(contributionID)/reject"
			case .suggestions:
				return "staff/suggestions"
			case .acceptSuggestion(let suggestionID):
				return "staff/suggestions/\(suggestionID)/accept"
			case .dismissSuggestion(let suggestionID):
				return "staff/suggestions/\(suggestionID)/dismiss"
			case .deletedEntries:
				return "staff/deleted"
			}
		}
	}
}
