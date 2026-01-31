-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Sep 13, 2025 at 09:57 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `book_review_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `authors`
--

CREATE TABLE `authors` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `bio` text DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT 'default_author.png',
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `authors`
--

INSERT INTO `authors` (`id`, `name`, `bio`, `profile_image`, `user_id`) VALUES
(1, 'J.K. Rowling', 'British author, best known for the Harry Potter series.', '1757539293_Shot-B-105_V2_CROP-e1630873059779.jpg', 4),
(2, 'J.R.R. Tolkien', 'English writer, poet, philologist, and academic.', '1757540305_y.jpeg', NULL),
(3, 'Mark Twain', 'Mark Twain, born Samuel Langhorne Clemens, was an American writer, humorist, entrepreneur, publisher, and lecturer. He is best known for his novels \'The Adventures of Tom Sawyer\' and its sequel, \'Adventures of Huckleberry Finn\'.', '1757540190_Mark-Twain-1907.jpg.webp', NULL),
(5, 'J.K. Rowling', 'born in 2022', '1757563796_1757540305_y.jpeg', NULL),
(6, 'Irfanul Islam ', 'Born in : feni , Date of birth : 2002', '1757677455_1757563721_logo.png', 5);

-- --------------------------------------------------------

--
-- Table structure for table `author_followers`
--

CREATE TABLE `author_followers` (
  `user_id` int(11) NOT NULL,
  `author_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `author_followers`
--

INSERT INTO `author_followers` (`user_id`, `author_id`) VALUES
(2, 3),
(2, 5),
(6, 2);

-- --------------------------------------------------------

--
-- Table structure for table `author_replies`
--

CREATE TABLE `author_replies` (
  `id` int(11) NOT NULL,
  `review_id` int(11) NOT NULL,
  `author_id` int(11) NOT NULL,
  `reply_text` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `author_replies`
--

INSERT INTO `author_replies` (`id`, `review_id`, `author_id`, `reply_text`, `created_at`) VALUES
(1, 6, 1, 'thank you', '2025-09-12 10:53:39'),
(2, 5, 1, 'thank you', '2025-09-12 10:57:06'),
(3, 4, 1, 'thank you so much', '2025-09-12 11:12:43'),
(4, 7, 1, 'you are my regular reader I know', '2025-09-12 11:16:03'),
(5, 9, 1, 'thank you so much', '2025-09-12 16:00:46'),
(6, 8, 1, 'thank you so much dear', '2025-09-13 13:53:48');

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `synopsis` text DEFAULT NULL,
  `cover_image` varchar(255) DEFAULT 'default_cover.png',
  `publication_date` date DEFAULT NULL,
  `author_id` int(11) DEFAULT NULL,
  `genre_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `title`, `synopsis`, `cover_image`, `publication_date`, `author_id`, `genre_id`, `created_at`) VALUES
(1, 'Harry Potter and the Sorcerer\'s Stone', 'Harry Potter, a young wizard, discovers his magical heritage on his eleventh birthday when he receives an acceptance letter to Hogwarts School of Witchcraft and Wizardry.', '1757539427_images.jpeg', '1997-06-26', 1, 1, '2025-09-10 18:04:18'),
(3, 'The Fellowship of the Ring', 'The future of civilization rests in the fate of the One Ring, which has been lost for centuries. Powerful forces are unrelenting in their search for it. But fate has placed it in the hands of a young Hobbit named Frodo Baggins.', '1757539449_a.jpeg', '1954-07-29', 2, 1, '2025-09-10 18:04:18'),
(4, ' One Hundred Years of Solitude', 'This novel is a multi-generational saga that focuses on the Buendía family, who founded the fictional town of Macondo. It explores themes of love, loss, family, and the cyclical nature of history. The story is filled with magical realism, blending the supernatural with the ordinary, as it chronicles the family\'s experiences, including civil war, marriages, births, and deaths. The book is renowned for its narrative style and its exploration of solitude, fate, and the inevitability of repetition in history.', '1757539789_zczsb1tdkvo582f59slp0oam4vg5.jpeg', '2025-09-19', 2, 6, '2025-09-10 21:29:49'),
(5, 'Adventures of Huckleberry Finn', 'The novel follows the journey of a young boy named Huckleberry Finn and a runaway slave named Jim as they travel down the Mississippi River on a raft. Set in the American South before the Civil War, the story explores themes of friendship, freedom, and the hypocrisy of society. Through various adventures and encounters with a host of colorful characters, Huck grapples with his personal values, often clashing with the societal norms of the time.', '1757540070_2sd0f0udrpdsfbqzrklmf0hcg2c3.png', '2025-09-07', 1, 3, '2025-09-10 21:34:30'),
(8, 'দেয়াল', ' দেয়াল বাংলাদেশের প্রখ্যাত ঔপন্যাসিক হুমায়ূন আহমেদের লেখা একটি ইতিহাসাশ্রয়ী উপন্যাস যার ভিত্তি মুক্তিযুদ্ধ পরবর্তী বাংলাদেশের রাজনৈতিক ও সামাজিক প্রেক্ষাপট। এটি তার রচিত সর্বশেষ উপন্যাস যা তার মৃত্যুর এক বছর পর গ্রন্থাকারে প্রকাশিত হয়। গ্রন্থাকারে প্রকাশিত হবার পূর্বেই এই উপন্যাস নিয়ে বিতর্ক দেখা দেয় এবং তা আদালত পর্যন্তও গড়ায়। হাইকোর্টের পরামর্শানুযায়ী লেখক উপন্যাসটির প্রথম প্রকাশিত রূপ ', '1757697209_Picture1.jpg', '2025-09-09', 6, 7, '2025-09-12 17:13:29');

-- --------------------------------------------------------

--
-- Table structure for table `genres`
--

CREATE TABLE `genres` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `genres`
--

INSERT INTO `genres` (`id`, `name`) VALUES
(7, 'Biography'),
(1, 'Fantasy'),
(6, 'History'),
(3, 'Mystery'),
(5, 'Romance'),
(2, 'Science Fiction'),
(4, 'Thriller');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `author_id` int(11) NOT NULL,
  `review_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `author_id`, `review_id`, `book_id`, `is_read`, `created_at`) VALUES
