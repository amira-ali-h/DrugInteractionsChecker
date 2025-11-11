import SwiftUI

// --- 1. DATA MODEL FOR THE CONTENT CARDS ---
struct ContentCard: Identifiable {
    let id = UUID()
    let title: String
    let subtitle1: String
    let subtitle2: String
    // Note: For a real app, you'd use Image(imageName) for assets
    let imageName: String
}

let sampleCards = [
    ContentCard(title: "Guitar Camp", subtitle1: "7 Songs", subtitle2: "Instrumental", imageName: "brain_headphones"),
    ContentCard(title: "Chill-hop", subtitle1: "7 Songs", subtitle2: "Instrumental", imageName: "dna_robot"),
    ContentCard(title: "Pack name", subtitle1: "4 Hours", subtitle2: "Category name", imageName: "cauldron_moon"),
    ContentCard(title: "Pack name", subtitle1: "4 Hours", subtitle2: "Category name", imageName: "microbe_pool")
]

// --- 2. SUB-VIEW: SEARCH BAR ---
struct SearchBarView: View {
    @State private var searchText = ""
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            
            // The actual search input field
            TextField("Search", text: $searchText)
                .foregroundColor(.white)
        }
        .padding(10)
        // Background color is slightly lighter than the main screen black
        .background(Color(red: 0.1, green: 0.1, blue: 0.1))
        .cornerRadius(12)
        .padding(.horizontal)
        .padding(.top, 10)
    }
}

// --- 3. SUB-VIEW: CONTENT CARD ---
struct CardView: View {
    let card: ContentCard

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            // Placeholder for the Image (Replicates the square shape from the screenshot)
            ZStack(alignment: .topTrailing) {
                // In a real app, replace this Rectangle with:
                // Image(card.imageName).resizable().scaledToFill()
                Rectangle()
                    // Using a dark color for the placeholder background
                    .fill(Color(red: 0.05, green: 0.05, blue: 0.05))
                    .aspectRatio(1, contentMode: .fit)
                    .overlay(
                        Text("Image Placeholder")
                            .foregroundColor(.gray)
                    )

                // The little play button icon visible on the bottom right card
                if card.title.contains("Pack name") {
                    Image(systemName: "play.circle.fill")
                        .foregroundColor(.white.opacity(0.8))
                        .padding(8)
                        .font(.title2)
                }
            }
            .cornerRadius(10)
            
            // Title
            Text(card.title)
                .font(.headline)
                .fontWeight(.medium)
                .foregroundColor(.white)
                .lineLimit(1)
            
            // Subtitles
            HStack(spacing: 4) {
                Text(card.subtitle1)
                Text("•")
                Text(card.subtitle2)
            }
            .font(.caption)
            .foregroundColor(.gray)
        }
    }
}

// --- 4. SUB-VIEW: TAB BAR ITEM ---
struct TabBarItemView: View {
    let iconName: String
    let title: String
    let isSelected: Bool
    
    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: iconName)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24, height: 24)
            
            Text(title)
                .font(.caption2)
        }
        .foregroundColor(isSelected ? Color(red: 0.2, green: 0.4, blue: 0.9) : .gray) // The deep blue color
        .frame(maxWidth: .infinity)
        .padding(.top, 4)
    }
}

// --- 5. SUB-VIEW: CUSTOM TAB BAR CONTAINER ---
struct CustomTabBar: View {
    var body: some View {
        VStack(spacing: 0) {
            Divider() // Optional subtle divider line
                .background(Color.gray.opacity(0.3))
            
            HStack {
                // The actual icons from the screenshot are custom,
                // using SF Symbols for approximation
                TabBarItemView(iconName: "circle.grid.3x3.fill", title: "Interactions", isSelected: true)
                TabBarItemView(iconName: "pills.fill", title: "Drugs", isSelected: false)
                TabBarItemView(iconName: "newspaper.fill", title: "Articles", isSelected: false)
            }
            .background(Color.black.opacity(0.95))
        }
        // This makes sure the bar extends through the home indicator area
        .edgesIgnoringSafeArea(.bottom)
    }
}

// --- 6. MAIN CONTENT VIEW ---
struct ContentView: View {
    
    // Defines the two-column grid layout
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ZStack(alignment: .bottom) {
            // Dark Background
            Color.black.edgesIgnoringSafeArea(.all)
            
            // Scrollable Content
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // --- NEW TITLE ADDED HERE ---
                    Text("Check Drug Interactions")
                        .font(.largeTitle)
                        .fontWeight(.black ) // Very bold title
                        .foregroundColor(.white)
                        .padding(.top, 10) // Small margin from the top edge/status bar
                        .padding(.horizontal)
                    // -----------------------------
                    
                    SearchBarView() // Placed correctly after the main title
                    
                    Text("What's new?")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.top, 20)
                        .padding(.horizontal)
                    
                    // The Grid Layout (Two rows of two cards)
                    LazyVGrid(columns: columns, spacing: 15) {
                        ForEach(sampleCards) { card in
                            CardView(card: card)
                        }
                    }
                    .padding(.horizontal)
                }
                // Padding ensures the last card is not hidden behind the Tab Bar
                .padding(.bottom, 100)
            }
            .preferredColorScheme(.dark) // Force dark mode for content
            
            // Custom Tab Bar, anchored to the bottom of the ZStack
            CustomTabBar()
        }
    }
}


#Preview {
    ContentView()
}
