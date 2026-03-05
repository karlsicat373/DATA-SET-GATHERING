<?php
declare(strict_types = 1);

/**
 * Runs a PDO query with optional parameters and returns the statement.
 * Matches the book's pdo() helper signature.
 */
function pdo(PDO $pdo, string $sql, array $arguments = []): PDOStatement
{
    if (!$arguments) {
        return $pdo->query($sql);
    }
    $statement = $pdo->prepare($sql);
    $statement->execute($arguments);
    return $statement;
}

/**
 * Get a single article by id (published only).
 */
function get_article(PDO $pdo, int $id): array|false
{
    $sql = "SELECT a.id, a.title, a.summary, a.content, a.created,
                   c.name  AS category,
                   c.id    AS category_id,
                   CONCAT(m.forename, ' ', m.surname) AS author,
                   m.picture AS author_picture,
                   i.file  AS image_file,
                   i.alt   AS image_alt
              FROM article  a
              JOIN category c ON a.category_id = c.id
              JOIN member   m ON a.member_id   = m.id
         LEFT JOIN image    i ON a.image_id    = i.id
             WHERE a.published = 1
               AND a.id = :id;";
    return pdo($pdo, $sql, [':id' => $id])->fetch();
}

/**
 * Get all published articles, newest first.
 */
function get_articles(PDO $pdo): array
{
    $sql = "SELECT a.id, a.title, a.summary, a.created,
                   c.name AS category,
                   c.id   AS category_id,
                   CONCAT(m.forename, ' ', m.surname) AS author,
                   i.file AS image_file,
                   i.alt  AS image_alt
              FROM article  a
              JOIN category c ON a.category_id = c.id
              JOIN member   m ON a.member_id   = m.id
         LEFT JOIN image    i ON a.image_id    = i.id
             WHERE a.published = 1
          ORDER BY a.created DESC;";
    return pdo($pdo, $sql)->fetchAll();
}

/**
 * Get published articles filtered by category.
 */
function get_articles_by_category(PDO $pdo, int $category_id): array
{
    $sql = "SELECT a.id, a.title, a.summary, a.created,
                   c.name AS category,
                   c.id   AS category_id,
                   CONCAT(m.forename, ' ', m.surname) AS author,
                   i.file AS image_file,
                   i.alt  AS image_alt
              FROM article  a
              JOIN category c ON a.category_id = c.id
              JOIN member   m ON a.member_id   = m.id
         LEFT JOIN image    i ON a.image_id    = i.id
             WHERE a.published = 1
               AND a.category_id = :category_id
          ORDER BY a.created DESC;";
    return pdo($pdo, $sql, [':category_id' => $category_id])->fetchAll();
}

/**
 * Get a single category by id.
 */
function get_category(PDO $pdo, int $id): array|false
{
    $sql = "SELECT id, name, description FROM category WHERE id = :id;";
    return pdo($pdo, $sql, [':id' => $id])->fetch();
}

/**
 * Return a category icon emoji for nav/cards.
 */
function category_icon(int $id): string
{
    return match ($id) {
        1 => '🃏',
        2 => '🎵',
        3 => '🎬',
        4 => '💿',
        5 => '🎤',
        6 => '🎥',
        default => '✦',
    };
}

/**
 * Format a MySQL timestamp to a readable date string.
 */
function format_date(string $date): string
{
    return date('j F Y', strtotime($date));
}

/**
 * Safely escape output for HTML.
 */
function html(string $str): string
{
    return htmlspecialchars($str, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}
