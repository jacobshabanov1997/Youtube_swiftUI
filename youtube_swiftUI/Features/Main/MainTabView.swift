import SwiftUI

enum AppTab: Int, CaseIterable {
    case home, shorts, create, subscriptions, library
}

struct MainTabView: View {
    @State private var selectedTab: AppTab = .home
    @State private var showShorts = false
    @State private var shortsStartIndex = 0
    @State private var homeViewModel = HomeViewModel()
    
    var body: some View {
        TabView(selection: $selectedTab) {
            
            HomeView(viewModel: homeViewModel) { short in
                shortsStartIndex = homeViewModel.shorts.firstIndex(of: short) ?? 0
                showShorts = true
            }
            .tabItem { Label("Home", systemImage: "house.fill") }
            .tag(AppTab.home)
            
            Color.clear
                .tabItem { Label("Shorts", systemImage: "play.rectangle.on.rectangle.fill") }
                .tag(AppTab.shorts)
            
            Color.clear
                .tabItem { Label("", systemImage: "plus.circle") }
                .tag(AppTab.create)
            
            Color.clear
                .tabItem { Label("Subscriptions", systemImage: "play.tv") }
                .tag(AppTab.subscriptions)
            
            Color.clear
                .tabItem { Label("Library", systemImage: "folder.fill") }
                .tag(AppTab.library)
        }
        .onChange(of: selectedTab) { _, newTab in
            switch
            newTab {
            case .home:
                break
            case .shorts:
                shortsStartIndex = 0
                showShorts = true
                selectedTab = .home
            case .create:
                print("➕ Create tapped")
                selectedTab = .home
            case .subscriptions:
                print("📺 Subscriptions tapped")
            case .library:
                print("📁 Library tapped")
                selectedTab = .home
            }
        }
        .fullScreenCover(isPresented: $showShorts) {
            ShortsView(
                shorts: homeViewModel.shorts,
                startIndex: shortsStartIndex
            )
        }
    }
}
