<?php
declare(strict_types = 1);
require_once 'includes/database-connection.php';
require_once 'includes/functions.php';

// Validate id
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);

if (!$id) {
    header('Location: /kpopcollection/page-not-found.php');
    exit;
}

$article = get_article($pdo, $id);

if (!$article) {
    header('Location: /kpopcollection/page-not-found.php');
    exit;
}

// Navigation
$sql        = "SELECT id, name FROM category WHERE navigation = 1;";
$navigation = pdo($pdo, $sql)->fetchAll();

// Page meta
$section     = $article['category'];
$title       = $article['title'];
$description = $article['summary'];
?>
<?php require_once 'includes/header.php'; ?>

  <section class="page-banner">
    <div class="container">
      <p class="breadcrumb">
        <a href="/kpopcollection/index.php">Home</a>
        <span class="breadcrumb-sep">›</span>
        <a href="/kpopcollection/category.php?id=<?= $article['category_id'] ?>">
          <?= html($article['category']) ?>
        </a>
        <span class="breadcrumb-sep">›</span>
        <?= html($article['title']) ?>
      </p>
    </div>
  </section>

  <section class="section" id="content">
    <div class="container">
      <article class="article-full">

        <?php if ($article['image_file']): ?>
          <div class="article-hero-img">
            <img src="/kpopcollection/uploads/images/<?= html($article['image_file']) ?>"
                 alt="<?= html($article['image_alt']) ?>">
          </div>
        <?php endif; ?>

        <header class="article-header">
          <a href="/kpopcollection/category.php?id=<?= $article['category_id'] ?>"
             class="card-category">
            <?= category_icon((int)$article['category_id']) ?>
            <?= html($article['category']) ?>
          </a>
          <h1 class="article-title"><?= html($article['title']) ?></h1>
          <p class="article-summary"><?= html($article['summary']) ?></p>
          <div class="article-meta">
            <?php if ($article['author_picture']): ?>
              <img src="/kpopcollection/uploads/images/<?= html($article['author_picture']) ?>"
                   alt="<?= html($article['author']) ?>"
                   class="author-avatar">
            <?php endif; ?>
            <span class="author-name"><?= html($article['author']) ?></span>
            <span class="article-date">· <?= format_date($article['created']) ?></span>
          </div>
        </header>

        <div class="article-content">
          <?= nl2br(html($article['content'])) ?>
        </div>

        <div class="article-back">
          <a href="/kpopcollection/category.php?id=<?= $article['category_id'] ?>"
             class="btn btn-outline">
            &larr; Back to <?= html($article['category']) ?>
          </a>
        </div>

      </article>
    </div>
  </section>

<?php require_once 'includes/footer.php'; ?>
