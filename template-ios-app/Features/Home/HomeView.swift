import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text(viewModel.title)
                    .font(.largeTitle)
                    .bold()

                Text(viewModel.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Button("Get Started") {
                    viewModel.onGetStartedTapped()
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}

#Preview {
    HomeView()
}
