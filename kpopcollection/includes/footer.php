</div><!-- /.site-wrapper -->

<footer class="site-footer">
  <div class="container footer-inner">
    <a href="/kpopcollection/index.php" class="footer-logo">
      <img src="/kpopcollection/images/foru-logo.jpg" alt="idols FOR U" class="footer-logo-img">
      KpopCollection
    </a>
    <nav class="footer-nav">
      <?php foreach ($navigation as $nav_item): ?>
        <a href="/kpopcollection/category.php?id=<?= $nav_item['id'] ?>">
          <?= html($nav_item['name']) ?>
        </a>
      <?php endforeach; ?>
    </nav>
    <p class="footer-copy">
      &copy; <?= date('Y') ?> KpopCollection &mdash; Fan site, not affiliated with any agency.
    </p>
  </div>
</footer>

<script src="/kpopcollection/js/main.js"></script>
</body>
</html>
