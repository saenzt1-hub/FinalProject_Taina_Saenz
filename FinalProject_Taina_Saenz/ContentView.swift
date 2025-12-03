// Final Project
// Taina Saenz
// December 5, 2025

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = BookViewModel()
    var body: some View {
        TabView(selection: $viewModel.selectedTab) {
            HomeView(viewModel: viewModel)
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(0)
            
            ForEach(viewModel.books) { book in
                BookDetailView(book: book, viewModel: viewModel)
                    .tabItem {
                        Label(book.title, systemImage: book.iconName)
                    }
                    .tag(book.id)
            }
        }
    }
}

struct HomeView: View {
    @ObservedObject var viewModel: BookViewModel
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Taina's Book Recommendations")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.top)
                    
                    Text("Welcome! This is a collection of some of my favorite classic books. Here, you can explore the tabs below to find each book, eventually adding them to your list if you'd like!")
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    Divider()
                    
                    Text("My List")
                        .font(.title2)
                        .fontWeight(.semibold)
                    
                    if viewModel.myList.isEmpty {
                        Text("You Haven't Added Any Books Yet...")
                            .foregroundColor(.secondary)
                            .italic()
                            .padding()
                    } else {
                        ForEach(viewModel.myList) { book in
                            HStack {
                                Image(systemName: book.iconName)
                                    .foregroundColor(.blue)
                                VStack(alignment: .leading) {
                                    Text(book.title)
                                        .fontWeight(.semibold)
                                    Text(book.author)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                                
                                Button(action: {
                                    viewModel.removeFromMyList(book: book)
                                }) {
                                    Image(systemName: "xmark.circle.fill")
                                        .foregroundColor(.red)
                                }
                            }
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(10)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Home")
        }
    }
}

struct BookDetailView: View {
    let book: Book
    @ObservedObject var viewModel: BookViewModel
    @State private var showingMoreInfo = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    Text(book.title)
                        .font(.title)
                        .fontWeight(.bold)
                    Text("by \(book.author)")
                        .font(.title3)
                        .foregroundColor(.secondary)
                    
                    CoverFlipView(book: book, viewModel: viewModel)
                    
                    Text(viewModel.starRating(for: book.rating))
                        .font(.title2)
                    
                    HStack {
                        ForEach(book.genres, id: \.self) { genre in
                            Text(genre)
                                .font(.caption)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(Color.blue.opacity(0.2))
                                .cornerRadius(15)
                            
                        }
                    }
                    
                    Divider()
                    
                    Button(action: {
                        if viewModel.isInMyList(book: book) {
                            viewModel.removeFromMyList(book: book)
                        } else {
                            viewModel.addToMyList(book: book)
                        }
                    }) {
                        Text(viewModel.isInMyList(book: book) ? "Remove from My List" : "Add to My List")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(viewModel.isInMyList(book: book) ? Color.red : Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    
                    Button(action: {
                        showingMoreInfo = true
                    }) {
                        Text("More About the Book")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    .sheet(isPresented: $showingMoreInfo) {
                        MoreInfoView(book: book)
                    }
                }
                .padding()
            }
            .navigationTitle(book.title)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct CoverFlipView: View {
    let book: Book
    @ObservedObject var viewModel: BookViewModel
    @State private var isFlipped = false
    
    var body: some View {
        ZStack {
            if viewModel.isCoverRevealed(bookId: book.id) || isFlipped {
                Image(book.coverImageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 300)
                    .cornerRadius(15)
                    .shadow(radius: 10)
                    .rotation3DEffect(.degrees(isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))
            } else {
                VStack {
                    Image(systemName: "questionmark.circle.fill")
                        .resizable()
                        .frame(width: 100, height: 100)
                        .foregroundColor(.gray)
                    Text("Click Me!")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .padding(.top)
                }
                
                .frame(width: 200, height: 300)
                .background(Color.gray.opacity(0.3))
                .cornerRadius(15)
                .shadow(radius: 10)
                
            }
        }
        .rotation3DEffect(.degrees(isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))
        .onTapGesture {
            if !viewModel.isCoverRevealed(bookId: book.id) {
                withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                    isFlipped.toggle()
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    viewModel.revealCover(bookId: book.id)
                }
            }
        }
    }
}

struct MoreInfoView: View {
    let book: Book
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Summary")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text(book.summary)
                        .font(.body)
                    
                    Divider()
                    
                    Text("Reviews")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    ForEach(book.reviews, id: \.self) { review in
                        HStack (alignment: .top) {
                            Image(systemName: "quote.bubble.fill")
                                .foregroundColor(.blue)
                            Text(review)
                                .font(.body)
                                .italic()
                        }
                        
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(10)
                    }
                }
                .padding()
            }
            .navigationTitle("About \(book.title)")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
