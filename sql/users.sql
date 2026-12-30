CREATE TABLE `users` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Demo accounts for local use only, passwords are in the README
INSERT INTO `users` (`name`, `email`, `password`, `role`) VALUES
('Demo Admin', 'admin@sfaktech.com', '$2y$12$qg7ED2icTa2J/wl8Rt.45OYPvfnS3zwaSh6uxtN3rPDGCnxItn5mm', 'admin'),
('Demo User', 'user@sfaktech.com', '$2y$12$lEzcLMGkxcpR0E9RZTNvJupPINDs1tLKjvRQq/QGMkhLepc.gKJom', 'user');
