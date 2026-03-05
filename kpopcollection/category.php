<?php
declare(strict_types = 1);
require_once 'includes/database-connection.php';
require_once 'includes/functions.php';

// Validate id from URL
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);

if (!$id) {
    header('Location: /kpopcollection/page-not-found.php');
    exit;
}

// Fetch the category
$category = get_category($pdo, $id);

if (!$category) {
    header('Location: /kpopcollection/page-not-found.php');
    exit;
}

// Navigation
$sql        = "SELECT id, name FROM category WHERE navigation = 1;";
$navigation = pdo($pdo, $sql)->fetchAll();

// Articles in this category
$articles = get_articles_by_category($pdo, $id);

// Page meta
$section     = $category['name'];
$title       = $category['name'];
$description = $category['description'];
?>
<?php require_once 'includes/header.php'; ?>

  <section class="page-banner">
    <div class="container">
      <p class="breadcrumb">
        <a href="/kpopcollection/index.php">Home</a>
        <span class="breadcrumb-sep">›</span>
        <?= html($category['name']) ?>
      </p>
      <h1 class="page-title">
        <?= category_icon((int)$category['id']) ?>
        <?= html($category['name']) ?>
      </h1>
      <p class="page-desc"><?= html($category['description']) ?></p>
    </div>
  </section>

  <section class="section" id="content">
    <div class="container">
      <?php if ($articles): ?>
        <div class="article-grid">
          <?php foreach ($articles as $article): ?>
            <article class="article-card">
              <a href="/kpopcollection/article.php?id=<?= $article['id'] ?>"
                 class="card-img-link">
                <?php if ($article['image_file']): ?>
                  <img src="/kpopcollection/uploads/images/<?= html($article['image_file']) ?>"
                       alt="<?= html($article['image_alt']) ?>"
                       class="card-img"
                       loading="lazy">
                <?php else: ?>
                  <div class="card-img-placeholder"><?= category_icon((int)$article['category_id']) ?></div>
                <?php endif; ?>
              </a>
              <div class="card-body">
                <h3 class="card-title">
                  <a href="/kpopcollection/article.php?id=<?= $article['id'] ?>">
                    <?= html($article['title']) ?>
                  </a>
                </h3>
                <p class="card-summary"><?= html($article['summary']) ?></p>
                <div class="card-meta">
                  <span class="card-author"><?= html($article['author']) ?></span>
                  <span class="card-date"><?= format_date($article['created']) ?></span>
                </div>
              </div>
            </article>
          <?php endforeach; ?>
        </div>
      <?php else: ?>
        <p class="empty-msg">No posts in this category yet.</p>
      <?php endif; ?>
    </div>
  </section>

<?php require_once 'includes/footer.php'; ?>
