<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="description" content="<?= html($description ?? '') ?>">
  <title><?= html($title ?? 'KpopCollection') ?> | KpopCollection</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@400;600;700&family=Noto+Sans+KR:wght@300;400;500;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="/kpopcollection/css/style.css">
</head>
<body>

<header class="site-header">
  <div class="container header-inner">

    <a href="/kpopcollection/index.php" class="site-logo">
      <img src="/kpopcollection/images/foru-logo.jpg" alt="idols FOR U" class="site-logo-img">
      <span class="logo-text">KpopCollection</span>
    </a>

    <button class="nav-toggle" aria-label="Open menu" aria-expanded="false">
      <span></span><span></span><span></span>
    </button>

    <nav class="site-nav" id="site-nav">
      <a href="/kpopcollection/index.php"
         class="nav-link <?= ($section === '') ? 'nav-link--active' : '' ?>">Home</a>
      <?php foreach ($navigation as $nav_item): ?>
        <a href="/kpopcollection/category.php?id=<?= $nav_item['id'] ?>"
           class="nav-link <?= ($section === $nav_item['name']) ? 'nav-link--active' : '' ?>">
          <?= html($nav_item['name']) ?>
        </a>
      <?php endforeach; ?>
    </nav>

  </div>
</header>

<div class="site-wrapper">
