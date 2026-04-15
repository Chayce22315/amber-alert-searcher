import Foundation

struct FeedItem: Identifiable, Hashable {
    let id: String
    let title: String
    let detailURL: URL
    let published: Date?
    let summary: String?

    var publishedText: String {
        guard let published else { return "Date unknown" }
        return FeedItem.displayFormatter.string(from: published)
    }

    private static let displayFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .short
        return f
    }()
}
