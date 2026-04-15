import SwiftUI

struct ContentView: View {
    @StateObject private var model = FeedViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if model.isLoading && model.items.isEmpty {
                    ProgressView("Loading public alerts…")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if let err = model.errorMessage {
                    ContentUnavailableView {
                        Label("Could not load feed", systemImage: "wifi.exclamationmark")
                    } description: {
                        Text(err)
                    } actions: {
                        Button("Try again") {
                            Task { await model.load() }
                        }
                    }
                } else {
                    List {
                        Section {
                            Text(
                                "This app searches NCMEC’s public missing-child RSS feeds (not the same as every Wireless AMBER Alert). Use the links below for the AMBER program and active government notices."
                            )
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.leading)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .fixedSize(horizontal: false, vertical: true)
                            .listRowBackground(Color.clear)

                            VStack(alignment: .leading, spacing: 10) {
                                Link("AMBER program (DOJ)", destination: URL(string: "https://amberalert.ojp.gov/")!)
                                Link("NCMEC AMBER info", destination: URL(string: "https://www.missingkids.org/gethelpnow/amber")!)
                            }
                            .font(.footnote)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .listRowBackground(Color.clear)
                        }

                        Section("Region") {
                            Picker("Feed region", selection: $model.region) {
                                ForEach(Region.all) { r in
                                    Text(r.name).tag(r)
                                }
                            }
                            .pickerStyle(.menu)
                            .onChange(of: model.region) { _, _ in
                                Task { await model.load() }
                            }
                        }

                        if !model.filteredItems.isEmpty {
                            Section("Cases (\(model.filteredItems.count))") {
                                ForEach(model.filteredItems) { item in
                                    NavigationLink(value: item) {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(item.title)
                                                .font(.headline)
                                                .lineLimit(5)
                                                .multilineTextAlignment(.leading)
                                                .fixedSize(horizontal: false, vertical: true)
                                            Text(item.publishedText)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                    }
                                }
                            }
                        } else if !model.items.isEmpty {
                            Section {
                                Text("No cases match your search.")
                                    .foregroundStyle(.secondary)
                            }
                        } else if !model.isLoading {
                            Section {
                                Text("No entries in this feed right now.")
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    .refreshable { await model.load() }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Alert Search")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(for: FeedItem.self) { FeedDetailView(item: $0) }
            .searchable(text: $model.searchText, prompt: "Search titles and details")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Link("911 — emergency", destination: URL(string: "tel:911")!)
                        Link("NCMEC — 1-800-THE-LOST", destination: URL(string: "tel:18008435678")!)
                    } label: {
                        Image(systemName: "phone.circle")
                    }
                }
            }
        }
        .tint(Color(red: 0.95, green: 0.55, blue: 0.12))
        .task {
            await model.load()
        }
    }
}

#Preview {
    ContentView()
}
