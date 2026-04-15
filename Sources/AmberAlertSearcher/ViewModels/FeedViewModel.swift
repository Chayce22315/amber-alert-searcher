import Foundation
import SwiftUI

@MainActor
final class FeedViewModel: ObservableObject {
    @Published private(set) var items: [FeedItem] = []
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?
    @Published var region: Region = .national
    @Published var searchText = ""

    private let service: RSSFeedService

    init(service: RSSFeedService = RSSFeedService()) {
        self.service = service
    }

    var filteredItems: [FeedItem] {
        let q = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !q.isEmpty else { return items }
        return items.filter { item in
            item.title.lowercased().contains(q)
                || (item.summary?.lowercased().contains(q) ?? false)
        }
    }

    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            items = try await service.fetchMissingChildrenAlerts(region: region)
        } catch {
            errorMessage = error.localizedDescription
            items = []
        }
    }
}
