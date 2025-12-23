# Library Management System Graph Database

This dataset represents a library management system for Neo4j graph database.

## Dataset Structure

### Nodes
- **Books**: Contains book information (ID, title, author, ISBN, genre, publication year, pages)
- **Members**: Contains library member information (ID, name, username, email, membership type, join date)
- **Librarians**: Contains librarian information (ID, name, email, department, years of experience)
- **Authors**: Contains author information (ID, name, nationality, birth year, notable works)

### Relationships
- **BORROWED**: Members borrowing books (includes borrow date, return date, status)
- **WRITTEN_BY**: Books written by authors
- **ASSISTS**: Librarians assisting members (includes assistance type and date)

## Files Included
1. `books.csv` - Book nodes data (5 books)
2. `members.csv` - Member nodes data (5 members including Serageldin Mohamed Aly)
3. `librarians.csv` - Librarian nodes data (4 librarians)
4. `authors.csv` - Author nodes data (5 authors)
5. `borrowed.csv` - Member-Book relationships
6. `book_authors.csv` - Book-Author relationships
7. `assists.csv` - Librarian-Member relationships
8. `load_data_serageldin.cypher` - Cypher queries to load all data into Neo4j

## How to Use

### Upload to GitHub
1. Create a new repository on GitHub
2. Upload all CSV files to the repository
3. Make sure the repository is public

### Load into Neo4j
1. Open Neo4j Browser
2. Copy the contents of `load_data_serageldin.cypher`
3. Replace `YOUR_GITHUB_USERNAME/YOUR_REPO_NAME` with your actual GitHub info
4. Run the queries in Neo4j Browser

## Assignment: CS315x - CS471 Advanced Database Systems
Student: Serageldin Mohamed Aly (serageldin.aly@msa.edu.eg)
Due: December 21, 2025