(1, 3, 1, 4, 1, 1, '2025-09-12 11:12:43'),
(2, 2, 1, 7, 5, 1, '2025-09-12 11:16:03'),
(3, 6, 1, 9, 1, 1, '2025-09-12 16:00:46'),
(4, 2, 1, 8, 1, 1, '2025-09-13 13:53:48');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `rating` tinyint(4) NOT NULL CHECK (`rating` >= 1 and `rating` <= 5),
  `review_text` text DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `book_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `rating`, `review_text`, `user_id`, `book_id`, `created_at`) VALUES
(1, 5, 'An absolute masterpiece of fantasy. The world-building is second to none. A must-read for any fan of the genre!', 1, 3, '2025-09-10 18:50:47'),
(3, 5, 'The book that started it all! A magical journey that has captivated readers for generations. Simply brilliant.', 1, 1, '2025-09-10 18:50:47'),
(4, 4, 'very impactful', 3, 1, '2025-09-10 21:24:52'),
(5, 4, 'the book is too good too good to as an user', 2, 1, '2025-09-11 04:04:49'),
(6, 4, 'good book', 3, 5, '2025-09-11 13:10:45'),
(7, 4, 'I am agin read your book . it\'s best and best', 2, 5, '2025-09-12 11:15:29'),
(8, 5, 'I am again read your book', 2, 1, '2025-09-12 11:35:21'),
(9, 5, 'GOOD BOOK', 6, 1, '2025-09-12 12:10:16'),
(10, 4, 'very very good book', 6, 3, '2025-09-12 16:00:14');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','author','admin') NOT NULL DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'admin', 'admin@example.com', '$2y$10$E.mO5L2pu4MvTEoB78PIS.uVqu3.qHcqi6gfgUCITuW1yW5j/Y3.S', 'admin', '2025-09-10 17:01:00'),
(2, 'Karim', 'Karim@gmail.com', '$2y$10$P22bemnSJpO1gxqk.7Z6fOrk4choC8Y6xqSLlGOGGncqnggp0QmFC', 'admin', '2025-09-10 19:16:00'),
(3, 'tanjid', 'tanjid@gmail.com', '$2y$10$upOT1e4/5vW/ggE1zZAXJOtMMkY6AQhzWm4OI34rbJGYrqaIoR1QC', 'admin', '2025-09-10 19:58:39'),
(4, 'Anik', 'anik@gmail.com', '$2y$10$poOtQqaxv2eCq9p176c6TeWxYZbWu7KrVwar2mDUSa612cgWkMgYO', 'author', '2025-09-12 08:14:14'),
(5, 'Irfanul Islam', 'irfan@gmail.com', '$2y$10$fJhLL1ZDKhokzIJ0Y.Qb/eeherPz5QNdP26duxuVMFisFI0LaN4E.', 'author', '2025-09-12 11:45:29'),
(6, 'Ahmed', 'ahmed@gmail.com', '$2y$10$GcW/VaHYiHrI50SjU1pcbOcOlNP23FnMa52TkW0nZuDEH98onUMxW', 'user', '2025-09-12 11:51:00'),
(7, 'labib', 'labib@gmail.com', '$2y$10$Sa67XqlP8TJHD3woBQze1uvoFvAlZeP4pwvkf4f4XByPjTcSeadfa', 'author', '2025-09-12 12:12:13'),
(8, 'Ali', 'ali@gmail.com', '$2y$10$SkRoLbFKbGvDaXsLsNWZUu5IaVmTm2Yp4aX2D1Uu96TP6kwBZdz9m', 'user', '2025-09-13 19:49:17');

-- --------------------------------------------------------

--
-- Table structure for table `user_books`
--

CREATE TABLE `user_books` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `status` enum('want_to_read','in_progress','completed') NOT NULL DEFAULT 'want_to_read',
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_books`
--

