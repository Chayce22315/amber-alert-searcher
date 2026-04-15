import Foundation

enum FeedServiceError: LocalizedError {
    case invalidURL
    case emptyData
    case parseFailed

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Could not build feed URL."
        case .emptyData: return "No data returned from the server."
        case .parseFailed: return "Could not read the RSS feed."
        }
    }
}

struct RSSFeedService {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetchMissingChildrenAlerts(region: Region) async throws -> [FeedItem] {
        guard let url = Self.feedURL(for: region) else {
            throw FeedServiceError.invalidURL
        }
        var request = URLRequest(url: url)
        request.setValue(
            "AmberAlertSearcher/1.0 (public NCMEC RSS; +https://www.missingkids.org/)",
            forHTTPHeaderField: "User-Agent"
        )
        let (data, response) = try await session.data(for: request)
        if let http = response as? HTTPURLResponse, !(200 ... 299).contains(http.statusCode) {
            throw FeedServiceError.emptyData
        }
        guard !data.isEmpty else { throw FeedServiceError.emptyData }
        return try RSSParser().parse(data: data)
    }

    /// Official NCMEC RSS endpoint (national + optional state filter).
    static func feedURL(for region: Region) -> URL? {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "www.missingkids.org"
        components.path = "/missingkids/servlet/XmlServlet"
        var items = [
            URLQueryItem(name: "act", value: "rss"),
            URLQueryItem(name: "LanguageCountry", value: "en_US"),
            URLQueryItem(name: "orgPrefix", value: "NCMC"),
        ]
        if let state = region.rssStateCode {
            items.append(URLQueryItem(name: "state", value: state))
        }
        components.queryItems = items
        return components.url
    }
}
