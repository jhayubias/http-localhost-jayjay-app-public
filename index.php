<?php
// Sa kaso na hindi naka-enable ang Apache rewrites o hindi tumatakbo
// ang PHP sa folder na ito, mag-redirect papunta sa /public/ folder.
// This script redirects the browser to the public folder so the
// app becomes accessible at http://localhost/jayjay-app/

// Calculate base path (adjust if your project sits in a subfolder)
$basePath = '/jayjay-app/';

// If the request is already inside public, serve Laravel normally
if (strpos($_SERVER['REQUEST_URI'] ?? '', $basePath . 'public') === 0) {
	require __DIR__ . '/public/index.php';
	exit;
}

// Otherwise redirect the browser to the public folder (client-side redirect)
// Use a 302 temporary redirect so it's easy to change later.
header('Location: ' . $basePath . 'public/');
exit;
