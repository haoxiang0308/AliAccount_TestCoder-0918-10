// F# Record Type for Book Information
type Book = {
    Id: int
    Title: string
    Author: string
    ISBN: string
    PublicationYear: int
    Genre: string
    Price: decimal
    IsAvailable: bool
}

// Example of creating a book instance
let sampleBook = {
    Id = 1
    Title = "F# for Beginners"
    Author = "John Doe"
    ISBN = "978-3-16-148410-0"
    PublicationYear = 2023
    Genre = "Programming"
    Price = 29.99m
    IsAvailable = true
}

// Example function to display book information
let displayBook (book: Book) =
    printfn "Book ID: %d" book.Id
    printfn "Title: %s" book.Title
    printfn "Author: %s" book.Author
    printfn "ISBN: %s" book.ISBN
    printfn "Publication Year: %d" book.PublicationYear
    printfn "Genre: %s" book.Genre
    printfn "Price: $%.2f" book.Price
    printfn "Available: %b" book.IsAvailable