<?php
declare(strict_types = 1);
require_once 'includes/database-connection.php';
require_once 'includes/functions.php';

// Navigation categories (used in header/footer)
$sql        = "SELECT id, name FROM category WHERE navigation = 1;";
$navigation = pdo($pdo, $sql)->fetchAll();

// Page meta
$section     = '';
$title       = 'Home';
$description = 'Your K-pop fan collection — IU, aespa, NewJeans and IVE. Photocards, songs, dramas, albums, concerts and music videos.';

// All categories for the grid
$sql_cats   = "SELECT id, name, description FROM category WHERE navigation = 1 ORDER BY id;";
$categories = pdo($pdo, $sql_cats)->fetchAll();

// Latest articles
$articles = get_articles($pdo);
?>
<?php require_once 'includes/header.php'; ?>

  <!-- ╔══════════════════════════════╗ -->
  <!-- ║           HERO               ║ -->
  <!-- ╚══════════════════════════════╝ -->
  <section class="hero">
    <div class="hero-banner-bg"></div>
    <div class="hero-glow hero-glow--left"></div>
    <div class="hero-glow hero-glow--right"></div>
    <div class="container hero-inner">
      <p class="hero-eyebrow">✦ Your K-pop Fan Hub</p>
      <h1 class="hero-title">Photocards, Songs,<br>Dramas &amp; More</h1>
      <p class="hero-artists">IU &nbsp;·&nbsp; aespa &nbsp;·&nbsp; NewJeans &nbsp;·&nbsp; IVE</p>
      <a href="#latest" class="btn btn-gold">Browse Collection</a>
    </div>
  </section>

  <!-- ╔══════════════════════════════╗ -->
  <!-- ║       CATEGORY GRID 2×3     ║ -->
  <!-- ╚══════════════════════════════╝ -->
  <section class="section" id="categories">
    <div class="container">
      <h2 class="section-title">Browse by Category</h2>
      <div class="category-grid">
        <?php foreach ($categories as $cat): ?>
          <a href="/kpopcollection/category.php?id=<?= $cat['id'] ?>"
             class="category-card cat-<?= $cat['id'] ?>">
            <span class="cat-icon"><?= category_icon((int)$cat['id']) ?></span>
            <span class="cat-name"><?= html($cat['name']) ?></span>
            <span class="cat-desc"><?= html($cat['description']) ?></span>
          </a>
        <?php endforeach; ?>
      </div>
    </div>
  </section>

  <!-- ╔══════════════════════════════╗ -->
  <!-- ║        LATEST ARTICLES      ║ -->
  <!-- ╚══════════════════════════════╝ -->
  <section class="section section--alt" id="latest">
    <div class="container">
      <h2 class="section-title">Latest Posts</h2>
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
                <a href="/kpopcollection/category.php?id=<?= $article['category_id'] ?>"
                   class="card-category"><?= html($article['category']) ?></a>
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
        <p class="empty-msg">No articles found.</p>
      <?php endif; ?>
    </div>
  </section>

<?php require_once 'includes/footer.php'; ?>
