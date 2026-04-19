CREATE TABLE Books (
  BookID INT PRIMARY KEY,
  Title VARCHAR(255) NOT NULL,
  Author VARCHAR(255) NOT NULL,
  PublicationYear INT NOT NULL,
  Genre VARCHAR(255) NOT NULL,
  ISBN VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE Users (
  UserID INT PRIMARY KEY,
  Name VARCHAR(255) NOT NULL,
  Email VARCHAR(255) UNIQUE NOT NULL,
  Phone VARCHAR(20) NOT NULL,
  Address VARCHAR(255) NOT NULL
);

CREATE TABLE BorrowHistory (
  BorrowID INT PRIMARY KEY,
  BookID INT NOT NULL,
  UserID INT NOT NULL,
  BorrowDate DATE NOT NULL,
  ReturnDate DATE,
  FOREIGN KEY (BookID) REFERENCES Books(BookID),
  FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

CREATE TABLE Fines (
  FineID INT PRIMARY KEY,
  BorrowID INT NOT NULL,
  FineDate DATE NOT NULL,
  FineAmount DECIMAL(10, 2) NOT NULL,
  FOREIGN KEY (BorrowID) REFERENCES BorrowHistory(BorrowID)
);

INSERT INTO Books (BookID, Title, Author, PublicationYear, Genre, ISBN)
VALUES
  (1, 'Book1', 'Author1', 2020, 'Fiction', '1234567890'),
  (2, 'Book2', 'Author2', 2019, 'NonFiction', '2345678901'),
  (3, 'Book3', 'Author3', 2018, 'Fiction', '3456789012');

INSERT INTO Users (UserID, Name, Email, Phone, Address)
VALUES
  (1, 'User1', 'user1@example.com', '1234567890', 'Address1'),
  (2, 'User2', 'user2@example.com', '2345678901', 'Address2'),
  (3, 'User3', 'user3@example.com', '3456789012', 'Address3');

INSERT INTO BorrowHistory (BorrowID, BookID, UserID, BorrowDate, ReturnDate)
VALUES
  (1, 1, 1, '2022-01-01', '2022-01-15'),
  (2, 2, 2, '2022-02-01', '2022-02-15'),
  (3, 3, 3, '2022-03-01', '2022-03-15');

INSERT INTO Fines (FineID, BorrowID, FineDate, FineAmount)
VALUES
  (1, 1, '2022-01-16', 10.00),
  (2, 2, '2022-02-16', 20.00),
  (3, 3, '2022-03-16', 30.00);

SELECT * FROM Books;
SELECT * FROM Users;
SELECT * FROM BorrowHistory;
SELECT * FROM Fines;

SELECT Users.Name, Books.Title, BorrowHistory.BorrowDate, BorrowHistory.ReturnDate 
FROM Users 
JOIN BorrowHistory ON Users.UserID = BorrowHistory.UserID 
JOIN Books ON BorrowHistory.BookID = Books.BookID;

SELECT Books.Title, COUNT(BorrowHistory.BorrowID) AS BorrowCount 
FROM Books 
JOIN BorrowHistory ON Books.BookID = BorrowHistory.BookID 
GROUP BY Books.Title 
ORDER BY BorrowCount DESC;

SELECT Users.Name, SUM(Fines.FineAmount) AS TotalFines 
FROM Users 
JOIN BorrowHistory ON Users.UserID = BorrowHistory.UserID 
JOIN Fines ON BorrowHistory.BorrowID = Fines.BorrowID 
GROUP BY Users.Name 
ORDER BY TotalFines DESC;