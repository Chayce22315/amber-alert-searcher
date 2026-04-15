import SwiftUI

struct FeedDetailView: View {
    let item: FeedItem

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(item.title)
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.primary)

                Label(item.publishedText, systemImage: "clock")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                if let summary = item.summary {
                    Text(summary)
                        .font(.body)
                        .foregroundStyle(.primary)
                }

                Link(destination: item.detailURL) {
                    Label("Open official poster on NCMEC", systemImage: "safari")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(Color(red: 0.95, green: 0.55, blue: 0.12))

                ShareLink(item: item.detailURL) {
                    Label("Share poster link", systemImage: "square.and.arrow.up")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)

                Text(
                    "If you believe you have seen this child, contact local law enforcement or NCMEC (1-800-THE-LOST). In an emergency, call 911."
                )
                .font(.footnote)
                .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .navigationTitle("Case")
        .navigationBarTitleDisplayMode(.inline)
    }
}
