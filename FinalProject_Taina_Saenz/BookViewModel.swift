// Final Project
// Taina Saenz
// December 5, 2025

import Foundation
import Combine

class BookViewModel: ObservableObject {
    @Published var books: [Book] = allBooks
    @Published var myList: [Book] = []
    @Published var revealedCovers: Set<Int> = []
    @Published var selectedTab: Int = 0
    @Published var showingBookDetail: Book? = nil
    
    func addToMyList(book: Book) {
        if !myList.contains(where: { $0.id == book.id }) {
            myList.append(book)
        }
    }
    
    func removeFromMyList(book: Book) {
        myList.removeAll(where: { $0.id == book.id })
    }
    
    func isInMyList(book: Book) -> Bool {
        return myList.contains(where: { $0.id == book.id })
    }
    
    func revealCover(bookId: Int) {
        revealedCovers.insert(bookId)
    }
    
    func isCoverRevealed(bookId: Int) -> Bool {
        return revealedCovers.contains(bookId)
    }
    
    func getBook(byId id: Int) -> Book? {
        return books.first(where: { $0.id == id })
    }
    
    func starRating(for rating: Double) -> String {
        let fullStars = Int(rating)
        let hasHalfStar = abs(rating.truncatingRemainder(dividingBy: 1) - 0.5) < 0.01
        var stars = String(repeating: "★", count: fullStars)
        if hasHalfStar {
            stars += "1/2"
        }
        return stars + " (\(String(format: "%.1f", rating)))"
    }
}
