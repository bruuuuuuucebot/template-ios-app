import Foundation
import Combine

@MainActor
final class HomeViewModel: ObservableObject {
    @Published private(set) var title: String = "Welcome"
    @Published private(set) var subtitle: String = "Your production-ready iOS app"

    private var cancellables = Set<AnyCancellable>()

    init() {
        // Set up any subscriptions or initial data loading here
    }

    func onGetStartedTapped() {
        // Handle navigation or state transitions here
    }
}
