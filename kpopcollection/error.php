<?php
declare(strict_types = 1);
http_response_code(500);
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Server Error | KpopCollection</title>
  <link rel="stylesheet" href="/kpopcollection/css/style.css">
</head>
<body>
<div class="site-wrapper">
  <section class="section error-page">
    <div class="container">
      <div class="error-inner">
        <p class="error-code">500</p>
        <h1>Something went wrong.</h1>
        <p>There was a server error. Please try again shortly.</p>
        <a href="/kpopcollection/index.php" class="btn btn-gold">Go Home</a>
      </div>
    </div>
  </section>
</div>
</body>
</html>
