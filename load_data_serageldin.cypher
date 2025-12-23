// CS315x Graph Task - Load Library Management Dataset from GitHub
// Student: Serageldin Mohamed Aly (serageldin.aly@msa.edu.eg)
// Date: December 20, 2025

// IMPORTANT: Replace YOUR_GITHUB_USERNAME and YOUR_REPO_NAME with your actual values
// Example: https://raw.githubusercontent.com/serageldin/neo4j-library/main/books.csv

// ============================================
// STEP 1: Clear Database (if needed)
// ============================================
MATCH (n) DETACH DELETE n;

// ============================================
// STEP 2: Load Books
// ============================================
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/YOUR_GITHUB_USERNAME/YOUR_REPO_NAME/main/books.csv' AS row
CREATE (b:Book {
  book_id: toInteger(row.book_id),
  title: row.title,
  author: row.author,
  isbn: row.isbn,
  genre: row.genre,
  publication_year: toInteger(row.publication_year),
  pages: toInteger(row.pages)
});

// ============================================
// STEP 3: Load Members
// ============================================
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/YOUR_GITHUB_USERNAME/YOUR_REPO_NAME/main/members.csv' AS row
CREATE (m:Member {
  member_id: toInteger(row.member_id),
  name: row.name,
  username: row.username,
  email: row.email,
  membership_type: row.membership_type,
  join_date: row.join_date
});

// ============================================
// STEP 4: Load Librarians
// ============================================
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/YOUR_GITHUB_USERNAME/YOUR_REPO_NAME/main/librarians.csv' AS row
CREATE (l:Librarian {
  librarian_id: toInteger(row.librarian_id),
  name: row.name,
  email: row.email,
  department: row.department,
  years_experience: toInteger(row.years_experience)
});

// ============================================
// STEP 5: Load Authors
// ============================================
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/YOUR_GITHUB_USERNAME/YOUR_REPO_NAME/main/authors.csv' AS row
CREATE (a:Author {
  author_id: toInteger(row.author_id),
  name: row.name,
  nationality: row.nationality,
  birth_year: toInteger(row.birth_year),
  notable_works: row.notable_works
});

// ============================================
// STEP 6: Create BORROWED Relationships
// ============================================
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/YOUR_GITHUB_USERNAME/YOUR_REPO_NAME/main/borrowed.csv' AS row
MATCH (m:Member {member_id: toInteger(row.member_id)})
MATCH (b:Book {book_id: toInteger(row.book_id)})
CREATE (m)-[:BORROWED {
  borrow_date: row.borrow_date,
  return_date: row.return_date,
  status: row.status
}]->(b);

// ============================================
// STEP 7: Create WRITTEN_BY Relationships
// ============================================
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/YOUR_GITHUB_USERNAME/YOUR_REPO_NAME/main/book_authors.csv' AS row
MATCH (b:Book {book_id: toInteger(row.book_id)})
MATCH (a:Author {author_id: toInteger(row.author_id)})
CREATE (b)-[:WRITTEN_BY]->(a);

// ============================================
// STEP 8: Create ASSISTS Relationships
// ============================================
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/YOUR_GITHUB_USERNAME/YOUR_REPO_NAME/main/assists.csv' AS row
MATCH (l:Librarian {librarian_id: toInteger(row.librarian_id)})
MATCH (m:Member {member_id: toInteger(row.member_id)})
CREATE (l)-[:ASSISTS {
  assistance_type: row.assistance_type,
  date: row.date
}]->(m);

// ============================================
// VERIFICATION QUERIES
// ============================================

// Check total counts
MATCH (n) RETURN labels(n) AS NodeType, count(n) AS Count;

// View all data
MATCH (n) RETURN n LIMIT 50;

// Find Serageldin's information
MATCH (m:Member {username: "serageldin.aly"})
RETURN m.name AS Name, m.username AS Username, m.email AS Email, m.membership_type AS MembershipType;

// Show Serageldin's borrowed books
MATCH (m:Member {username: "serageldin.aly"})-[r:BORROWED]->(b:Book)
RETURN m.name AS Member, m.username AS Username, b.title AS BookTitle, b.author AS Author, r.borrow_date AS BorrowedDate, r.status AS Status;

// Show complete graph for Serageldin
MATCH path = (m:Member {username: "serageldin.aly"})-[*1..2]-(n)
RETURN path;

// Advanced Query: Find all books Serageldin has borrowed
MATCH (s:Member {username: "serageldin.aly"})-[r:BORROWED]->(b:Book)-[:WRITTEN_BY]->(a:Author)
RETURN b.title AS Book, a.name AS Author, b.genre AS Genre, r.status AS Status;

// Find librarians who assisted Serageldin
MATCH (l:Librarian)-[r:ASSISTS]->(m:Member {username: "serageldin.aly"})
RETURN l.name AS Librarian, l.department AS Department, r.assistance_type AS AssistanceType, r.date AS Date;

// Find members with similar reading interests (same genre)
MATCH (s:Member {username: "serageldin.aly"})-[:BORROWED]->(b1:Book)
MATCH (other:Member)-[:BORROWED]->(b2:Book)
WHERE s <> other AND b1.genre = b2.genre
RETURN DISTINCT other.name AS Member, other.email AS Email, b2.genre AS SharedGenre;
