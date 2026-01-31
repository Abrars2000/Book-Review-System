<?php
$author = $data['author'];
$books = $data['books'];
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title><?php echo htmlspecialchars($author['name']); ?></title>
    <!-- Your font and icon links from home.view.php go here -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Lora:wght@400;500;600;700&family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="css/author.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <!-- THIS IS THE STANDARD HEADER, COPIED FROM YOUR HOMEPAGE -->
    <header class="main-header">
        <div class="header-container">
            <a href="index.php?page=home" class="logo">SHELF talk</a>
            <nav class="navigation">
                <a href="index.php?page=home">Home</a>
                <a href="index.php?page=my-books">My Books</a>
                <?php if(isset($_SESSION['user_role']) && $_SESSION['user_role'] === 'author'): ?>
                    <a href="index.php?page=author-panel">Author Panel</a>
                <?php endif; ?>
                <?php if(isset($_SESSION['user_role']) && $_SESSION['user_role'] === 'admin'): ?>
                    <a href="index.php?page=admin-dashboard">Admin Panel</a>
                <?php endif; ?>
                <?php if(isset($_SESSION['user_id'])): ?>
                    <div class="notification-area">
                        <a href="#" class="notification-bell" id="notificationBell">
                            <i class='bx bxs-bell'></i>
                            <span class="notification-count" id="notificationCount">0</span>
                        </a>
                        <div class="notification-dropdown" id="notificationDropdown"></div>
                    </div>
                    <a href="#" class="nav-user"><span><?php echo htmlspecialchars($_SESSION['user_name']); ?></span><i class='bx bxs-user-circle'></i></a>
                    <a href="index.php?page=logout" class="btn-logout" title="Logout"><i class='bx bx-log-out'></i></a>
                <?php else: ?>
                    <a href="#" class="btn-login" id="loginBtn">Login</a>
                <?php endif; ?>
            </nav>
        </div>
    </header>

    <main class="container">
        <div class="author-profile-card">
            <div class="author-profile-header">
                <img src="uploads/profiles/<?php echo htmlspecialchars($author['profile_image']); ?>" alt="Photo of <?php echo htmlspecialchars($author['name']); ?>">
                <div class="author-header-info">
                    <h2><?php echo htmlspecialchars($author['name']); ?></h2>
                    <p class="author-subtitle">Bestselling Author</p> 
                </div>
                <div class="author-stats">
                    <div class="stat-item">
                        <span class="stat-value"><?php echo count($books); ?></span>
                        <span class="stat-label">Books</span>
                    </div>
                    <div class="stat-item">
                        <span class="stat-value"><?php echo $data['follower_count']; ?></span>
                        <span class="stat-label">Followers</span>
                    </div>
                </div>
            </div>
            <p class="author-bio"><?php echo nl2br(htmlspecialchars($author['bio'])); ?></p>
            <div class="author-actions">
                <?php if(isset($_SESSION['user_id']) && $_SESSION['user_id'] != $author['user_id']): ?>
                    <a href="index.php?page=follow-author&id=<?php echo $author['id']; ?>" 
                       class="btn-primary follow-btn <?php echo $data['is_following'] ? 'following' : ''; ?>">
                        <?php echo $data['is_following'] ? 'Unfollow' : 'Follow Me'; ?>
                    </a>
                <?php endif; ?>
            </div>
        </div>

        <div class="author-books-section">
            <h2 class="section-title">Books by <?php echo htmlspecialchars($author['name']); ?></h2>
            <div class="book-grid">
                <?php if (empty($books)): ?>
                    <p>No books by this author have been added yet.</p>
                <?php else: ?>
                    <?php foreach ($books as $book): ?>
                        <div class="book-card">
                            <a href="index.php?page=book&id=<?php echo $book['id']; ?>"><img src="uploads/covers/<?php echo htmlspecialchars($book['cover_image']); ?>" alt="Cover for <?php echo htmlspecialchars($book['title']); ?>"></a>
                            <div class="book-card-content">
                                <h3><a href="index.php?page=book&id=<?php echo $book['id']; ?>"><?php echo htmlspecialchars($book['title']); ?></a></h3>
                            </div>
                        </div>
                    <?php endforeach; ?>
                <?php endif; ?>
            </div>
        </div>
    </main>
    
    <!-- THIS IS THE STANDARD FOOTER, COPIED FROM YOUR HOMEPAGE -->
    <footer class="main-footer">
        <div class="footer-content">
            <h3>BookReview</h3>
            <p>Share your thoughts. Discover new reads.</p>
            <div class="social-links">
                <a href="#"><i class='bx bxl-facebook-square'></i></a>
                <a href="#"><i class='bx bxl-twitter'></i></a>
                <a href="#"><i class='bx bxl-instagram-alt'></i></a>
            </div>
        </div>
        <div class="footer-bottom"><p>&copy; <?php echo date('Y'); ?> BookReview. All Rights Reserved.</p></div>
    </footer>

    <script src="js/main.js?v=3"></script> <!-- Version updated to ensure cache refresh -->
</body>
</html>