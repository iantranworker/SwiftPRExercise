import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel = CatFactViewModel()

    var body: some View {
        NavigationView {
            VStack {
                if viewModel.isLoading {
                    ProgressView("Loading...")
                        .padding()
                }

                List {
                    ForEach(viewModel.items) { item in
                        CatFactRow(item: item)
                            .swipeActions(edge: .leading) {
                                Button("Refresh") {
                                    viewModel.refreshItem(withId: item.id)
                                }
                                .tint(.blue)
                            }
                    }
                    .onDelete { offsets in
                        viewModel.deleteItem(at: offsets)
                    }
                }

                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.caption)
                        .padding(.horizontal)
                }

                HStack(spacing: 12) {
                    Button(action: {
                        if viewModel.items.count < 50 {
                            viewModel.fetchNewFact()
                        }
                    }) {
                        Label("Add Fact", systemImage: "plus.circle.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(viewModel.isLoading)
                }
                .padding()
            }
            .navigationTitle("Cat Facts")
        }
    }
}

struct CatFactRow: View {
    let item: CatFactItem

    var body: some View {
        HStack(spacing: 12) {
            if let imageData = item.imageData,
               let uiImage = UIImage(data: imageData) {
                Image(uiImage: uiImage)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 60, height: 60)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            } else {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 60, height: 60)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(item.fact)
                    .font(.subheadline)
                Text(item.isLoaded ? "Loaded" : "Loading...")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ContentView()
}
