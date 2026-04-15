import Foundation

/// NCMEC regional RSS: national feed plus optional `state` query parameter.
struct Region: Identifiable, Hashable {
    let id: String
    let name: String
    /// `nil` = national “Missing Children Alert Cases” feed.
    let rssStateCode: String?

    static let national = Region(id: "US", name: "All (U.S.)", rssStateCode: nil)

    static let all: [Region] = [
        .national,
        Region(id: "AL", name: "Alabama", rssStateCode: "AL"),
        Region(id: "AK", name: "Alaska", rssStateCode: "AK"),
        Region(id: "AZ", name: "Arizona", rssStateCode: "AZ"),
        Region(id: "AR", name: "Arkansas", rssStateCode: "AR"),
        Region(id: "CA", name: "California", rssStateCode: "CA"),
        Region(id: "CO", name: "Colorado", rssStateCode: "CO"),
        Region(id: "CT", name: "Connecticut", rssStateCode: "CT"),
        Region(id: "DE", name: "Delaware", rssStateCode: "DE"),
        Region(id: "DC", name: "District of Columbia", rssStateCode: "DC"),
        Region(id: "FL", name: "Florida", rssStateCode: "FL"),
        Region(id: "GA", name: "Georgia", rssStateCode: "GA"),
        Region(id: "HI", name: "Hawaii", rssStateCode: "HI"),
        Region(id: "ID", name: "Idaho", rssStateCode: "ID"),
        Region(id: "IL", name: "Illinois", rssStateCode: "IL"),
        Region(id: "IN", name: "Indiana", rssStateCode: "IN"),
        Region(id: "IA", name: "Iowa", rssStateCode: "IA"),
        Region(id: "KS", name: "Kansas", rssStateCode: "KS"),
        Region(id: "KY", name: "Kentucky", rssStateCode: "KY"),
        Region(id: "LA", name: "Louisiana", rssStateCode: "LA"),
        Region(id: "ME", name: "Maine", rssStateCode: "ME"),
        Region(id: "MD", name: "Maryland", rssStateCode: "MD"),
        Region(id: "MA", name: "Massachusetts", rssStateCode: "MA"),
        Region(id: "MI", name: "Michigan", rssStateCode: "MI"),
        Region(id: "MN", name: "Minnesota", rssStateCode: "MN"),
        Region(id: "MS", name: "Mississippi", rssStateCode: "MS"),
        Region(id: "MO", name: "Missouri", rssStateCode: "MO"),
        Region(id: "MT", name: "Montana", rssStateCode: "MT"),
        Region(id: "NE", name: "Nebraska", rssStateCode: "NE"),
        Region(id: "NV", name: "Nevada", rssStateCode: "NV"),
        Region(id: "NH", name: "New Hampshire", rssStateCode: "NH"),
        Region(id: "NJ", name: "New Jersey", rssStateCode: "NJ"),
        Region(id: "NM", name: "New Mexico", rssStateCode: "NM"),
        Region(id: "NY", name: "New York", rssStateCode: "NY"),
        Region(id: "NC", name: "North Carolina", rssStateCode: "NC"),
        Region(id: "ND", name: "North Dakota", rssStateCode: "ND"),
        Region(id: "OH", name: "Ohio", rssStateCode: "OH"),
        Region(id: "OK", name: "Oklahoma", rssStateCode: "OK"),
        Region(id: "OR", name: "Oregon", rssStateCode: "OR"),
        Region(id: "PA", name: "Pennsylvania", rssStateCode: "PA"),
        Region(id: "RI", name: "Rhode Island", rssStateCode: "RI"),
        Region(id: "SC", name: "South Carolina", rssStateCode: "SC"),
        Region(id: "SD", name: "South Dakota", rssStateCode: "SD"),
        Region(id: "TN", name: "Tennessee", rssStateCode: "TN"),
        Region(id: "TX", name: "Texas", rssStateCode: "TX"),
        Region(id: "UT", name: "Utah", rssStateCode: "UT"),
        Region(id: "VT", name: "Vermont", rssStateCode: "VT"),
        Region(id: "VA", name: "Virginia", rssStateCode: "VA"),
        Region(id: "WA", name: "Washington", rssStateCode: "WA"),
        Region(id: "WV", name: "West Virginia", rssStateCode: "WV"),
        Region(id: "WI", name: "Wisconsin", rssStateCode: "WI"),
        Region(id: "WY", name: "Wyoming", rssStateCode: "WY"),
    ]
}
