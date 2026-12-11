
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) NOT NULL,
  `value` text NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
);
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
);
CREATE TABLE IF NOT EXISTS `categories` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `created_at` DATETIME,
  `updated_at` DATETIME,
  PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `uuid` VARCHAR(255) NOT NULL,
  `connection` TEXT NOT NULL,
  `queue` TEXT NOT NULL,
  `payload` TEXT NOT NULL,
  `exception` TEXT NOT NULL,
  `failed_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` VARCHAR(255) NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `total_jobs` INT NOT NULL,
  `pending_jobs` INT NOT NULL,
  `failed_jobs` INT NOT NULL,
  `failed_job_ids` TEXT NOT NULL,
  `options` TEXT,
  `cancelled_at` INT,
  `created_at` INT NOT NULL,
  `finished_at` INT,
  PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `queue` VARCHAR(255) NOT NULL,
  `payload` TEXT NOT NULL,
  `attempts` INT NOT NULL,
  `reserved_at` INT,
  `available_at` INT NOT NULL,
  `created_at` INT NOT NULL,
  PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `migration` VARCHAR(255) NOT NULL,
  `batch` INT NOT NULL,
  PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` VARCHAR(255) NOT NULL,
  `token` VARCHAR(255) NOT NULL,
  `created_at` DATETIME,
  PRIMARY KEY (`email`)
);
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` VARCHAR(255) NOT NULL,
  `user_id` INT,
  `ip_address` VARCHAR(45),
  `user_agent` TEXT,
  `payload` TEXT NOT NULL,
  `last_activity` INT NOT NULL,
  PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `transactions` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `category_id` INT,
  `type` ENUM('income','expense') NOT NULL DEFAULT 'expense',
  `amount` DECIMAL(12,2) NOT NULL,
  `description` TEXT,
  `date` DATE NOT NULL,
  `created_at` DATETIME,
  `updated_at` DATETIME,
  `user_id` INT,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`category_id`) REFERENCES `categories`(`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE SET NULL
);
CREATE TABLE IF NOT EXISTS `users` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `email_verified_at` DATETIME,
  `password` VARCHAR(255) NOT NULL,
  `remember_token` VARCHAR(100),
  `created_at` DATETIME,
  `updated_at` DATETIME,
  `avatar` VARCHAR(255),
  PRIMARY KEY (`id`)
);
INSERT INTO `cache` VALUES ('laravel-cache-illuminate:queue:restart','i:1772764347;',2088124347);
INSERT INTO `categories` VALUES (3,'Utilities',NULL,NULL);
INSERT INTO `categories` VALUES (4,'Entertainment',NULL,NULL);
INSERT INTO `categories` VALUES (39,'Package','2026-03-04 03:33:39','2026-03-04 03:33:39');
INSERT INTO `categories` VALUES (45,'Canteen','2026-03-04 05:37:54','2026-03-04 05:37:54');
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1);
INSERT INTO `migrations` VALUES (2,'0001_01_01_000001_create_cache_table',1);
INSERT INTO `migrations` VALUES (3,'0001_01_01_000002_create_jobs_table',1);
INSERT INTO `migrations` VALUES (4,'2026_03_02_000001_create_categories_table',2);
INSERT INTO `migrations` VALUES (5,'2026_03_02_000002_create_transactions_table',2);
INSERT INTO `migrations` VALUES (6,'2026_03_06_000003_add_user_id_to_transactions_table',3);
INSERT INTO `migrations` VALUES (7,'2026_03_06_000004_add_avatar_to_users_table',4);
INSERT INTO `password_reset_tokens` VALUES ('juliancherryjuly22@gmail.com','$2y$12$VBVwcPfBtEkXPE4/JWCjo.cIGvSuOrhvnMYOcJCg.v1BqsihMk8fG','2026-03-06 08:06:19');
INSERT INTO `password_reset_tokens` VALUES ('gookouu1@gmail.com','$2y$12$dq0NluCyaeLISLGqN2DqpOdzB5Tf.dTC/tpqORh0WcQjhcd2gl/iG','2026-03-09 06:34:30');
INSERT INTO `password_reset_tokens` VALUES ('ubiasjaybauso@sjcbi.edu.ph','$2y$12$oKRmSnDi9lbbNg3p/S4vveE8wVf0WZFTZwV4lx76xbmQmXgEhY.g6','2026-03-09 08:28:44');
INSERT INTO `sessions` VALUES ('6NrKPEg7mri65OanozRiazdFxURJGSyfDal7hBZs',NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiVzRXcFJZVElvSFJjNEZETFdCcVBwN3pZZHZ4czZNSzRQZ2FqRlFjaiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNDoiaHR0cDovL2xvY2FsaG9zdC9qYXlqYXktYXBwL3B1YmxpYyI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQwOiJodHRwOi8vbG9jYWxob3N0L2pheWpheS1hcHAvcHVibGljL2xvZ2luIjtzOjU6InJvdXRlIjtzOjU6ImxvZ2luIjt9fQ==',1773051230);
INSERT INTO `transactions` VALUES (27,45,'income',12124,'for foods','2026-03-10 00:00:00','2026-03-09 08:06:37','2026-03-09 08:06:37',2);
INSERT INTO `transactions` VALUES (28,39,'expense',1234,'for school','2026-03-03 00:00:00','2026-03-09 08:07:55','2026-03-09 08:07:55',2);
INSERT INTO `users` VALUES (1,'Test User','test@example.com','2026-03-02 01:05:11','$2y$12$USPSXCrYV8m5pNWndu6B7.ISEYr4w8Sso6AXRO3mJCcUdb5xJSrHO','HLBTpWiI6n','2026-03-02 01:05:11','2026-03-02 01:05:11',NULL);
INSERT INTO `users` VALUES (2,'Ubias Jay-Jay Bauso','ubiasjaybauso@sjcbi.edu.ph',NULL,'$2y$12$Mi4P.MVsBZzmokcz2.Zw5el9LMTOd8GfocQgrvAO4jMv9cN/zchsu','F6PuLhgFp9FypDAE1p0KpeDGyD3aCFsvAiofiiW0JpULV8dD6lWDTShKuFGR','2026-03-02 01:40:29','2026-03-09 08:55:41','1773046541_welcome-back-school-horizontal-banner-260nw-1439668154.webp');
INSERT INTO `users` VALUES (3,'Jay','gookouu1@gmail.com',NULL,'$2y$12$ObLvjYxvv99eok4bBSD07.ozrP8iN/9OmXQK/3.OuwUMekz5naWM.','rXVYOtCZlNxIgfjRWG0fMgc7B5dTkTtn2pL9KcC4ENQASQeHQ1UxgRdjNeWq','2026-03-02 02:05:16','2026-03-09 08:58:22','1773046702_T0251MGSRBL-U0AAPTBSV19-9ee60ba97f1f-512.jpg');
INSERT INTO `users` VALUES (4,'Jhay','juliancherryjuly22@gmail.com',NULL,'$2y$12$p2v/ygDRuCwrkJWT7R2yvenB.GiSP95DHoQjokPVdCvow7VKC/wcW',NULL,'2026-03-06 02:59:54','2026-03-09 06:52:01','1773039121_fortnite-laptop-f8b77eaycjzxuly4.webp');
CREATE INDEX IF NOT EXISTS `cache_expiration_index` ON `cache` (
  `expiration`
);
CREATE INDEX IF NOT EXISTS `cache_locks_expiration_index` ON `cache_locks` (
  `expiration`
);
CREATE UNIQUE INDEX IF NOT EXISTS `failed_jobs_uuid_unique` ON `failed_jobs` (
  `uuid`
);
CREATE INDEX IF NOT EXISTS `jobs_queue_index` ON `jobs` (
  `queue`
);
CREATE INDEX IF NOT EXISTS `sessions_last_activity_index` ON `sessions` (
  `last_activity`
);
CREATE INDEX IF NOT EXISTS `sessions_user_id_index` ON `sessions` (
  `user_id`
);
CREATE UNIQUE INDEX IF NOT EXISTS `users_email_unique` ON `users` (
  `email`
);

