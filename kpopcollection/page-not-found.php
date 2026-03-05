<?php
declare(strict_types = 1);
http_response_code(404);
require_once 'includes/database-connection.php';
require_once 'includes/functions.php';

$sql        = "SELECT id, name FROM category WHERE navigation = 1;";
$navigation = pdo($pdo, $sql)->fetchAll();
$section     = '';
$title       = 'Page not found';
$description = '';
?>
<?php require_once 'includes/header.php'; ?>

  <section class="section error-page" id="content">
    <div class="container">
      <div class="error-inner">
        <p class="error-code">404</p>
        <h1>Sorry! We cannot find that page.</h1>
        <p>Try the <a href="/kpopcollection/index.php">home page</a> or browse a category above.</p>
        <a href="/kpopcollection/index.php" class="btn btn-gold">Go Home</a>
      </div>
    </div>
  </section>

<?php require_once 'includes/footer.php'; ?>
