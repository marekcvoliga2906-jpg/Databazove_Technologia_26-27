SELECT
    book.isbn,
    book.title,
    book.author,
    COUNT(*) AS ratings_count,
    ROUND(AVG(rating.rating), 2) AS average_rating
FROM {{ ref('fact_rating') }} AS rating
JOIN {{ ref('dim_book') }} AS book
    ON rating.isbn = book.isbn
GROUP BY book.isbn, book.title, book.author
HAVING COUNT(*) >= 2