INSERT INTO `user_books` (`id`, `user_id`, `book_id`, `status`, `added_at`) VALUES
(1, 3, 5, 'completed', '2025-09-10 21:53:52'),
(2, 3, 1, 'completed', '2025-09-10 21:56:48'),
(3, 2, 4, 'completed', '2025-09-10 22:00:04'),
(5, 2, 5, 'completed', '2025-09-11 04:05:18'),
(6, 2, 1, 'completed', '2025-09-12 11:41:30'),
(7, 6, 1, 'completed', '2025-09-12 12:09:44');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `authors`
--
ALTER TABLE `authors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `author_followers`
--
ALTER TABLE `author_followers`
  ADD PRIMARY KEY (`user_id`,`author_id`),
  ADD KEY `author_id` (`author_id`);

--
-- Indexes for table `author_replies`
--
ALTER TABLE `author_replies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `review_id` (`review_id`),
  ADD KEY `author_id` (`author_id`);

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`),
  ADD KEY `author_id` (`author_id`),
  ADD KEY `genre_id` (`genre_id`);

--
-- Indexes for table `genres`
--
ALTER TABLE `genres`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `author_id` (`author_id`),
  ADD KEY `review_id` (`review_id`),
  ADD KEY `book_id` (`book_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `book_id` (`book_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_books`
--
ALTER TABLE `user_books`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_book_unique` (`user_id`,`book_id`),
  ADD KEY `book_id` (`book_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `authors`
--
ALTER TABLE `authors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `author_replies`
--
ALTER TABLE `author_replies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `genres`
--
ALTER TABLE `genres`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `user_books`
--
ALTER TABLE `user_books`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `authors`
--
ALTER TABLE `authors`
  ADD CONSTRAINT `authors_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `author_followers`
--
ALTER TABLE `author_followers`
  ADD CONSTRAINT `author_followers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `author_followers_ibfk_2` FOREIGN KEY (`author_id`) REFERENCES `authors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `author_replies`
--
ALTER TABLE `author_replies`
  ADD CONSTRAINT `author_replies_ibfk_1` FOREIGN KEY (`review_id`) REFERENCES `reviews` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `author_replies_ibfk_2` FOREIGN KEY (`author_id`) REFERENCES `authors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `books`
--
ALTER TABLE `books`
  ADD CONSTRAINT `books_ibfk_1` FOREIGN KEY (`author_id`) REFERENCES `authors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `books_ibfk_2` FOREIGN KEY (`genre_id`) REFERENCES `genres` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`author_id`) REFERENCES `authors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_3` FOREIGN KEY (`review_id`) REFERENCES `reviews` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_4` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_books`
--
ALTER TABLE `user_books`
  ADD CONSTRAINT `user_books_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_books_ibfk_2` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
