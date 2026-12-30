-- Optional sample tickets. Import after users.sql and tickets.sql on an empty database.
INSERT INTO `tickets` (`id`, `user_id`, `title`, `description`, `status`, `priority`, `assigned_to`, `assigned_at`, `created_at`) VALUES
(1, 2, 'Checkout button does nothing on iPhone', 'Tapping Pay on Safari shows no error and sends no request.', 'open', 'critical', NULL, NULL, NOW() - INTERVAL 3 HOUR),
(2, 1, 'Product images load slowly on category pages', 'Full size images are used as thumbnails.', 'open', 'high', 2, NOW() - INTERVAL 20 HOUR, NOW() - INTERVAL 1 DAY),
(3, 2, 'Add a clear button to the search field', NULL, 'open', 'low', NULL, NULL, NOW() - INTERVAL 2 DAY),
(4, 2, 'Cart total ignores the discount code', 'The code is accepted, but the total stays the same until reload.', 'in progress', 'critical', 1, NOW() - INTERVAL 2 DAY, NOW() - INTERVAL 3 DAY),
(5, 1, 'Mobile menu stays open after navigation', NULL, 'in progress', 'medium', 2, NOW() - INTERVAL 3 DAY, NOW() - INTERVAL 4 DAY),
(6, 2, 'Greek characters broken in order emails', 'Fixed by sending the email as UTF-8.', 'closed', 'high', 1, NOW() - INTERVAL 7 DAY, NOW() - INTERVAL 8 DAY),
(7, 1, 'Footer overlaps content on short pages', NULL, 'closed', 'low', 2, NOW() - INTERVAL 9 DAY, NOW() - INTERVAL 10 DAY);

INSERT INTO `comments` (`ticket_id`, `user_id`, `body`, `created_at`) VALUES
(4, 1, 'I can reproduce it. The total is calculated before the code is applied.', NOW() - INTERVAL 2 DAY),
(4, 2, 'Thanks, it happens with percentage codes too.', NOW() - INTERVAL 1 DAY);
