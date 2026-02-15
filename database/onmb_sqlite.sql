





;
;
;
;
;
;
;
;
;
;





DROP TABLE IF EXISTS "backend_access_log";
;
;
CREATE TABLE "backend_access_log" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "user_id" int unsigned NOT NULL,
  "ip_address" varchar(255)nicode_ci DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  
);
;






;
INSERT INTO "backend_access_log" VALUES (1,1,'127.0.0.1','2026-01-07 03:37:13','2026-01-07 03:37:13'),(2,1,'127.0.0.1','2026-01-08 01:06:47','2026-01-08 01:06:47');
;






DROP TABLE IF EXISTS "backend_user_groups";
;
;
CREATE TABLE "backend_user_groups" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "name" varchar(255)nicode_ci NOT NULL,
  "code" varchar(255)nicode_ci DEFAULT NULL,
  "description" textnicode_ci,
  "is_new_user_default" tinyint(1) NOT NULL DEFAULT '0',
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "backend_user_groups" VALUES (1,'Owners','owners','Default group for website owners.',0,'2025-10-04 19:37:23','2025-10-04 19:37:23');
;






DROP TABLE IF EXISTS "backend_user_preferences";
;
;
CREATE TABLE "backend_user_preferences" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "user_id" int unsigned NOT NULL,
  "namespace" varchar(100)nicode_ci NOT NULL,
  "group" varchar(50)nicode_ci NOT NULL,
  "item" varchar(150)nicode_ci NOT NULL,
  "value" textnicode_ci,
  "site_id" int unsigned DEFAULT NULL,
  "site_root_id" int unsigned DEFAULT NULL,
  ,
);
;






;
INSERT INTO "backend_user_preferences" VALUES (1,1,'cms','theme','edit','\"conference\"',NULL,NULL);
;






DROP TABLE IF EXISTS "backend_user_roles";
;
;
CREATE TABLE "backend_user_roles" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "name" varchar(255)nicode_ci NOT NULL,
  "code" varchar(255)nicode_ci DEFAULT NULL,
  "color_background" varchar(255)nicode_ci DEFAULT NULL,
  "description" textnicode_ci,
  "permissions" mediumtextnicode_ci,
  "is_system" tinyint(1) NOT NULL DEFAULT '0',
  "sort_order" int DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "backend_user_roles" VALUES (1,'Developer','developer','#3498db','Site administrator with access to developer tools.','',1,1,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(2,'Publisher','publisher','#1abc9c','Site editor with access to publishing tools.','',1,2,'2025-10-04 19:37:23','2025-10-04 19:37:23');
;






DROP TABLE IF EXISTS "backend_user_throttle";
;
;
CREATE TABLE "backend_user_throttle" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "user_id" int unsigned DEFAULT NULL,
  "ip_address" varchar(255)nicode_ci DEFAULT NULL,
  "attempts" int NOT NULL DEFAULT '0',
  "last_attempt_at" timestamp NULL DEFAULT NULL,
  "is_suspended" tinyint(1) NOT NULL DEFAULT '0',
  "suspended_at" timestamp NULL DEFAULT NULL,
  "is_banned" tinyint(1) NOT NULL DEFAULT '0',
  "banned_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "backend_user_throttle" VALUES (1,1,'127.0.0.1',0,NULL,0,NULL,0,NULL);
;






DROP TABLE IF EXISTS "backend_users";
;
;
CREATE TABLE "backend_users" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "first_name" varchar(255)nicode_ci DEFAULT NULL,
  "last_name" varchar(255)nicode_ci DEFAULT NULL,
  "login" varchar(255)nicode_ci NOT NULL,
  "email" varchar(255)nicode_ci NOT NULL,
  "password" varchar(255)nicode_ci NOT NULL,
  "activation_code" varchar(255)nicode_ci DEFAULT NULL,
  "persist_code" varchar(255)nicode_ci DEFAULT NULL,
  "reset_password_code" varchar(255)nicode_ci DEFAULT NULL,
  "permissions" mediumtextnicode_ci,
  "is_activated" tinyint(1) NOT NULL DEFAULT '0',
  "is_superuser" tinyint(1) NOT NULL DEFAULT '0',
  "activated_at" timestamp NULL DEFAULT NULL,
  "last_login" timestamp NULL DEFAULT NULL,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "role_id" int unsigned DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "is_password_expired" tinyint(1) NOT NULL DEFAULT '0',
  "password_changed_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "backend_users" VALUES (1,'Arran','Fraser','arran','arran@ecclevox.com','$2y$10$tVTYTUH4yQNi6cgJ8vld/erUi444tv/zUKHoB2qO.dKuBjLFxreqi',NULL,'$2y$10$x.wGr2Yw445FnLlzXGkcE.dSz0zemzXTxQQ/Bsai2Uf7BtMzp071W',NULL,'',1,1,NULL,'2026-01-08 01:06:47',NULL,1,'2025-10-04 19:42:38','2026-01-08 01:06:47',0,'2026-01-07 03:35:30');
;






DROP TABLE IF EXISTS "backend_users_groups";
;
;
CREATE TABLE "backend_users_groups" (
  "user_id" int unsigned NOT NULL,
  "user_group_id" int unsigned NOT NULL,
  PRIMARY KEY ("user_id","user_group_id")
);
;






;
INSERT INTO "backend_users_groups" VALUES (1,1);
;






DROP TABLE IF EXISTS "cache";
;
;
CREATE TABLE "cache" (
  "key" varchar(255)nicode_ci NOT NULL,
  "value" longtextnicode_ci NOT NULL,
  "expiration" int NOT NULL,
);
;






;
;






DROP TABLE IF EXISTS "cms_theme_data";
;
;
CREATE TABLE "cms_theme_data" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "theme" varchar(255)nicode_ci DEFAULT NULL,
  "data" mediumtextnicode_ci,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "cms_theme_logs";
;
;
CREATE TABLE "cms_theme_logs" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "type" varchar(20)nicode_ci NOT NULL,
  "theme" varchar(255)nicode_ci DEFAULT NULL,
  "template" varchar(255)nicode_ci DEFAULT NULL,
  "old_template" varchar(255)nicode_ci DEFAULT NULL,
  "content" longtextnicode_ci,
  "old_content" longtextnicode_ci,
  "user_id" int DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "cms_theme_templates";
;
;
CREATE TABLE "cms_theme_templates" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "source" varchar(255)nicode_ci NOT NULL,
  "path" varchar(255)nicode_ci NOT NULL,
  "content" longtextnicode_ci NOT NULL,
  "file_size" int unsigned NOT NULL,
  "updated_at" datetime DEFAULT NULL,
  "deleted_at" datetime DEFAULT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "dashboard_dashboards";
;
;
CREATE TABLE "dashboard_dashboards" (
  "id" bigint unsigned NOT NULL AUTO_INCREMENT,
  "name" varchar(255)nicode_ci DEFAULT NULL,
  "code" varchar(255)nicode_ci DEFAULT NULL,
  "icon" varchar(255)nicode_ci DEFAULT NULL,
  "owner_type" varchar(255)nicode_ci DEFAULT NULL,
  "owner_field" varchar(255)nicode_ci DEFAULT NULL,
  "definition" mediumtextnicode_ci,
  "is_custom" tinyint(1) NOT NULL DEFAULT '0',
  "is_global" tinyint(1) NOT NULL DEFAULT '0',
  "sort_order" int DEFAULT NULL,
  "updated_user_id" bigint unsigned DEFAULT NULL,
  "created_user_id" bigint unsigned DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  
);
;






;
INSERT INTO "dashboard_dashboards" VALUES (1,'System Dashboard','system','ph ph-globe','Dashboard\\Controllers\\Index','system',NULL,0,1,1,1,1,'2025-10-04 19:42:38','2025-10-04 19:42:38');
;






DROP TABLE IF EXISTS "dashboard_report_data_cache";
;
;
CREATE TABLE "dashboard_report_data_cache" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "key" varchar(255)nicode_ci NOT NULL,
  "value" mediumtextnicode_ci NOT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "value_date" date NOT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "dashboard_traffic_stats_pageviews";
;
;
CREATE TABLE "dashboard_traffic_stats_pageviews" (
  "id" bigint unsigned NOT NULL AUTO_INCREMENT,
  "ev_datetime" datetime DEFAULT NULL,
  "ev_date" date DEFAULT NULL,
  "ev_year_month_day" varchar(10)nicode_ci DEFAULT NULL,
  "ev_year_month" varchar(10)nicode_ci DEFAULT NULL,
  "ev_year_quarter" varchar(10)nicode_ci DEFAULT NULL,
  "ev_year_week" varchar(10)nicode_ci DEFAULT NULL,
  "ev_year" varchar(10)nicode_ci DEFAULT NULL,
  "ev_timestamp" timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "user_authenticated" tinyint(1) DEFAULT NULL,
  "client_id" varchar(64)nicode_ci DEFAULT NULL,
  "first_time_visit" tinyint(1) NOT NULL DEFAULT '0',
  "user_agent" varchar(255)nicode_ci DEFAULT NULL,
  "page_path" varchar(255)nicode_ci DEFAULT NULL,
  "ip" varchar(255)nicode_ci DEFAULT NULL,
  "city" varchar(64)nicode_ci DEFAULT NULL,
  "country" varchar(64)nicode_ci DEFAULT NULL,
  "referral_domain" varchar(255)nicode_ci DEFAULT NULL,
  ,
);
;






;
INSERT INTO "dashboard_traffic_stats_pageviews" VALUES (1,'2025-10-04 16:38:01','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:38:01',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',1,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(2,'2025-10-04 16:42:03','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:42:03',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(3,'2025-10-04 16:42:09','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:42:09',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(4,'2025-10-04 16:42:16','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:42:16',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(5,'2025-10-04 16:42:17','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:42:17',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(6,'2025-10-04 16:43:25','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:43:25',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(7,'2025-10-04 16:43:27','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:43:27',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','wiki','127.0.0.1',NULL,NULL,'onmb.test'),(8,'2025-10-04 16:43:28','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:43:28',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','about','127.0.0.1',NULL,NULL,'onmb.test'),(9,'2025-10-04 16:43:30','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:43:30',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','contact','127.0.0.1',NULL,NULL,'onmb.test'),(10,'2025-10-04 16:43:32','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:43:32',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','about','127.0.0.1',NULL,NULL,'onmb.test'),(11,'2025-10-04 16:43:37','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:43:37',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','contact','127.0.0.1',NULL,NULL,'onmb.test'),(12,'2025-10-04 16:43:39','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:43:39',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','components','127.0.0.1',NULL,NULL,'onmb.test'),(13,'2025-10-04 16:43:42','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:43:42',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','blog','127.0.0.1',NULL,NULL,'onmb.test'),(14,'2025-10-04 16:43:42','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:43:42',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','blog','127.0.0.1',NULL,NULL,'onmb.test'),(15,'2025-10-04 16:44:04','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:44:04',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','about','127.0.0.1',NULL,NULL,'onmb.test'),(16,'2025-10-04 16:51:46','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 19:51:46',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(17,'2025-10-04 17:10:44','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 20:10:44',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(18,'2025-10-04 17:21:23','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 20:21:23',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(19,'2025-10-04 17:25:20','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 20:25:20',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(20,'2025-10-04 17:44:01','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 20:44:01',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(21,'2025-10-04 17:45:57','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 20:45:57',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(22,'2025-10-04 17:46:32','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 20:46:32',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(23,'2025-10-04 17:47:16','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 20:47:16',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(24,'2025-10-04 17:47:46','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 20:47:46',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(25,'2025-10-04 17:49:19','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 20:49:19',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(26,'2025-10-04 17:50:36','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 20:50:36',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(27,'2025-10-04 17:53:27','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 20:53:27',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(28,'2025-10-04 17:57:23','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 20:57:23',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(29,'2025-10-04 17:58:33','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 20:58:33',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(30,'2025-10-04 18:02:42','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:02:42',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(31,'2025-10-04 18:02:43','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:02:43',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(32,'2025-10-04 18:04:32','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:04:32',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(33,'2025-10-04 18:04:48','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:04:48',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(34,'2025-10-04 18:04:51','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:04:51',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(35,'2025-10-04 18:09:02','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:09:02',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(36,'2025-10-04 18:11:07','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:11:07',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(37,'2025-10-04 18:11:55','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:11:55',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(38,'2025-10-04 18:12:25','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:12:25',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(39,'2025-10-04 18:12:53','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:12:53',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(40,'2025-10-04 18:15:03','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:15:03',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(41,'2025-10-04 18:15:14','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:15:14',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(42,'2025-10-04 18:16:52','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:16:52',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(43,'2025-10-04 18:16:53','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:16:53',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(44,'2025-10-04 18:17:02','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:17:02',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(45,'2025-10-04 18:17:32','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:17:32',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(46,'2025-10-04 18:20:33','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:20:33',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(47,'2025-10-04 18:21:21','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:21:21',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(48,'2025-10-04 18:21:47','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:21:47',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(49,'2025-10-04 18:22:43','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:22:43',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(50,'2025-10-04 18:23:47','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:23:47',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(51,'2025-10-04 18:24:47','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:24:47',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(52,'2025-10-04 18:25:22','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:25:22',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(53,'2025-10-04 18:26:12','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:26:12',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(54,'2025-10-04 18:26:26','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:26:26',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(55,'2025-10-04 18:26:32','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:26:32',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(56,'2025-10-04 18:46:17','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:46:17',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','about','127.0.0.1',NULL,NULL,''),(57,'2025-10-04 18:48:53','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:48:53',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(58,'2025-10-04 18:49:03','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:49:03',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(59,'2025-10-04 18:50:49','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:50:49',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(60,'2025-10-04 18:53:06','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:53:06',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(61,'2025-10-04 18:53:33','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:53:33',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(62,'2025-10-04 18:54:23','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:54:23',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(63,'2025-10-04 18:54:55','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:54:55',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(64,'2025-10-04 18:57:04','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:57:04',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(65,'2025-10-04 18:58:23','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:58:23',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(66,'2025-10-04 18:59:32','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:59:32',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(67,'2025-10-04 18:59:56','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 21:59:56',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(68,'2025-10-04 19:04:16','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:04:16',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(69,'2025-10-04 19:04:53','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:04:53',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(70,'2025-10-04 19:05:23','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:05:23',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(71,'2025-10-04 19:07:42','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:07:42',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(72,'2025-10-04 19:08:14','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:08:14',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(73,'2025-10-04 19:09:34','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:09:34',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(74,'2025-10-04 19:10:21','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:10:21',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(75,'2025-10-04 19:16:59','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:16:59',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(76,'2025-10-04 19:18:11','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:18:11',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(77,'2025-10-04 19:19:06','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:19:06',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(78,'2025-10-04 19:19:51','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:19:51',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(79,'2025-10-04 19:21:12','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:21:12',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(80,'2025-10-04 19:23:37','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:23:37',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(81,'2025-10-04 19:25:03','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:25:03',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(82,'2025-10-04 19:25:45','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:25:45',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(83,'2025-10-04 19:27:10','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:27:10',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(84,'2025-10-04 19:29:43','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:29:43',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(85,'2025-10-04 19:30:14','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:30:14',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(86,'2025-10-04 19:30:23','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:30:23',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(87,'2025-10-04 19:32:09','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:32:09',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(88,'2025-10-04 19:32:43','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:32:43',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(89,'2025-10-04 19:35:27','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:35:27',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(90,'2025-10-04 19:36:00','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:36:00',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(91,'2025-10-04 19:37:27','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:37:27',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(92,'2025-10-04 19:37:44','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:37:44',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(93,'2025-10-04 19:38:34','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:38:34',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(94,'2025-10-04 19:38:54','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:38:54',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(95,'2025-10-04 19:40:01','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:40:01',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(96,'2025-10-04 19:45:02','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:45:02',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(97,'2025-10-04 19:48:20','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:48:20',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(98,'2025-10-04 19:50:10','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:50:10',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(99,'2025-10-04 19:52:10','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:52:10',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(100,'2025-10-04 19:53:02','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:53:02',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(101,'2025-10-04 19:53:57','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:53:57',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(102,'2025-10-04 19:54:36','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:54:36',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(103,'2025-10-04 19:55:54','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:55:54',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(104,'2025-10-04 19:56:18','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:56:18',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(105,'2025-10-04 19:56:35','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:56:35',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(106,'2025-10-04 19:57:31','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:57:31',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(107,'2025-10-04 19:57:57','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:57:57',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(108,'2025-10-04 19:58:42','2025-10-04','2025-10-04','2025-10-01','2025-10-01','2025-09-29','2025-01-01','2025-10-04 22:58:42',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(109,'2025-11-01 23:07:34','2025-11-01','2025-11-01','2025-11-01','2025-10-01','2025-10-27','2025-01-01','2025-11-02 02:07:34',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',1,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(110,'2025-11-01 23:09:07','2025-11-01','2025-11-01','2025-11-01','2025-10-01','2025-10-27','2025-01-01','2025-11-02 02:09:07',0,'spik3EWwEvIDxhqZNcpFw6NSa2IWlsER',1,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(111,'2025-11-01 23:11:04','2025-11-01','2025-11-01','2025-11-01','2025-10-01','2025-10-27','2025-01-01','2025-11-02 02:11:04',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(112,'2025-11-01 23:12:46','2025-11-01','2025-11-01','2025-11-01','2025-10-01','2025-10-27','2025-01-01','2025-11-02 02:12:46',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(113,'2025-11-08 18:20:53','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 22:20:53',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(114,'2025-11-08 18:22:27','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 22:22:27',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(115,'2025-11-08 18:37:52','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 22:37:52',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,''),(116,'2025-11-08 18:39:15','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 22:39:15',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(117,'2025-11-08 18:41:29','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 22:41:29',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(118,'2025-11-08 18:41:31','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 22:41:31',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(119,'2025-11-08 18:44:04','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 22:44:04',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(120,'2025-11-08 18:45:09','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 22:45:09',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(121,'2025-11-08 18:51:09','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 22:51:09',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(122,'2025-11-08 18:54:20','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 22:54:20',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(123,'2025-11-08 18:55:08','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 22:55:08',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(124,'2025-11-08 18:56:16','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 22:56:16',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(125,'2025-11-08 18:58:13','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 22:58:13',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(126,'2025-11-08 19:02:29','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 23:02:29',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(127,'2025-11-08 19:04:01','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 23:04:01',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(128,'2025-11-08 19:04:16','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 23:04:16',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(129,'2025-11-08 19:15:48','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 23:15:48',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(130,'2025-11-08 19:16:18','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 23:16:18',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(131,'2025-11-08 19:17:38','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 23:17:38',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(132,'2025-11-08 19:17:56','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-08 23:17:56',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(133,'2025-11-08 20:00:41','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:00:41',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(134,'2025-11-08 20:01:02','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:01:02',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(135,'2025-11-08 20:04:09','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:04:09',0,'0xWEu3JC5e9xeLGByXvozB5LoHz6o1y6',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','/','127.0.0.1',NULL,NULL,'onmb.test'),(136,'2025-11-08 20:05:46','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:05:46',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(137,'2025-11-08 20:07:35','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:07:35',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(138,'2025-11-08 20:10:46','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:10:46',0,'c87emRmg5glJPFXb25R8SwdcqOR6Tw3N',1,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(139,'2025-11-08 20:15:46','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:15:46',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(140,'2025-11-08 20:16:01','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:16:01',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(141,'2025-11-08 20:16:40','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:16:40',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(142,'2025-11-08 20:19:26','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:19:26',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(143,'2025-11-08 20:24:31','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:24:31',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(144,'2025-11-08 20:24:49','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:24:49',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(145,'2025-11-08 20:25:19','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:25:19',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(146,'2025-11-08 20:26:47','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:26:47',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(147,'2025-11-08 20:28:07','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:28:07',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(148,'2025-11-08 20:28:42','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:28:42',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(149,'2025-11-08 20:30:19','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:30:19',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(150,'2025-11-08 20:31:44','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:31:44',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(151,'2025-11-08 20:31:49','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:31:49',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(152,'2025-11-08 20:32:38','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:32:38',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(153,'2025-11-08 20:35:13','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:35:13',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(154,'2025-11-08 20:35:47','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:35:47',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(155,'2025-11-08 20:36:26','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:36:26',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(156,'2025-11-08 20:36:47','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:36:47',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(157,'2025-11-08 20:37:03','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:37:03',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(158,'2025-11-08 20:37:18','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:37:18',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(159,'2025-11-08 20:37:46','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:37:46',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(160,'2025-11-08 20:38:09','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:38:09',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(161,'2025-11-08 20:38:21','2025-11-08','2025-11-08','2025-11-01','2025-10-01','2025-11-03','2025-01-01','2025-11-09 00:38:21',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:145.0) Gecko/20100101 Firefox/145.0','/','127.0.0.1',NULL,NULL,''),(162,'2026-01-02 23:44:07','2026-01-02','2026-01-02','2026-01-01','2026-01-01','2025-12-29','2026-01-01','2026-01-03 03:44:07',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,''),(163,'2026-01-02 23:55:25','2026-01-02','2026-01-02','2026-01-01','2026-01-01','2025-12-29','2026-01-01','2026-01-03 03:55:25',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(164,'2026-01-02 23:57:20','2026-01-02','2026-01-02','2026-01-01','2026-01-01','2025-12-29','2026-01-01','2026-01-03 03:57:20',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,''),(165,'2026-01-02 23:57:24','2026-01-02','2026-01-02','2026-01-01','2026-01-01','2025-12-29','2026-01-01','2026-01-03 03:57:24',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(166,'2026-01-03 02:08:20','2026-01-03','2026-01-03','2026-01-01','2026-01-01','2025-12-29','2026-01-01','2026-01-03 06:08:20',0,'ykX5fGT8F2PTqeO03P1V53fBYpvVEInS',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(167,'2026-01-06 23:16:17','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:16:17',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',1,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,''),(168,'2026-01-06 23:16:40','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:16:40',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(169,'2026-01-06 23:17:11','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:17:11',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(170,'2026-01-06 23:17:13','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:17:13',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(171,'2026-01-06 23:17:14','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:17:14',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(172,'2026-01-06 23:20:34','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:20:34',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(173,'2026-01-06 23:21:43','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:21:43',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(174,'2026-01-06 23:22:00','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:22:00',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(175,'2026-01-06 23:23:55','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:23:55',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(176,'2026-01-06 23:23:56','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:23:56',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(177,'2026-01-06 23:24:00','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:24:00',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(178,'2026-01-06 23:24:29','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:24:29',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(179,'2026-01-06 23:24:34','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:24:34',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(180,'2026-01-06 23:24:49','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:24:49',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(181,'2026-01-06 23:42:15','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:42:15',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(182,'2026-01-06 23:42:22','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:42:22',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(183,'2026-01-06 23:42:23','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:42:23',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(184,'2026-01-06 23:42:45','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:42:45',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(185,'2026-01-06 23:42:57','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:42:57',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(186,'2026-01-06 23:43:04','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:43:04',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(187,'2026-01-06 23:43:09','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:43:09',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(188,'2026-01-06 23:43:55','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:43:55',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(189,'2026-01-06 23:43:58','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:43:58',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(190,'2026-01-06 23:44:27','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:44:27',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(191,'2026-01-06 23:44:41','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:44:41',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(192,'2026-01-06 23:45:39','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:45:39',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(193,'2026-01-06 23:45:43','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:45:43',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(194,'2026-01-06 23:46:08','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:46:08',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(195,'2026-01-06 23:46:24','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:46:24',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(196,'2026-01-06 23:46:26','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:46:26',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(197,'2026-01-06 23:46:38','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:46:38',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','/','127.0.0.1',NULL,NULL,'127.0.0.1'),(198,'2026-01-06 23:48:15','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:48:15',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(199,'2026-01-06 23:51:42','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:51:42',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(200,'2026-01-06 23:56:39','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:56:39',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(201,'2026-01-06 23:56:54','2026-01-06','2026-01-06','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 03:56:54',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(202,'2026-01-07 00:01:53','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:01:53',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(203,'2026-01-07 00:02:27','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:02:27',0,'f3m8QTf1U8EO7FovJYm4kHVfvv4TD376',1,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(204,'2026-01-07 00:02:49','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:02:49',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(205,'2026-01-07 00:02:55','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:02:55',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(206,'2026-01-07 00:03:03','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:03:03',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(207,'2026-01-07 00:03:33','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:03:33',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(208,'2026-01-07 00:04:29','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:04:29',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(209,'2026-01-07 00:05:54','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:05:54',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(210,'2026-01-07 00:06:18','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:06:18',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(211,'2026-01-07 00:06:30','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:06:30',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(212,'2026-01-07 00:07:17','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:07:17',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(213,'2026-01-07 00:07:32','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:07:32',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(214,'2026-01-07 00:07:45','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:07:45',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(215,'2026-01-07 00:09:22','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:09:22',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','find-a-church','127.0.0.1',NULL,NULL,''),(216,'2026-01-07 00:27:10','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:27:10',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','blog','127.0.0.1',NULL,NULL,'127.0.0.1'),(217,'2026-01-07 00:44:54','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:44:54',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','about/staff-and-board','127.0.0.1',NULL,NULL,''),(218,'2026-01-07 00:51:32','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:51:32',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','about/staff-and-board','127.0.0.1',NULL,NULL,''),(219,'2026-01-07 00:52:20','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:52:20',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','about/staff-and-board','127.0.0.1',NULL,NULL,''),(220,'2026-01-07 00:52:51','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:52:51',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','about/staff-and-board','127.0.0.1',NULL,NULL,''),(221,'2026-01-07 00:54:25','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-07 04:54:25',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','about/staff-and-board','127.0.0.1',NULL,NULL,''),(222,'2026-01-07 20:54:31','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-08 00:54:31',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','about/pflt','127.0.0.1',NULL,NULL,''),(223,'2026-01-07 21:08:10','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-08 01:08:10',0,'SGHof6hfeE0V2T2a78krU6zHWOjNmZdf',1,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','october/tailor/entries/pflt_page','127.0.0.1',NULL,NULL,'127.0.0.1'),(224,'2026-01-07 21:24:07','2026-01-07','2026-01-07','2026-01-01','2026-01-01','2026-01-05','2026-01-01','2026-01-08 01:24:07',0,'AQ1fxKp3hyerK8SdfE5IzYzk3yvsDarV',0,'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:147.0) Gecko/20100101 Firefox/147.0','about/mb-confession-of-faith','127.0.0.1',NULL,NULL,'');
;






DROP TABLE IF EXISTS "deferred_bindings";
;
;
CREATE TABLE "deferred_bindings" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "master_type" varchar(255)nicode_ci NOT NULL,
  "master_field" varchar(255)nicode_ci NOT NULL,
  "slave_type" varchar(255)nicode_ci NOT NULL,
  "slave_id" int NOT NULL,
  "session_key" varchar(255)nicode_ci NOT NULL,
  "pivot_data" mediumtextnicode_ci,
  "is_bind" tinyint(1) NOT NULL DEFAULT '1',
  "sort_order" int DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  
);
;






;
;






DROP TABLE IF EXISTS "ecclevox_amplify_courses";
;
;
CREATE TABLE "ecclevox_amplify_courses" (
  "id" bigint unsigned NOT NULL AUTO_INCREMENT,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "title" varchar(255)nicode_ci NOT NULL,
  "slug" varchar(255)nicode_ci NOT NULL,
  "nickname" varchar(255)nicode_ci NOT NULL,
  "intro" textnicode_ci,
  "description" textnicode_ci,
  "embed" varchar(255)nicode_ci DEFAULT NULL,
  "sort_order" int unsigned DEFAULT NULL,
  "has_page" tinyint(1) NOT NULL DEFAULT '0',
  "has_events" tinyint(1) NOT NULL DEFAULT '0',
  "has_button" tinyint(1) NOT NULL DEFAULT '0',
  "button_text" varchar(255)nicode_ci DEFAULT NULL,
  "button_link" varchar(255)nicode_ci DEFAULT NULL,
  "button_new_tab" tinyint(1) NOT NULL DEFAULT '0',
  "active" tinyint(1) NOT NULL DEFAULT '1',
  "show_in_menu" tinyint(1) NOT NULL DEFAULT '1',
  ,
);
;






;
;






DROP TABLE IF EXISTS "ecclevox_amplify_fields";
;
;
CREATE TABLE "ecclevox_amplify_fields" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "prompt" varchar(255)nicode_ci NOT NULL,
  "type" char(255)nicode_ci NOT NULL,
  "value" textnicode_ci NOT NULL,
  "page_section_id" int NOT NULL,
  "order" smallint NOT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "ecclevox_amplify_groups";
;
;
CREATE TABLE "ecclevox_amplify_groups" (
  "id" bigint unsigned NOT NULL AUTO_INCREMENT,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "title" varchar(255)nicode_ci NOT NULL,
  "slug" varchar(255)nicode_ci NOT NULL,
  "nickname" varchar(255)nicode_ci NOT NULL,
  "intro" textnicode_ci,
  "description" textnicode_ci,
  "embed" varchar(255)nicode_ci DEFAULT NULL,
  "sort_order" int unsigned DEFAULT NULL,
  "has_page" tinyint(1) NOT NULL DEFAULT '0',
  "has_events" tinyint(1) NOT NULL DEFAULT '0',
  "has_button" tinyint(1) NOT NULL DEFAULT '0',
  "button_text" varchar(255)nicode_ci DEFAULT NULL,
  "button_link" varchar(255)nicode_ci DEFAULT NULL,
  "button_new_tab" tinyint(1) NOT NULL DEFAULT '0',
  "active" tinyint(1) NOT NULL DEFAULT '1',
  "show_in_menu" tinyint(1) NOT NULL DEFAULT '1',
  ,
);
;






;
;






DROP TABLE IF EXISTS "ecclevox_amplify_locations";
;
;
CREATE TABLE "ecclevox_amplify_locations" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "name" varchar(255)nicode_ci NOT NULL,
  "slug" varchar(255)nicode_ci NOT NULL,
  "address1" varchar(255)nicode_ci DEFAULT NULL,
  "address2" varchar(255)nicode_ci DEFAULT NULL,
  "city" varchar(255)nicode_ci DEFAULT NULL,
  "latitude" double DEFAULT NULL,
  "longitude" double DEFAULT NULL,
  "invite" textnicode_ci,
  ,
);
;






;
;






DROP TABLE IF EXISTS "ecclevox_amplify_ministries";
;
;
CREATE TABLE "ecclevox_amplify_ministries" (
  "id" bigint unsigned NOT NULL AUTO_INCREMENT,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "title" varchar(255)nicode_ci NOT NULL,
  "slug" varchar(255)nicode_ci NOT NULL,
  "intro" textnicode_ci,
  "big_text" textnicode_ci,
  "instagram" varchar(255)nicode_ci DEFAULT NULL,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "sort_order" int unsigned DEFAULT NULL,
  "nickname" varchar(255)nicode_ci DEFAULT NULL,
  "has_page" tinyint(1) NOT NULL DEFAULT '0',
  "has_events" tinyint(1) NOT NULL DEFAULT '0',
  "has_button" tinyint(1) NOT NULL DEFAULT '0',
  "button_text" varchar(255)nicode_ci DEFAULT NULL,
  "button_link" varchar(255)nicode_ci DEFAULT NULL,
  "button_new_tab" tinyint(1) NOT NULL DEFAULT '0',
  "description" textnicode_ci,
  "active" tinyint(1) NOT NULL DEFAULT '1',
  "show_in_menu" tinyint(1) NOT NULL DEFAULT '1',
  ,
);
;






;
;






DROP TABLE IF EXISTS "ecclevox_amplify_next_steps";
;
;
CREATE TABLE "ecclevox_amplify_next_steps" (
  "id" bigint unsigned NOT NULL AUTO_INCREMENT,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "title" varchar(255)nicode_ci NOT NULL,
  "slug" varchar(255)nicode_ci NOT NULL,
  "nickname" varchar(255)nicode_ci NOT NULL,
  "intro" textnicode_ci,
  "description" textnicode_ci,
  "instagram" varchar(255)nicode_ci DEFAULT NULL,
  "sort_order" int unsigned DEFAULT NULL,
  "has_page" tinyint(1) NOT NULL DEFAULT '0',
  "has_events" tinyint(1) NOT NULL DEFAULT '0',
  "has_button" tinyint(1) NOT NULL DEFAULT '0',
  "button_text" varchar(255)nicode_ci DEFAULT NULL,
  "button_link" varchar(255)nicode_ci DEFAULT NULL,
  "button_new_tab" tinyint(1) NOT NULL DEFAULT '0',
  "active" tinyint(1) NOT NULL DEFAULT '1',
  "show_in_menu" tinyint(1) NOT NULL DEFAULT '1',
  "button_text2" varchar(255)nicode_ci DEFAULT NULL,
  "button_link2" varchar(255)nicode_ci DEFAULT NULL,
  "button_new_tab2" tinyint(1) NOT NULL DEFAULT '0',
  ,
);
;






;
;






DROP TABLE IF EXISTS "ecclevox_amplify_page_sections";
;
;
CREATE TABLE "ecclevox_amplify_page_sections" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "page" int NOT NULL,
  "type" varchar(255)nicode_ci NOT NULL,
  "html" textnicode_ci NOT NULL,
  "data" json NOT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "ecclevox_amplify_pages";
;
;
CREATE TABLE "ecclevox_amplify_pages" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "url" varchar(255)nicode_ci NOT NULL,
  "title" varchar(255)nicode_ci NOT NULL,
  "layout" varchar(255)nicode_ci NOT NULL,
  "is_hidden" char(255)nicode_ci NOT NULL DEFAULT '0',
  "show_in_menu" tinyint(1) NOT NULL DEFAULT '1',
  
);
;






;
;






DROP TABLE IF EXISTS "ecclevox_amplify_partners";
;
;
CREATE TABLE "ecclevox_amplify_partners" (
  "id" bigint unsigned NOT NULL AUTO_INCREMENT,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "name" varchar(255)nicode_ci NOT NULL,
  "url" varchar(255)nicode_ci DEFAULT NULL,
  "group" varchar(255)nicode_ci DEFAULT NULL,
  "sort_order" int NOT NULL DEFAULT '0',
  ,
);
;






;
;






DROP TABLE IF EXISTS "ecclevox_amplify_people";
;
;
CREATE TABLE "ecclevox_amplify_people" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "prefix" varchar(255)nicode_ci DEFAULT NULL,
  "first_name" varchar(255)nicode_ci DEFAULT NULL,
  "last_name" varchar(255)nicode_ci NOT NULL,
  "suffix" varchar(255)nicode_ci DEFAULT NULL,
  "email" varchar(255)nicode_ci DEFAULT NULL,
  "phone" varchar(255)nicode_ci DEFAULT NULL,
  "title" varchar(255)nicode_ci DEFAULT NULL,
  "show_on_website" tinyint(1) NOT NULL DEFAULT '1',
  "sort_order" int DEFAULT NULL,
  "bio" textnicode_ci,
  ,
);
;






;
;






DROP TABLE IF EXISTS "ecclevox_amplify_teams";
;
;
CREATE TABLE "ecclevox_amplify_teams" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "name" varchar(255)nicode_ci NOT NULL,
  "show_emails" tinyint(1) NOT NULL DEFAULT '1',
  "show_bios" tinyint(1) NOT NULL DEFAULT '1',
  
);
;






;
;






DROP TABLE IF EXISTS "ecclevox_directory_addresses";
;
;
CREATE TABLE "ecclevox_directory_addresses" (
  "id" bigint unsigned NOT NULL AUTO_INCREMENT,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "sort_order" int unsigned DEFAULT NULL,
  "address1" varchar(255)nicode_ci DEFAULT NULL,
  "address2" varchar(255)nicode_ci DEFAULT NULL,
  "city" varchar(255)nicode_ci DEFAULT NULL,
  "postal" varchar(255)nicode_ci DEFAULT NULL,
  "church_id" int unsigned NOT NULL,
  "name" varchar(255)nicode_ci DEFAULT NULL,
  "meetings" varchar(255)nicode_ci DEFAULT NULL,
  ,
);
;






;
INSERT INTO "ecclevox_directory_addresses" VALUES (1,'2025-11-08 23:47:58','2025-11-08 23:47:58',NULL,'','','Ottawa','',1,NULL,NULL);
;






DROP TABLE IF EXISTS "ecclevox_directory_churches";
;
;
CREATE TABLE "ecclevox_directory_churches" (
  "id" bigint unsigned NOT NULL AUTO_INCREMENT,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "sort_order" int unsigned DEFAULT NULL,
  "name" varchar(255)nicode_ci DEFAULT NULL,
  "slug" varchar(255)nicode_ci DEFAULT NULL,
  "short" varchar(255)nicode_ci DEFAULT NULL,
  "intro" textnicode_ci,
  "url" varchar(255)nicode_ci DEFAULT NULL,
  "addresses_heading" varchar(255)nicode_ci DEFAULT NULL,
  "lat" decimal(9,6) DEFAULT NULL,
  "long" decimal(9,6) DEFAULT NULL,
  "shown" tinyint(1) NOT NULL DEFAULT '1',
  ,
);
;






;
INSERT INTO "ecclevox_directory_churches" VALUES (1,'2025-11-08 23:44:34','2025-11-08 23:50:56',NULL,'The Gathering Ottawa',NULL,'',NULL,'https://thegatheringottawa.com',NULL,45.420057,-75.700340,1);
;






DROP TABLE IF EXISTS "event_ministries";
;
;
CREATE TABLE "event_ministries" (
  "event_id" int unsigned NOT NULL,
  "ministry_id" int unsigned NOT NULL,
);
;






;
;






DROP TABLE IF EXISTS "failed_jobs";
;
;
CREATE TABLE "failed_jobs" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "connection" textnicode_ci NOT NULL,
  "queue" textnicode_ci NOT NULL,
  "payload" textnicode_ci NOT NULL,
  "exception" longtextnicode_ci,
  "failed_at" timestamp NULL DEFAULT NULL,
  
);
;






;
;






DROP TABLE IF EXISTS "jobs";
;
;
CREATE TABLE "jobs" (
  "id" bigint unsigned NOT NULL AUTO_INCREMENT,
  "queue" varchar(255)nicode_ci NOT NULL,
  "payload" textnicode_ci NOT NULL,
  "attempts" tinyint unsigned NOT NULL,
  "reserved_at" int unsigned DEFAULT NULL,
  "available_at" int unsigned NOT NULL,
  "created_at" int unsigned NOT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "migrations";
;
;
CREATE TABLE "migrations" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "migration" varchar(255)nicode_ci NOT NULL,
  "batch" int NOT NULL,
  
);
;






;
INSERT INTO "migrations" VALUES (1,'2013_10_01_000001_Db_Deferred_Bindings',1),(2,'2013_10_01_000002_Db_System_Files',1),(3,'2013_10_01_000003_Db_System_Plugin_Versions',1),(4,'2013_10_01_000004_Db_System_Plugin_History',1),(5,'2013_10_01_000005_Db_System_Settings',1),(6,'2013_10_01_000006_Db_System_Parameters',1),(7,'2013_10_01_000008_Db_System_Mail_Templates',1),(8,'2013_10_01_000009_Db_System_Mail_Layouts',1),(9,'2014_10_01_000010_Db_Jobs',1),(10,'2014_10_01_000011_Db_System_Event_Logs',1),(11,'2014_10_01_000012_Db_System_Request_Logs',1),(12,'2014_10_01_000013_Db_System_Sessions',1),(13,'2015_10_01_000016_Db_Cache',1),(14,'2015_10_01_000017_Db_System_Revisions',1),(15,'2015_10_01_000018_Db_FailedJobs',1),(16,'2017_10_01_000023_Db_System_Mail_Partials',1),(17,'2021_10_01_000025_Db_Add_Pivot_Data_To_Deferred_Bindings',1),(18,'2022_10_01_000026_Db_System_Site_Definitions',1),(19,'2023_10_01_000027_Db_Add_Site_To_Settings',1),(20,'2023_10_01_000028_Db_Add_Restrict_Roles_To_Sites',1),(21,'2023_10_01_000029_Db_System_Site_Groups',1),(22,'2023_10_01_000030_Db_Add_Group_To_Sites',1),(23,'2024_10_01_000031_Db_Add_Sort_Order_To_Deferred_Bindings',1),(24,'2024_10_01_000032_Db_Add_Fallback_Locale_To_Sites',1),(25,'2013_10_01_000001_Db_Backend_Users',2),(26,'2013_10_01_000002_Db_Backend_User_Groups',2),(27,'2013_10_01_000003_Db_Backend_Users_Groups',2),(28,'2013_10_01_000004_Db_Backend_User_Throttle',2),(29,'2014_01_04_000005_Db_Backend_User_Preferences',2),(30,'2014_10_01_000006_Db_Backend_Access_Log',2),(31,'2017_10_01_000010_Db_Backend_User_Roles',2),(32,'2018_12_16_000011_Db_Backend_Add_Deleted_At',2),(33,'2022_10_01_000012_Db_Backend_User_Roles_Sortable',2),(34,'2023_10_01_000013_Db_Add_Site_To_Preferences',2),(35,'2023_10_01_000014_Db_Add_User_Expired_Password',2),(36,'2024_10_01_000017_Db_Migrate_v4_0_0',2),(37,'2014_10_01_000001_Db_Cms_Theme_Data',3),(38,'2017_10_01_000003_Db_Cms_Theme_Logs',3),(39,'2018_11_01_000001_Db_Cms_Theme_Templates',3),(40,'2025_10_01_000001_Db_Dashboard_Dashboards',4),(41,'2025_10_01_000002_Db_Dashboard_Report_Data_Cache',4),(42,'2025_10_01_000003_Db_Dashboard_Traffic_Stats_Pageviews',4),(43,'2021_05_01_000001_Db_Tailor_Globals',5),(44,'2021_05_01_000002_Db_Tailor_Content',5),(45,'2021_06_01_000003_Db_Tailor_PreviewToken',5),(46,'2023_10_01_000004_Db_Tailor_Content_Joins',5),(47,'2024_10_01_000005_Db_Add_Parent_To_Repeaters',5);
;






DROP TABLE IF EXISTS "ministry_leaders";
;
;
CREATE TABLE "ministry_leaders" (
  "ministry_id" int NOT NULL,
  "person_id" int NOT NULL,
);
;






;
;






DROP TABLE IF EXISTS "person_team";
;
;
CREATE TABLE "person_team" (
  "team_id" int unsigned NOT NULL,
  "person_id" int unsigned NOT NULL,
  "sort_order" int DEFAULT NULL,
  "intro" textnicode_ci NOT NULL,
  PRIMARY KEY ("team_id","person_id"),
);
;






;
;






DROP TABLE IF EXISTS "sessions";
;
;
CREATE TABLE "sessions" (
  "id" varchar(255)nicode_ci NOT NULL,
  "payload" textnicode_ci,
  "last_activity" int DEFAULT NULL,
  "user_id" int unsigned DEFAULT NULL,
  "ip_address" varchar(45)nicode_ci DEFAULT NULL,
  "user_agent" textnicode_ci,
);
;






;
;






DROP TABLE IF EXISTS "system_event_logs";
;
;
CREATE TABLE "system_event_logs" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "level" varchar(255)nicode_ci DEFAULT NULL,
  "message" textnicode_ci,
  "details" mediumtextnicode_ci,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "system_event_logs" VALUES (1,'error','Symfony\\Component\\Console\\Exception\\CommandNotFoundException: Command \"october:server\" is not defined.

Did you mean one of these?
    create:seeder
    october:about
    october:build
    october:down
    october:fresh
    october:install
    october:migrate
    october:mirror
    october:optimize
    october:passwd
    october:up
    october:update
    october:util in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php:743
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(301): Symfony\\Component\\Console\\Application->find(\'october:server\')
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(194): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(197): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/artisan(33): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#4 {main}','[]','2025-10-04 19:37:29','2025-10-04 19:37:29'),(2,'error','Symfony\\Component\\Console\\Exception\\CommandNotFoundException: Command \"october:serve\" is not defined.

Did you mean one of these?
    october:about
    october:build
    october:down
    october:fresh
    october:install
    october:migrate
    october:mirror
    october:optimize
    october:passwd
    october:up
    october:update
    october:util in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php:743
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(301): Symfony\\Component\\Console\\Application->find(\'october:serve\')
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(194): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(197): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/artisan(33): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#4 {main}','[]','2025-10-04 19:37:31','2025-10-04 19:37:31'),(3,'error','Error: Class \"Ecclevox\\Amplify\\Models\\YellSettings\" not found in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/cms/classes/CodeParser.php(307) : eval()\'d code:6
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/cms/classes/Controller.php(481): Cms1eeb8c17a6a0da30ce8642a6a19dec6311c07dc56ead5074c567337a0fa5935eClass->onStart()
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/cms/classes/Controller.php(396): Cms\\Classes\\Controller->execPageCycle()
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/cms/classes/Controller.php(226): Cms\\Classes\\Controller->runPage(Object(Cms\\Classes\\Page))
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/cms/classes/CmsController.php(72): Cms\\Classes\\Controller->run(\'/\')
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Cms\\Classes\\CmsController->run(\'/\')
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Cms\\Classes\\CmsController), \'run\')
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#48 /Users/arran/.composer/vendor/laravel/valet/server.php(110): require(\'/Volumes/CODE/E...\')
#49 {main}','[]','2025-11-08 22:52:56','2025-11-08 22:52:56'),(4,'error','PDOException: SQLSTATE[42S02]: Base table or view not found: 1146 Table \'amplify-onmb.ecclevox_directory_churches\' doesn\'t exist in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php:406
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php(406): PDO->prepare(\'select count(*)...\')
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php(811): Illuminate\\Database\\Connection->Illuminate\\Database\\{closure}(\'select count(*)...\', Array)
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php(778): Illuminate\\Database\\Connection->runQueryCallback(\'select count(*)...\', Array, Object(Closure))
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php(397): Illuminate\\Database\\Connection->run(\'select count(*)...\', Array, Object(Closure))
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3188): Illuminate\\Database\\Connection->select(\'select count(*)...\', Array, true)
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3173): Illuminate\\Database\\Query\\Builder->runSelect()
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3763): Illuminate\\Database\\Query\\Builder->Illuminate\\Database\\Query\\{closure}()
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3172): Illuminate\\Database\\Query\\Builder->onceWithColumns(Array, Object(Closure))
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Database/QueryBuilder.php(90): Illuminate\\Database\\Query\\Builder->get(Array)
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3367): October\\Rain\\Database\\QueryBuilder->get()
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3326): Illuminate\\Database\\Query\\Builder->runPaginationCountQuery(Array)
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Database/Builder.php(183): Illuminate\\Database\\Query\\Builder->getCountForPagination()
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Database/Concerns/HasNicerPagination.php(17): October\\Rain\\Database\\Builder->paginate(20, Array, \'page\', 1)
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/widgets/Lists.php(637): October\\Rain\\Database\\Builder->paginateAtPage(20, 1)
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/widgets/Lists.php(244): Backend\\Widgets\\Lists->getRecords()
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/widgets/Lists.php(232): Backend\\Widgets\\Lists->prepareVars()
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/behaviors/listcontroller/partials/_container.php(10): Backend\\Widgets\\Lists->render()
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/ViewMaker.php(272): include(\'/Volumes/CODE/E...\')
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/ControllerBehavior.php(134): Backend\\Classes\\Controller->makeFileContents(\'/Volumes/CODE/E...\', Array)
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/ViewMaker.php(103): Backend\\Classes\\ControllerBehavior->makeFileContents(\'/Volumes/CODE/E...\', Array)
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/behaviors/ListController.php(459): Backend\\Classes\\ControllerBehavior->makePartial(\'_container\', Array)
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/behaviors/ListController.php(446): Backend\\Behaviors\\ListController->listMakePartial(\'container\', Array)
#22 [internal function]: Backend\\Behaviors\\ListController->listRender()
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Extension/ExtendableTrait.php(480): call_user_func_array(Array, Array)
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Extension/Extendable.php(55): October\\Rain\\Extension\\Extendable->extendableCall(\'listRender\', Array)
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/plugins/ecclevox/directory/controllers/churches/index.php(2): October\\Rain\\Extension\\Extendable->__call(\'listRender\', Array)
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/ViewMaker.php(272): include(\'/Volumes/CODE/E...\')
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/ViewMaker.php(117): Backend\\Classes\\Controller->makeFileContents(\'/Volumes/CODE/E...\')
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(406): Backend\\Classes\\Controller->makeView(\'index\')
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(274): Backend\\Classes\\Controller->execPageAction(\'index\', Array)
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/BackendController.php(137): Backend\\Classes\\Controller->run(\'index\', Array)
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Backend\\Classes\\BackendController->run(\'ecclevox/direct...\')
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Backend\\Classes\\BackendController), \'run\')
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#48 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#49 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#50 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#51 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#52 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#53 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#54 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#55 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#56 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#57 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#58 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#59 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#60 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#61 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#62 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#63 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#64 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#65 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#66 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#67 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#68 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#69 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#70 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#71 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#72 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#73 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#74 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#75 /Users/arran/.composer/vendor/laravel/valet/server.php(110): require(\'/Volumes/CODE/E...\')
#76 {main}

Next Illuminate\\Database\\QueryException: SQLSTATE[42S02]: Base table or view not found: 1146 Table \'amplify-onmb.ecclevox_directory_churches\' doesn\'t exist (Connection: mysql, SQL: select count(*) as aggregate from "ecclevox_directory_churches") in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php:824
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php(778): Illuminate\\Database\\Connection->runQueryCallback(\'select count(*)...\', Array, Object(Closure))
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php(397): Illuminate\\Database\\Connection->run(\'select count(*)...\', Array, Object(Closure))
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3188): Illuminate\\Database\\Connection->select(\'select count(*)...\', Array, true)
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3173): Illuminate\\Database\\Query\\Builder->runSelect()
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3763): Illuminate\\Database\\Query\\Builder->Illuminate\\Database\\Query\\{closure}()
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3172): Illuminate\\Database\\Query\\Builder->onceWithColumns(Array, Object(Closure))
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Database/QueryBuilder.php(90): Illuminate\\Database\\Query\\Builder->get(Array)
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3367): October\\Rain\\Database\\QueryBuilder->get()
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3326): Illuminate\\Database\\Query\\Builder->runPaginationCountQuery(Array)
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Database/Builder.php(183): Illuminate\\Database\\Query\\Builder->getCountForPagination()
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Database/Concerns/HasNicerPagination.php(17): October\\Rain\\Database\\Builder->paginate(20, Array, \'page\', 1)
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/widgets/Lists.php(637): October\\Rain\\Database\\Builder->paginateAtPage(20, 1)
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/widgets/Lists.php(244): Backend\\Widgets\\Lists->getRecords()
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/widgets/Lists.php(232): Backend\\Widgets\\Lists->prepareVars()
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/behaviors/listcontroller/partials/_container.php(10): Backend\\Widgets\\Lists->render()
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/ViewMaker.php(272): include(\'/Volumes/CODE/E...\')
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/ControllerBehavior.php(134): Backend\\Classes\\Controller->makeFileContents(\'/Volumes/CODE/E...\', Array)
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/ViewMaker.php(103): Backend\\Classes\\ControllerBehavior->makeFileContents(\'/Volumes/CODE/E...\', Array)
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/behaviors/ListController.php(459): Backend\\Classes\\ControllerBehavior->makePartial(\'_container\', Array)
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/behaviors/ListController.php(446): Backend\\Behaviors\\ListController->listMakePartial(\'container\', Array)
#20 [internal function]: Backend\\Behaviors\\ListController->listRender()
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Extension/ExtendableTrait.php(480): call_user_func_array(Array, Array)
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Extension/Extendable.php(55): October\\Rain\\Extension\\Extendable->extendableCall(\'listRender\', Array)
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/plugins/ecclevox/directory/controllers/churches/index.php(2): October\\Rain\\Extension\\Extendable->__call(\'listRender\', Array)
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/ViewMaker.php(272): include(\'/Volumes/CODE/E...\')
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/ViewMaker.php(117): Backend\\Classes\\Controller->makeFileContents(\'/Volumes/CODE/E...\')
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(406): Backend\\Classes\\Controller->makeView(\'index\')
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(274): Backend\\Classes\\Controller->execPageAction(\'index\', Array)
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/BackendController.php(137): Backend\\Classes\\Controller->run(\'index\', Array)
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Backend\\Classes\\BackendController->run(\'ecclevox/direct...\')
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Backend\\Classes\\BackendController), \'run\')
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#48 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#49 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#50 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#51 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#52 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#53 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#54 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#55 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#56 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#57 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#58 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#59 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#60 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#61 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#62 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#63 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#64 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#65 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#66 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#67 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#68 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#69 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#70 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#71 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#72 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#73 /Users/arran/.composer/vendor/laravel/valet/server.php(110): require(\'/Volumes/CODE/E...\')
#74 {main}','[]','2025-11-08 23:31:57','2025-11-08 23:31:57'),(5,'error','Error: Class \"Spatie\\Geocoder\\Geocoder\" not found in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/plugins/ecclevox/directory/controllers/churches.php:55
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/DependencyMaker.php(29): Ecclevox\\Directory\\Controllers\\Churches->update(\'1\', NULL)
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(392): Backend\\Classes\\Controller->makeCallMethod(Object(Ecclevox\\Directory\\Controllers\\Churches), \'update\', Array)
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(274): Backend\\Classes\\Controller->execPageAction(\'update\', Array)
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/BackendController.php(137): Backend\\Classes\\Controller->run(\'update\', Array)
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Backend\\Classes\\BackendController->run(\'ecclevox/direct...\')
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Backend\\Classes\\BackendController), \'run\')
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#48 /Users/arran/.composer/vendor/laravel/valet/server.php(110): require(\'/Volumes/CODE/E...\')
#49 {main}','[]','2025-11-08 23:46:16','2025-11-08 23:46:16'),(6,'error','Error: Class \"Spatie\\Geocoder\\Geocoder\" not found in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/plugins/ecclevox/directory/controllers/churches.php:55
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/DependencyMaker.php(29): Ecclevox\\Directory\\Controllers\\Churches->update(\'1\', NULL)
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(392): Backend\\Classes\\Controller->makeCallMethod(Object(Ecclevox\\Directory\\Controllers\\Churches), \'update\', Array)
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(274): Backend\\Classes\\Controller->execPageAction(\'update\', Array)
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/BackendController.php(137): Backend\\Classes\\Controller->run(\'update\', Array)
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Backend\\Classes\\BackendController->run(\'ecclevox/direct...\')
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Backend\\Classes\\BackendController), \'run\')
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#48 /Users/arran/.composer/vendor/laravel/valet/server.php(110): require(\'/Volumes/CODE/E...\')
#49 {main}','[]','2025-11-08 23:46:36','2025-11-08 23:46:36'),(7,'error','Error: Class \"Spatie\\Geocoder\\Geocoder\" not found in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/plugins/ecclevox/directory/controllers/churches.php:55
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/DependencyMaker.php(29): Ecclevox\\Directory\\Controllers\\Churches->update(\'1\', NULL)
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(392): Backend\\Classes\\Controller->makeCallMethod(Object(Ecclevox\\Directory\\Controllers\\Churches), \'update\', Array)
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(274): Backend\\Classes\\Controller->execPageAction(\'update\', Array)
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/BackendController.php(137): Backend\\Classes\\Controller->run(\'update\', Array)
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Backend\\Classes\\BackendController->run(\'ecclevox/direct...\')
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Backend\\Classes\\BackendController), \'run\')
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#48 /Users/arran/.composer/vendor/laravel/valet/server.php(110): require(\'/Volumes/CODE/E...\')
#49 {main}','[]','2025-11-08 23:46:37','2025-11-08 23:46:37'),(8,'error','Error: Class \"Spatie\\Geocoder\\Geocoder\" not found in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/plugins/ecclevox/directory/controllers/churches.php:55
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/DependencyMaker.php(29): Ecclevox\\Directory\\Controllers\\Churches->update(\'1\', NULL)
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(392): Backend\\Classes\\Controller->makeCallMethod(Object(Ecclevox\\Directory\\Controllers\\Churches), \'update\', Array)
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(274): Backend\\Classes\\Controller->execPageAction(\'update\', Array)
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/BackendController.php(137): Backend\\Classes\\Controller->run(\'update\', Array)
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Backend\\Classes\\BackendController->run(\'ecclevox/direct...\')
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Backend\\Classes\\BackendController), \'run\')
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#48 /Users/arran/.composer/vendor/laravel/valet/server.php(110): require(\'/Volumes/CODE/E...\')
#49 {main}','[]','2025-11-08 23:46:43','2025-11-08 23:46:43'),(9,'error','Error: Class \"Spatie\\Geocoder\\Geocoder\" not found in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/plugins/ecclevox/directory/controllers/churches.php:55
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/DependencyMaker.php(29): Ecclevox\\Directory\\Controllers\\Churches->update(\'1\', NULL)
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(392): Backend\\Classes\\Controller->makeCallMethod(Object(Ecclevox\\Directory\\Controllers\\Churches), \'update\', Array)
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(274): Backend\\Classes\\Controller->execPageAction(\'update\', Array)
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/BackendController.php(137): Backend\\Classes\\Controller->run(\'update\', Array)
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Backend\\Classes\\BackendController->run(\'ecclevox/direct...\')
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Backend\\Classes\\BackendController), \'run\')
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#48 /Users/arran/.composer/vendor/laravel/valet/server.php(110): require(\'/Volumes/CODE/E...\')
#49 {main}','[]','2025-11-08 23:46:46','2025-11-08 23:46:46'),(10,'error','Error: Class \"Spatie\\Geocoder\\Geocoder\" not found in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/plugins/ecclevox/directory/controllers/churches.php:55
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/DependencyMaker.php(29): Ecclevox\\Directory\\Controllers\\Churches->update(\'1\', NULL)
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(392): Backend\\Classes\\Controller->makeCallMethod(Object(Ecclevox\\Directory\\Controllers\\Churches), \'update\', Array)
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(274): Backend\\Classes\\Controller->execPageAction(\'update\', Array)
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/BackendController.php(137): Backend\\Classes\\Controller->run(\'update\', Array)
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Backend\\Classes\\BackendController->run(\'ecclevox/direct...\')
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Backend\\Classes\\BackendController), \'run\')
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#48 /Users/arran/.composer/vendor/laravel/valet/server.php(110): require(\'/Volumes/CODE/E...\')
#49 {main}','[]','2025-11-08 23:47:13','2025-11-08 23:47:13'),(11,'error','Spatie\\Geocoder\\Exceptions\\CouldNotGeocode: Geocoding failed because "You must use an API key to authenticate each request to Google Maps Platform APIs. For additional information, please refer to http://g.co/dev/maps-no-account" in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/spatie/geocoder/src/Exceptions/CouldNotGeocode.php:16
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/spatie/geocoder/src/Geocoder.php(96): Spatie\\Geocoder\\Exceptions\\CouldNotGeocode::serviceReturnedError(\'You must use an...\')
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/spatie/geocoder/src/Geocoder.php(75): Spatie\\Geocoder\\Geocoder->getAllCoordinatesForAddress(\'Ottawa\')
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/plugins/ecclevox/directory/controllers/churches.php(62): Spatie\\Geocoder\\Geocoder->getCoordinatesForAddress(\'Ottawa\')
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/DependencyMaker.php(29): Ecclevox\\Directory\\Controllers\\Churches->update(\'1\', NULL)
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(392): Backend\\Classes\\Controller->makeCallMethod(Object(Ecclevox\\Directory\\Controllers\\Churches), \'update\', Array)
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(365): Backend\\Classes\\Controller->execPageAction(\'update\', Array)
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(454): Backend\\Classes\\Controller->pageAction()
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(265): Backend\\Classes\\Controller->execAjaxHandlers()
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/BackendController.php(137): Backend\\Classes\\Controller->run(\'update\', Array)
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Backend\\Classes\\BackendController->run(\'ecclevox/direct...\')
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Backend\\Classes\\BackendController), \'run\')
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#48 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#49 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#50 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#51 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#52 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#53 /Users/arran/.composer/vendor/laravel/valet/server.php(110): require(\'/Volumes/CODE/E...\')
#54 {main}','[]','2025-11-08 23:48:00','2025-11-08 23:48:00'),(12,'error','Spatie\\Geocoder\\Exceptions\\CouldNotGeocode: Geocoding failed because "You must use an API key to authenticate each request to Google Maps Platform APIs. For additional information, please refer to http://g.co/dev/maps-no-account" in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/spatie/geocoder/src/Exceptions/CouldNotGeocode.php:16
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/spatie/geocoder/src/Geocoder.php(96): Spatie\\Geocoder\\Exceptions\\CouldNotGeocode::serviceReturnedError(\'You must use an...\')
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/spatie/geocoder/src/Geocoder.php(75): Spatie\\Geocoder\\Geocoder->getAllCoordinatesForAddress(\'Ottawa\')
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/plugins/ecclevox/directory/controllers/churches.php(62): Spatie\\Geocoder\\Geocoder->getCoordinatesForAddress(\'Ottawa\')
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/DependencyMaker.php(29): Ecclevox\\Directory\\Controllers\\Churches->update(\'1\', NULL)
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(392): Backend\\Classes\\Controller->makeCallMethod(Object(Ecclevox\\Directory\\Controllers\\Churches), \'update\', Array)
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(365): Backend\\Classes\\Controller->execPageAction(\'update\', Array)
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(454): Backend\\Classes\\Controller->pageAction()
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(265): Backend\\Classes\\Controller->execAjaxHandlers()
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/BackendController.php(137): Backend\\Classes\\Controller->run(\'update\', Array)
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Backend\\Classes\\BackendController->run(\'ecclevox/direct...\')
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Backend\\Classes\\BackendController), \'run\')
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#48 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#49 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#50 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#51 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#52 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#53 /Users/arran/.composer/vendor/laravel/valet/server.php(110): require(\'/Volumes/CODE/E...\')
#54 {main}','[]','2025-11-08 23:48:07','2025-11-08 23:48:07'),(13,'error','Spatie\\Geocoder\\Exceptions\\CouldNotGeocode: Geocoding failed because "This IP, site or mobile application is not authorized to use this API key. Request received from IP address 159.2.3.41, with empty referer" in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/spatie/geocoder/src/Exceptions/CouldNotGeocode.php:16
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/spatie/geocoder/src/Geocoder.php(96): Spatie\\Geocoder\\Exceptions\\CouldNotGeocode::serviceReturnedError(\'This IP, site o...\')
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/spatie/geocoder/src/Geocoder.php(75): Spatie\\Geocoder\\Geocoder->getAllCoordinatesForAddress(\'Ottawa\')
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/plugins/ecclevox/directory/controllers/churches.php(62): Spatie\\Geocoder\\Geocoder->getCoordinatesForAddress(\'Ottawa\')
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/DependencyMaker.php(29): Ecclevox\\Directory\\Controllers\\Churches->update(\'1\', NULL)
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(392): Backend\\Classes\\Controller->makeCallMethod(Object(Ecclevox\\Directory\\Controllers\\Churches), \'update\', Array)
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(365): Backend\\Classes\\Controller->execPageAction(\'update\', Array)
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(454): Backend\\Classes\\Controller->pageAction()
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(265): Backend\\Classes\\Controller->execAjaxHandlers()
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/BackendController.php(137): Backend\\Classes\\Controller->run(\'update\', Array)
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Backend\\Classes\\BackendController->run(\'ecclevox/direct...\')
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Backend\\Classes\\BackendController), \'run\')
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#48 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#49 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#50 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#51 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#52 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#53 /Users/arran/.composer/vendor/laravel/valet/server.php(110): require(\'/Volumes/CODE/E...\')
#54 {main}','[]','2025-11-08 23:48:44','2025-11-08 23:48:44'),(14,'error','Symfony\\Component\\Console\\Exception\\CommandNotFoundException: Command \"october:create\" is not defined.

Did you mean one of these?
    october:about
    october:build
    october:down
    october:fresh
    october:install
    october:migrate
    october:mirror
    october:optimize
    october:passwd
    october:up
    october:update
    october:util in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php:740
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(298): Symfony\\Component\\Console\\Application->find(\'october:create\')
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(195): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(197): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/artisan(33): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#4 {main}','[]','2025-11-08 23:51:54','2025-11-08 23:51:54'),(15,'error','Symfony\\Component\\Console\\Exception\\CommandNotFoundException: Command \"october:make\" is not defined.

Did you mean one of these?
    october:about
    october:build
    october:down
    october:fresh
    october:install
    october:migrate
    october:mirror
    october:optimize
    october:passwd
    october:up
    october:update
    october:util in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php:740
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(298): Symfony\\Component\\Console\\Application->find(\'october:make\')
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(195): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(197): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/artisan(33): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#4 {main}','[]','2025-11-08 23:51:59','2025-11-08 23:51:59'),(16,'error','Symfony\\Component\\Console\\Exception\\CommandNotFoundException: Command \"make:controller\" is not defined.

Did you mean one of these?
    create:controller
    make:migration in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php:740
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(298): Symfony\\Component\\Console\\Application->find(\'make:controller\')
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(195): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(197): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/artisan(33): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#4 {main}','[]','2025-11-08 23:52:11','2025-11-08 23:52:11'),(17,'error','Symfony\\Component\\Console\\Exception\\RuntimeException: Not enough arguments (missing: \"namespace, name\"). in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Input/Input.php:69
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Command/Command.php(312): Symfony\\Component\\Console\\Input\\Input->validate()
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Console/Command.php(180): Symfony\\Component\\Console\\Command\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(1073): Illuminate\\Console\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(356): Symfony\\Component\\Console\\Application->doRunCommand(Object(October\\Rain\\Scaffold\\Console\\CreateController), Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(195): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(197): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/artisan(33): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#7 {main}','[]','2025-11-08 23:52:16','2025-11-08 23:52:16'),(18,'error','Symfony\\Component\\Console\\Exception\\CommandNotFoundException: Command \"user\" is not defined. in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php:740
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(298): Symfony\\Component\\Console\\Application->find(\'user\')
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(195): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(197): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/artisan(33): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#4 {main}','[]','2026-01-07 03:30:53','2026-01-07 03:30:53'),(19,'error','PDOException: SQLSTATE[42S02]: Base table or view not found: 1146 Table \'amplify-onmb.xc_sitestaffboardheroc\' doesn\'t exist in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php:406
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php(406): PDO->prepare(\'select * from "...\')
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php(811): Illuminate\\Database\\Connection->Illuminate\\Database\\{closure}(\'select * from "...\', Array)
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php(778): Illuminate\\Database\\Connection->runQueryCallback(\'select * from "...\', Array, Object(Closure))
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php(397): Illuminate\\Database\\Connection->run(\'select * from "...\', Array, Object(Closure))
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3188): Illuminate\\Database\\Connection->select(\'select * from "...\', Array, true)
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3173): Illuminate\\Database\\Query\\Builder->runSelect()
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3763): Illuminate\\Database\\Query\\Builder->Illuminate\\Database\\Query\\{closure}()
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3172): Illuminate\\Database\\Query\\Builder->onceWithColumns(Array, Object(Closure))
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Database/QueryBuilder.php(90): Illuminate\\Database\\Query\\Builder->get(Array)
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(902): October\\Rain\\Database\\QueryBuilder->get(Array)
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(884): Illuminate\\Database\\Eloquent\\Builder->getModels(Array)
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Concerns/BuildsQueries.php(366): Illuminate\\Database\\Eloquent\\Builder->get(Array)
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Support/Traits/ForwardsCalls.php(23): Illuminate\\Database\\Eloquent\\Builder->first()
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(2540): Illuminate\\Database\\Eloquent\\Model->forwardCallTo(Object(October\\Rain\\Database\\Builder), \'first\', Array)
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Extension/ExtendableTrait.php(485): Illuminate\\Database\\Eloquent\\Model->__call(\'first\', Array)
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Database/Model.php(293): October\\Rain\\Database\\Model->extendableCall(\'first\', Array)
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/models/EntryRecord.php(336): October\\Rain\\Database\\Model->__call(\'first\', Array)
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/controllers/entries.php(906): Tailor\\Models\\EntryRecord::findSingleForSectionUuid(\'site-staff-boar...\')
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/controllers/entries.php(679): Tailor\\Controllers\\Entries->findSingularModelObjectWithFallback()
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/behaviors/FormController.php(339): Tailor\\Controllers\\Entries->formFindModelObject(NULL)
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/controllers/entries.php(255): Backend\\Behaviors\\FormController->update(NULL)
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/controllers/entries.php(144): Tailor\\Controllers\\Entries->update()
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/DependencyMaker.php(29): Tailor\\Controllers\\Entries->index(\'site_staff_boar...\')
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(392): Backend\\Classes\\Controller->makeCallMethod(Object(Tailor\\Controllers\\Entries), \'index\', Array)
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(274): Backend\\Classes\\Controller->execPageAction(\'index\', Array)
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/WildcardController.php(20): Backend\\Classes\\Controller->run(\'index\', Array)
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/BackendController.php(98): Backend\\Classes\\WildcardController->run(\'site_staff_boar...\', Array)
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Backend\\Classes\\BackendController->run(\'tailor/entries/...\')
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Backend\\Classes\\BackendController), \'run\')
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#48 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#49 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#50 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#51 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#52 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#53 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#54 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#55 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#56 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#57 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#58 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#59 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#60 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#61 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#62 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#63 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#64 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#65 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#66 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#67 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#68 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#69 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#70 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#71 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/resources/server.php(18): require_once(\'/Volumes/CODE/E...\')
#72 {main}

Next Illuminate\\Database\\QueryException: SQLSTATE[42S02]: Base table or view not found: 1146 Table \'amplify-onmb.xc_sitestaffboardheroc\' doesn\'t exist (Connection: mysql, SQL: select * from "xc_sitestaffboardheroc" where "xc_sitestaffboardheroc"."draft_mode" = 1 and "xc_sitestaffboardheroc"."is_version" = 0 and "xc_sitestaffboardheroc"."deleted_at" is null limit 1) in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php:824
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php(778): Illuminate\\Database\\Connection->runQueryCallback(\'select * from "...\', Array, Object(Closure))
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Connection.php(397): Illuminate\\Database\\Connection->run(\'select * from "...\', Array, Object(Closure))
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3188): Illuminate\\Database\\Connection->select(\'select * from "...\', Array, true)
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3173): Illuminate\\Database\\Query\\Builder->runSelect()
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3763): Illuminate\\Database\\Query\\Builder->Illuminate\\Database\\Query\\{closure}()
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3172): Illuminate\\Database\\Query\\Builder->onceWithColumns(Array, Object(Closure))
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Database/QueryBuilder.php(90): Illuminate\\Database\\Query\\Builder->get(Array)
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(902): October\\Rain\\Database\\QueryBuilder->get(Array)
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(884): Illuminate\\Database\\Eloquent\\Builder->getModels(Array)
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Concerns/BuildsQueries.php(366): Illuminate\\Database\\Eloquent\\Builder->get(Array)
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Support/Traits/ForwardsCalls.php(23): Illuminate\\Database\\Eloquent\\Builder->first()
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(2540): Illuminate\\Database\\Eloquent\\Model->forwardCallTo(Object(October\\Rain\\Database\\Builder), \'first\', Array)
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Extension/ExtendableTrait.php(485): Illuminate\\Database\\Eloquent\\Model->__call(\'first\', Array)
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Database/Model.php(293): October\\Rain\\Database\\Model->extendableCall(\'first\', Array)
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/models/EntryRecord.php(336): October\\Rain\\Database\\Model->__call(\'first\', Array)
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/controllers/entries.php(906): Tailor\\Models\\EntryRecord::findSingleForSectionUuid(\'site-staff-boar...\')
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/controllers/entries.php(679): Tailor\\Controllers\\Entries->findSingularModelObjectWithFallback()
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/behaviors/FormController.php(339): Tailor\\Controllers\\Entries->formFindModelObject(NULL)
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/controllers/entries.php(255): Backend\\Behaviors\\FormController->update(NULL)
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/controllers/entries.php(144): Tailor\\Controllers\\Entries->update()
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/DependencyMaker.php(29): Tailor\\Controllers\\Entries->index(\'site_staff_boar...\')
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(392): Backend\\Classes\\Controller->makeCallMethod(Object(Tailor\\Controllers\\Entries), \'index\', Array)
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(274): Backend\\Classes\\Controller->execPageAction(\'index\', Array)
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/WildcardController.php(20): Backend\\Classes\\Controller->run(\'index\', Array)
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/BackendController.php(98): Backend\\Classes\\WildcardController->run(\'site_staff_boar...\', Array)
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Backend\\Classes\\BackendController->run(\'tailor/entries/...\')
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Backend\\Classes\\BackendController), \'run\')
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#48 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#49 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#50 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#51 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#52 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#53 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#54 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#55 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#56 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#57 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#58 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#59 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#60 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#61 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#62 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#63 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#64 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#65 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#66 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#67 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#68 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#69 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/resources/server.php(18): require_once(\'/Volumes/CODE/E...\')
#70 {main}','[]','2026-01-07 04:49:16','2026-01-07 04:49:16'),(20,'error','Symfony\\Component\\Console\\Exception\\CommandNotFoundException: Command \"tailor:sync\" is not defined.

Did you mean one of these?
    project:sync
    tailor:migrate
    tailor:propagate
    tailor:prune
    tailor:refresh in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php:740
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(298): Symfony\\Component\\Console\\Application->find(\'tailor:sync\')
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(195): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(197): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/artisan(33): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#4 {main}','[]','2026-01-07 04:51:13','2026-01-07 04:51:13'),(21,'error','SystemException: Missing section definition. Call EntryRecord::inSection() to set one. in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/models/entryrecord/HasEntryBlueprint.php:50
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/models/EntryRecord.php(382): Tailor\\Models\\EntryRecord->getBlueprintDefinition()
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Database/Scopes/MultisiteScope.php(26): Tailor\\Models\\EntryRecord->isMultisiteEnabled()
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(1574): October\\Rain\\Database\\Scopes\\MultisiteScope->apply(Object(October\\Rain\\Database\\Builder), Object(Tailor\\Models\\SingleRecord))
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(1602): Illuminate\\Database\\Eloquent\\Builder->Illuminate\\Database\\Eloquent\\{closure}(Object(October\\Rain\\Database\\Builder))
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(1562): Illuminate\\Database\\Eloquent\\Builder->callScope(Object(Closure))
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(879): Illuminate\\Database\\Eloquent\\Builder->applyScopes()
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Concerns/BuildsQueries.php(366): Illuminate\\Database\\Eloquent\\Builder->get(Array)
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Support/Traits/ForwardsCalls.php(23): Illuminate\\Database\\Eloquent\\Builder->first()
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Model.php(2540): Illuminate\\Database\\Eloquent\\Model->forwardCallTo(Object(October\\Rain\\Database\\Builder), \'first\', Array)
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Extension/ExtendableTrait.php(485): Illuminate\\Database\\Eloquent\\Model->__call(\'first\', Array)
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Database/Model.php(293): October\\Rain\\Database\\Model->extendableCall(\'first\', Array)
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/models/EntryRecord.php(336): October\\Rain\\Database\\Model->__call(\'first\', Array)
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/controllers/entries.php(906): Tailor\\Models\\EntryRecord::findSingleForSectionUuid(NULL)
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/controllers/entries.php(679): Tailor\\Controllers\\Entries->findSingularModelObjectWithFallback()
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/behaviors/FormController.php(339): Tailor\\Controllers\\Entries->formFindModelObject(NULL)
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/controllers/entries.php(255): Backend\\Behaviors\\FormController->update(NULL)
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/controllers/entries.php(144): Tailor\\Controllers\\Entries->update()
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/system/traits/DependencyMaker.php(29): Tailor\\Controllers\\Entries->index(\'pflt_page\')
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(392): Backend\\Classes\\Controller->makeCallMethod(Object(Tailor\\Controllers\\Entries), \'index\', Array)
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/Controller.php(274): Backend\\Classes\\Controller->execPageAction(\'index\', Array)
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/WildcardController.php(20): Backend\\Classes\\Controller->run(\'index\', Array)
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/backend/classes/BackendController.php(98): Backend\\Classes\\WildcardController->run(\'pflt_page\', Array)
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): Backend\\Classes\\BackendController->run(\'tailor/entries/...\')
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction(\'run\', Array)
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(265): Illuminate\\Routing\\ControllerDispatcher->dispatch(Object(Illuminate\\Routing\\Route), Object(Backend\\Classes\\BackendController), \'run\')
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Route.php(211): Illuminate\\Routing\\Route->runController()
#26 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(822): Illuminate\\Routing\\Route->run()
#27 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}(Object(Illuminate\\Http\\Request))
#28 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#29 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#30 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#31 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#32 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(120): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#33 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(63): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest(Object(Illuminate\\Http\\Request), Object(Illuminate\\Session\\Store), Object(Closure))
#34 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Session\\Middleware\\StartSession->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#35 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(36): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#36 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#37 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(74): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#38 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#39 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#40 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(821): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#41 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Routing\\Router->runRouteWithinStack(Object(Illuminate\\Routing\\Route), Object(Illuminate\\Http\\Request))
#42 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Routing/Router.php(764): Illuminate\\Routing\\Router->runRoute(Object(Illuminate\\Http\\Request), Object(Illuminate\\Routing\\Route))
#43 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Router/CoreRouter.php(32): Illuminate\\Routing\\Router->dispatchToRoute(Object(Illuminate\\Http\\Request))
#44 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): October\\Rain\\Router\\CoreRouter->dispatch(Object(Illuminate\\Http\\Request))
#45 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}(Object(Illuminate\\Http\\Request))
#46 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(109): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#47 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/Http/Middleware/CheckForMaintenanceMode.php(23): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#48 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): October\\Rain\\Foundation\\Http\\Middleware\\CheckForMaintenanceMode->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#49 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#50 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(51): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#51 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#52 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#53 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePostSize->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#54 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/HandleCors.php(48): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#55 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\HandleCors->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#56 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(58): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#57 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\TrustProxies->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#58 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/InvokeDeferredCallbacks.php(22): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#59 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Foundation\\Http\\Middleware\\InvokeDeferredCallbacks->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#60 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Http/Middleware/ValidatePathEncoding.php(26): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#61 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(219): Illuminate\\Http\\Middleware\\ValidatePathEncoding->handle(Object(Illuminate\\Http\\Request), Object(Closure))
#62 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(Illuminate\\Http\\Request))
#63 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))
#64 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter(Object(Illuminate\\Http\\Request))
#65 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/index.php(42): Illuminate\\Foundation\\Http\\Kernel->handle(Object(Illuminate\\Http\\Request))
#66 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Foundation/resources/server.php(18): require_once(\'/Volumes/CODE/E...\')
#67 {main}','[]','2026-01-08 01:06:51','2026-01-08 01:06:51'),(22,'error','Symfony\\Component\\Yaml\\Exception\\ParseException: Unexpected characters near \" Title\". in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/yaml/Parser.php:757
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/yaml/Parser.php(341): Symfony\\Component\\Yaml\\Parser->parseValue(\'\"We Provide\" Ti...\', 0, \'mapping\')
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/yaml/Parser.php(524): Symfony\\Component\\Yaml\\Parser->doParse(\'label: \"We Prov...\', 0)
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/yaml/Parser.php(319): Symfony\\Component\\Yaml\\Parser->parseBlock(37, \'label: \"We Prov...\', 0)
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/yaml/Parser.php(524): Symfony\\Component\\Yaml\\Parser->doParse(Array, 0)
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/yaml/Parser.php(319): Symfony\\Component\\Yaml\\Parser->parseBlock(11, \'intro:\
  label:...\', 0)
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/yaml/Parser.php(86): Symfony\\Component\\Yaml\\Parser->doParse(Array, 0)
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Parse/Yaml.php(27): Symfony\\Component\\Yaml\\Parser->parse(\'uuid: site-pflt...\')
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Support/Facades/Facade.php(363): October\\Rain\\Parse\\Yaml->parse(\'uuid: site-pflt...\')
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/BlueprintVerifier.php(80): Illuminate\\Support\\Facades\\Facade::__callStatic(\'parse\', Array)
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/BlueprintVerifier.php(69): Tailor\\Classes\\BlueprintVerifier->validateYamlSyntax(Object(Tailor\\Classes\\Blueprint\\SingleBlueprint))
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/Blueprint.php(574): Tailor\\Classes\\BlueprintVerifier->verifyBlueprint(Object(Tailor\\Classes\\Blueprint\\SingleBlueprint))
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/BlueprintIndexer.php(99): Tailor\\Classes\\Blueprint->validate()
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/console/TailorMigrate.php(32): Tailor\\Classes\\BlueprintIndexer->migrate()
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Tailor\\Console\\TailorMigrate->handle()
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(October\\Rain\\Foundation\\Application), Array, Object(Closure))
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/Container.php(836): Illuminate\\Container\\BoundMethod::call(Object(October\\Rain\\Foundation\\Application), Array, Array, NULL)
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Console/Command.php(211): Illuminate\\Container\\Container->call(Array)
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Command/Command.php(318): Illuminate\\Console\\Command->execute(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Console/Command.php(180): Symfony\\Component\\Console\\Command\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(1073): Illuminate\\Console\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(356): Symfony\\Component\\Console\\Application->doRunCommand(Object(Tailor\\Console\\TailorMigrate), Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(195): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(197): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/artisan(33): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#26 {main}

Next Tailor\\Classes\\BlueprintException: Unexpected characters near \" Title\". in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/themes/conference/blueprints/site/pflt_page.yaml:38
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/BlueprintVerifier.php(83): Tailor\\Classes\\BlueprintVerifier->yamlToBlueprintException(Object(Tailor\\Classes\\Blueprint\\SingleBlueprint), Object(Symfony\\Component\\Yaml\\Exception\\ParseException))
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/BlueprintVerifier.php(69): Tailor\\Classes\\BlueprintVerifier->validateYamlSyntax(Object(Tailor\\Classes\\Blueprint\\SingleBlueprint))
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/Blueprint.php(574): Tailor\\Classes\\BlueprintVerifier->verifyBlueprint(Object(Tailor\\Classes\\Blueprint\\SingleBlueprint))
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/BlueprintIndexer.php(99): Tailor\\Classes\\Blueprint->validate()
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/console/TailorMigrate.php(32): Tailor\\Classes\\BlueprintIndexer->migrate()
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Tailor\\Console\\TailorMigrate->handle()
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(October\\Rain\\Foundation\\Application), Array, Object(Closure))
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/Container.php(836): Illuminate\\Container\\BoundMethod::call(Object(October\\Rain\\Foundation\\Application), Array, Array, NULL)
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Console/Command.php(211): Illuminate\\Container\\Container->call(Array)
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Command/Command.php(318): Illuminate\\Console\\Command->execute(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Console/Command.php(180): Symfony\\Component\\Console\\Command\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(1073): Illuminate\\Console\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(356): Symfony\\Component\\Console\\Application->doRunCommand(Object(Tailor\\Console\\TailorMigrate), Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(195): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(197): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/artisan(33): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#18 {main}','[]','2026-01-08 01:07:02','2026-01-08 01:07:02'),(23,'error','Symfony\\Component\\Yaml\\Exception\\ParseException: Unexpected characters near \" Title\". in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/yaml/Parser.php:757
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/yaml/Parser.php(341): Symfony\\Component\\Yaml\\Parser->parseValue(\'\"We Provide\" Ti...\', 0, \'mapping\')
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/yaml/Parser.php(524): Symfony\\Component\\Yaml\\Parser->doParse(\'label: \"We Prov...\', 0)
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/yaml/Parser.php(319): Symfony\\Component\\Yaml\\Parser->parseBlock(37, \'label: \"We Prov...\', 0)
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/yaml/Parser.php(524): Symfony\\Component\\Yaml\\Parser->doParse(Array, 0)
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/yaml/Parser.php(319): Symfony\\Component\\Yaml\\Parser->parseBlock(11, \'intro:\
  label:...\', 0)
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/yaml/Parser.php(86): Symfony\\Component\\Yaml\\Parser->doParse(Array, 0)
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/october/rain/src/Parse/Yaml.php(27): Symfony\\Component\\Yaml\\Parser->parse(\'uuid: site-pflt...\')
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Support/Facades/Facade.php(363): October\\Rain\\Parse\\Yaml->parse(\'uuid: site-pflt...\')
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/BlueprintVerifier.php(80): Illuminate\\Support\\Facades\\Facade::__callStatic(\'parse\', Array)
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/BlueprintVerifier.php(69): Tailor\\Classes\\BlueprintVerifier->validateYamlSyntax(Object(Tailor\\Classes\\Blueprint\\SingleBlueprint))
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/Blueprint.php(574): Tailor\\Classes\\BlueprintVerifier->verifyBlueprint(Object(Tailor\\Classes\\Blueprint\\SingleBlueprint))
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/BlueprintIndexer.php(99): Tailor\\Classes\\Blueprint->validate()
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/console/TailorMigrate.php(32): Tailor\\Classes\\BlueprintIndexer->migrate()
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Tailor\\Console\\TailorMigrate->handle()
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(October\\Rain\\Foundation\\Application), Array, Object(Closure))
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/Container.php(836): Illuminate\\Container\\BoundMethod::call(Object(October\\Rain\\Foundation\\Application), Array, Array, NULL)
#18 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Console/Command.php(211): Illuminate\\Container\\Container->call(Array)
#19 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Command/Command.php(318): Illuminate\\Console\\Command->execute(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))
#20 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Console/Command.php(180): Symfony\\Component\\Console\\Command\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))
#21 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(1073): Illuminate\\Console\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#22 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(356): Symfony\\Component\\Console\\Application->doRunCommand(Object(Tailor\\Console\\TailorMigrate), Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#23 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(195): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#24 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(197): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#25 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/artisan(33): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#26 {main}

Next Tailor\\Classes\\BlueprintException: Unexpected characters near \" Title\". in /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/themes/conference/blueprints/site/pflt_page.yaml:38
Stack trace:
#0 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/BlueprintVerifier.php(83): Tailor\\Classes\\BlueprintVerifier->yamlToBlueprintException(Object(Tailor\\Classes\\Blueprint\\SingleBlueprint), Object(Symfony\\Component\\Yaml\\Exception\\ParseException))
#1 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/BlueprintVerifier.php(69): Tailor\\Classes\\BlueprintVerifier->validateYamlSyntax(Object(Tailor\\Classes\\Blueprint\\SingleBlueprint))
#2 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/Blueprint.php(574): Tailor\\Classes\\BlueprintVerifier->verifyBlueprint(Object(Tailor\\Classes\\Blueprint\\SingleBlueprint))
#3 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/classes/BlueprintIndexer.php(99): Tailor\\Classes\\Blueprint->validate()
#4 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/modules/tailor/console/TailorMigrate.php(32): Tailor\\Classes\\BlueprintIndexer->migrate()
#5 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(36): Tailor\\Console\\TailorMigrate->handle()
#6 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()
#7 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))
#8 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(October\\Rain\\Foundation\\Application), Array, Object(Closure))
#9 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Container/Container.php(836): Illuminate\\Container\\BoundMethod::call(Object(October\\Rain\\Foundation\\Application), Array, Array, NULL)
#10 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Console/Command.php(211): Illuminate\\Container\\Container->call(Array)
#11 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Command/Command.php(318): Illuminate\\Console\\Command->execute(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))
#12 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Console/Command.php(180): Symfony\\Component\\Console\\Command\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))
#13 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(1073): Illuminate\\Console\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#14 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(356): Symfony\\Component\\Console\\Application->doRunCommand(Object(Tailor\\Console\\TailorMigrate), Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#15 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/symfony/console/Application.php(195): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#16 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/vendor/laravel/framework/src/Illuminate/Foundation/Console/Kernel.php(197): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#17 /Volumes/CODE/ECCLEVOX/AMPLIFY/WEBSITES/onmb/artisan(33): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))
#18 {main}','[]','2026-01-08 01:07:02','2026-01-08 01:07:02');
;






DROP TABLE IF EXISTS "system_files";
;
;
CREATE TABLE "system_files" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "disk_name" varchar(255)nicode_ci NOT NULL,
  "file_name" varchar(255)nicode_ci NOT NULL,
  "file_size" int NOT NULL,
  "content_type" varchar(255)nicode_ci NOT NULL,
  "title" varchar(255)nicode_ci DEFAULT NULL,
  "description" textnicode_ci,
  "field" varchar(255)nicode_ci DEFAULT NULL,
  "attachment_id" int DEFAULT NULL,
  "attachment_type" varchar(255)nicode_ci DEFAULT NULL,
  "is_public" tinyint(1) NOT NULL DEFAULT '1',
  "sort_order" int DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "system_files" VALUES (2,'690f9da0c001a402115119.png','TheGathering-Logo.png',43370,'image/png',NULL,NULL,'logo',1,'Ecclevox\\Directory\\Models\\Church',1,2,'2025-11-08 23:44:32','2025-11-08 23:44:34'),(3,'695d9d4011239127322166.png','CM014_onmb_logo_blue.png',91323,'image/png',NULL,NULL,'logo',1,'Ecclevox\\Amplify\\Models\\BrandSettings',1,3,'2026-01-07 03:39:44','2026-01-07 03:39:47'),(4,'695d9db6d67b2688570609.png','CM014_onmb_logo_white.png',81747,'image/png',NULL,NULL,'alt_logo',1,'Ecclevox\\Amplify\\Models\\BrandSettings',1,4,'2026-01-07 03:41:42','2026-01-07 03:41:44'),(5,'695daeb1520b2164822124.png','staff.png',1002224,'image/png',NULL,NULL,'hero_image',1,'Tailor\\Models\\EntryRecord@xc_sitestaffboardheroc',1,1,'2026-01-07 04:54:09','2026-01-07 04:54:22');
;






DROP TABLE IF EXISTS "system_mail_layouts";
;
;
CREATE TABLE "system_mail_layouts" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "name" varchar(255)nicode_ci DEFAULT NULL,
  "code" varchar(255)nicode_ci DEFAULT NULL,
  "content_html" textnicode_ci,
  "content_text" textnicode_ci,
  "content_css" textnicode_ci,
  "is_locked" tinyint(1) NOT NULL DEFAULT '0',
  "options" textnicode_ci,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  
);
;






;
INSERT INTO "system_mail_layouts" VALUES (1,'Default layout','default','<!DOCTYPE html PUBLIC \"-//W3C//DTD XHTML 1.0 Transitional//EN\" \"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd\">
<html xmlns=\"http://www.w3.org/1999/xhtml\">
<head>
    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />
    <meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\" />
</head>
<body>
    <style type=\"text/css\" media=\"screen\">
        {{ brandCss|raw }}
        {{ css|raw }}
    </style>

    <table class=\"wrapper layout-default\" width=\"100%\" cellpadding=\"0\" cellspacing=\"0\">

        <!-- Header -->
        {% partial \'header\' body %}
            {{ subject|raw }}
        {% endpartial %}

        <tr>
            <td align=\"center\">
                <table class=\"content\" width=\"100%\" cellpadding=\"0\" cellspacing=\"0\">
                    <!-- Email Body -->
                    <tr>
                        <td class=\"body\" width=\"100%\" cellpadding=\"0\" cellspacing=\"0\">
                            <table class=\"inner-body\" align=\"center\" width=\"570\" cellpadding=\"0\" cellspacing=\"0\">
                                <!-- Body content -->
                                <tr>
                                    <td class=\"content-cell\">
                                        {{ content|raw }}
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>

        <!-- Footer -->
        {% partial \'footer\' body %}
            &copy; {{ \"now\"|date(\"Y\") }} {{ appName }}. All rights reserved.
        {% endpartial %}

    </table>

</body>
</html>','{{ content|raw }}','@media only screen and (max-width: 600px) {
    .inner-body {
        width: 100% !important;
    }

    .footer {
        width: 100% !important;
    }
}

@media only screen and (max-width: 500px) {
    .button {
        width: 100% !important;
    }
}',1,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(2,'System layout','system','<!DOCTYPE html PUBLIC \"-//W3C//DTD XHTML 1.0 Transitional//EN\" \"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd\">
<html xmlns=\"http://www.w3.org/1999/xhtml\">
<head>
    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />
    <meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\" />
</head>
<body>
    <style type=\"text/css\" media=\"screen\">
        {{ brandCss|raw }}
        {{ css|raw }}
    </style>

    <table class=\"wrapper layout-system\" width=\"100%\" cellpadding=\"0\" cellspacing=\"0\">
        <tr>
            <td align=\"center\">
                <table class=\"content\" width=\"100%\" cellpadding=\"0\" cellspacing=\"0\">
                    <!-- Email Body -->
                    <tr>
                        <td class=\"body\" width=\"100%\" cellpadding=\"0\" cellspacing=\"0\">
                            <table class=\"inner-body\" align=\"center\" width=\"570\" cellpadding=\"0\" cellspacing=\"0\">
                                <!-- Body content -->
                                <tr>
                                    <td class=\"content-cell\">
                                        {{ content|raw }}

                                        <!-- Subcopy -->
                                        {% partial \'subcopy\' body %}
                                            **This is an automatic message. Please do not reply to it.**
                                        {% endpartial %}
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>

</body>
</html>','{{ content|raw }}


---
This is an automatic message. Please do not reply to it.','@media only screen and (max-width: 600px) {
    .inner-body {
        width: 100% !important;
    }

    .footer {
        width: 100% !important;
    }
}

@media only screen and (max-width: 500px) {
    .button {
        width: 100% !important;
    }
}',1,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23');
;






DROP TABLE IF EXISTS "system_mail_partials";
;
;
CREATE TABLE "system_mail_partials" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "name" varchar(255)nicode_ci DEFAULT NULL,
  "code" varchar(255)nicode_ci DEFAULT NULL,
  "content_html" textnicode_ci,
  "content_text" textnicode_ci,
  "is_custom" tinyint(1) NOT NULL DEFAULT '0',
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  
);
;






;
;






DROP TABLE IF EXISTS "system_mail_templates";
;
;
CREATE TABLE "system_mail_templates" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "code" varchar(255)nicode_ci DEFAULT NULL,
  "subject" varchar(255)nicode_ci DEFAULT NULL,
  "description" textnicode_ci,
  "content_html" textnicode_ci,
  "content_text" textnicode_ci,
  "layout_id" int DEFAULT NULL,
  "is_custom" tinyint(1) NOT NULL DEFAULT '0',
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "system_parameters";
;
;
CREATE TABLE "system_parameters" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "namespace" varchar(100)nicode_ci NOT NULL,
  "group" varchar(50)nicode_ci NOT NULL,
  "item" varchar(150)nicode_ci NOT NULL,
  "value" mediumtextnicode_ci,
  ,
);
;






;
INSERT INTO "system_parameters" VALUES (1,'system','update','count','1'),(2,'system','core','build','\"15\"'),(3,'system','update','retry','1767829034'),(4,'system','project','key','\"1AwR5ZP0lBGtkZmVgAmD0LzH1AwDlAzIzLGt2L2DjAzD1AQuxLmOwZzWxMGx\"'),(5,'system','core','since','\"2025-10-04 16:37:22\"'),(6,'system','core','bash','\"f8cf85ed22b3ac5a2a4ba2f25540c5f2zVUevaeClTRVXbhvbRHB96gVnPMUf2gUOG45hfwk\"'),(7,'system','project','is_stale','true'),(8,'system','project','id','298132'),(9,'system','project','name','\"ONMB\"'),(10,'system','project','owner','\"Arran Fraser\"'),(11,'system','project','is_active','true'),(12,'system','update','versions','{\"count\":1,\"core\":\"4.1.4\",\"plugins\":[]}');
;






DROP TABLE IF EXISTS "system_plugin_history";
;
;
CREATE TABLE "system_plugin_history" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "code" varchar(255)nicode_ci NOT NULL,
  "type" varchar(20)nicode_ci NOT NULL,
  "version" varchar(50)nicode_ci NOT NULL,
  "detail" mediumtextnicode_ci,
  "created_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "system_plugin_history" VALUES (1,'October.Demo','comment','1.0.1','First version of Demo','2025-10-04 19:37:22'),(2,'Ecclevox.Amplify','script','1.0.2','create_page_sections_table.php','2025-11-08 23:32:58'),(3,'Ecclevox.Amplify','script','1.0.2','create_pages_table.php','2025-11-08 23:32:58'),(4,'Ecclevox.Amplify','comment','1.0.2','Database tables.','2025-11-08 23:32:58'),(5,'Ecclevox.Amplify','script','1.0.4','create_fields_table.php','2025-11-08 23:32:58'),(6,'Ecclevox.Amplify','comment','1.0.4','Fields table','2025-11-08 23:32:58'),(7,'Ecclevox.Amplify','script','1.0.5','create_people_table.php','2025-11-08 23:32:58'),(8,'Ecclevox.Amplify','comment','1.0.5','People table','2025-11-08 23:32:58'),(9,'Ecclevox.Amplify','script','1.0.6','create_locations_table.php','2025-11-08 23:32:58'),(10,'Ecclevox.Amplify','comment','1.0.6','Locations table','2025-11-08 23:32:58'),(11,'Ecclevox.Amplify','script','1.0.7','create_teams_table.php','2025-11-08 23:32:58'),(12,'Ecclevox.Amplify','comment','1.0.7','Teams','2025-11-08 23:32:58'),(13,'Ecclevox.Amplify','script','1.0.8','create_ministries_table.php','2025-11-08 23:32:58'),(14,'Ecclevox.Amplify','comment','1.0.8','Ministries','2025-11-08 23:32:58'),(15,'Ecclevox.Amplify','script','1.0.9','create_ministry_leaders_table.php','2025-11-08 23:32:58'),(16,'Ecclevox.Amplify','comment','1.0.9','Ministry Leaders','2025-11-08 23:32:58'),(17,'Ecclevox.Amplify','script','1.0.10','add_ministry_list_fields.php','2025-11-08 23:32:58'),(18,'Ecclevox.Amplify','comment','1.0.10','Ministry List Content','2025-11-08 23:32:58'),(19,'Ecclevox.Amplify','script','1.1.0','create_next_steps_table.php','2025-11-08 23:32:58'),(20,'Ecclevox.Amplify','comment','1.1.0','Next Steps module','2025-11-08 23:32:58'),(21,'Ecclevox.Amplify','script','1.2.0','create_groups_table.php','2025-11-08 23:32:58'),(22,'Ecclevox.Amplify','script','1.2.0','create_courses_table.php','2025-11-08 23:32:58'),(23,'Ecclevox.Amplify','comment','1.2.0','Groups, Courses','2025-11-08 23:32:58'),(24,'Ecclevox.Amplify','script','1.2.1','add_show_in_menu_fields.php','2025-11-08 23:32:58'),(25,'Ecclevox.Amplify','comment','1.2.1','Show in Menu fields','2025-11-08 23:32:58'),(26,'Ecclevox.Amplify','script','1.2.2','add_people_bios.php','2025-11-08 23:32:58'),(27,'Ecclevox.Amplify','comment','1.2.2','People bios','2025-11-08 23:32:58'),(28,'Ecclevox.Amplify','script','1.3.0','create_partners_table.php','2025-11-08 23:32:58'),(29,'Ecclevox.Amplify','comment','1.3.0','Partners','2025-11-08 23:32:58'),(30,'Ecclevox.Directory','comment','1.0.1','First version of Directory','2025-11-08 23:32:58'),(31,'Ecclevox.Directory','script','1.0.2','create_addresses_table.php','2025-11-08 23:32:58'),(32,'Ecclevox.Directory','script','1.0.2','create_churches_table.php','2025-11-08 23:32:58'),(33,'Ecclevox.Directory','comment','1.0.2','Adding DB tables','2025-11-08 23:32:58');
;






DROP TABLE IF EXISTS "system_plugin_versions";
;
;
CREATE TABLE "system_plugin_versions" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "code" varchar(255)nicode_ci NOT NULL,
  "version" varchar(50)nicode_ci NOT NULL,
  "is_frozen" tinyint(1) NOT NULL DEFAULT '0',
  "is_disabled" tinyint(1) NOT NULL DEFAULT '0',
  "created_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "system_plugin_versions" VALUES (1,'October.Demo','1.0.1',0,0,'2025-10-04 19:37:22'),(2,'Ecclevox.Amplify','1.3.0',0,0,'2025-11-08 23:32:58'),(3,'Ecclevox.Directory','1.0.2',0,0,'2025-11-08 23:32:58');
;






DROP TABLE IF EXISTS "system_request_logs";
;
;
CREATE TABLE "system_request_logs" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "status_code" int DEFAULT NULL,
  "url" varchar(255)nicode_ci DEFAULT NULL,
  "referer" textnicode_ci,
  "count" int NOT NULL DEFAULT '0',
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  
);
;






;
;






DROP TABLE IF EXISTS "system_revisions";
;
;
CREATE TABLE "system_revisions" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "revisionable_type" varchar(255)nicode_ci NOT NULL,
  "revisionable_id" int NOT NULL,
  "user_id" int unsigned DEFAULT NULL,
  "field" varchar(255)nicode_ci DEFAULT NULL,
  "cast" varchar(255)nicode_ci DEFAULT NULL,
  "old_value" textnicode_ci,
  "new_value" textnicode_ci,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "system_settings";
;
;
CREATE TABLE "system_settings" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "item" varchar(255)nicode_ci DEFAULT NULL,
  "value" mediumtextnicode_ci,
  "site_id" int unsigned DEFAULT NULL,
  "site_root_id" int unsigned DEFAULT NULL,
  ,
);
;






;
INSERT INTO "system_settings" VALUES (1,'ecclevox_amplify_brand','{\"church_name\":\"ONMB\",\"slogan\":\"ALL Of Us. EVERYDAY. FOR KING JESUS.\",\"main_color\":null,\"alt_color\":null}',NULL,NULL);
;






DROP TABLE IF EXISTS "system_site_definitions";
;
;
CREATE TABLE "system_site_definitions" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "name" varchar(255)nicode_ci DEFAULT NULL,
  "code" varchar(255)nicode_ci DEFAULT NULL,
  "sort_order" int DEFAULT NULL,
  "is_custom_url" tinyint(1) NOT NULL DEFAULT '0',
  "app_url" varchar(255)nicode_ci DEFAULT NULL,
  "theme" varchar(255)nicode_ci DEFAULT NULL,
  "locale" varchar(255)nicode_ci DEFAULT NULL,
  "fallback_locale" varchar(255)nicode_ci DEFAULT NULL,
  "timezone" varchar(255)nicode_ci DEFAULT NULL,
  "is_host_restricted" tinyint(1) NOT NULL DEFAULT '0',
  "allow_hosts" mediumtextnicode_ci,
  "is_prefixed" tinyint(1) NOT NULL DEFAULT '0',
  "route_prefix" varchar(255)nicode_ci DEFAULT NULL,
  "is_styled" tinyint(1) NOT NULL DEFAULT '0',
  "color_foreground" varchar(255)nicode_ci DEFAULT NULL,
  "color_background" varchar(255)nicode_ci DEFAULT NULL,
  "is_role_restricted" tinyint(1) NOT NULL DEFAULT '0',
  "allow_roles" mediumtextnicode_ci,
  "is_primary" tinyint(1) NOT NULL DEFAULT '0',
  "is_enabled" tinyint(1) NOT NULL DEFAULT '0',
  "is_enabled_edit" tinyint(1) NOT NULL DEFAULT '0',
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  "group_id" int DEFAULT NULL,
  ,
);
;






;
INSERT INTO "system_site_definitions" VALUES (1,'Primary Site','primary',1,0,NULL,'conference',NULL,'',NULL,0,NULL,0,NULL,0,NULL,NULL,0,NULL,1,1,1,'2025-10-04 19:37:22','2025-10-04 19:37:22',NULL);
;






DROP TABLE IF EXISTS "system_site_groups";
;
;
CREATE TABLE "system_site_groups" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "name" varchar(255)nicode_ci DEFAULT NULL,
  "code" varchar(255)nicode_ci DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "tailor_content_joins";
;
;
CREATE TABLE "tailor_content_joins" (
  "parent_id" int DEFAULT NULL,
  "parent_type" varchar(255)nicode_ci DEFAULT NULL,
  "relation_id" int DEFAULT NULL,
  "relation_type" varchar(255)nicode_ci DEFAULT NULL,
  "field_name" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
);
;






;
;






DROP TABLE IF EXISTS "tailor_content_schema";
;
;
CREATE TABLE "tailor_content_schema" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "table_name" varchar(255)nicode_ci DEFAULT NULL,
  "meta" mediumtextnicode_ci,
  "fields" mediumtextnicode_ci,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "tailor_content_schema" VALUES (1,'xc_b022a74b15e64c6b9eb917efc5103543c','{\"blueprint_uuid\":\"b022a74b-15e6-4c6b-9eb9-17efc5103543\",\"blueprint_type\":\"structure\",\"multisite_sync\":false}','{\"active\":{\"description\":{\"type\":\"text\",\"name\":\"description\",\"nullable\":true}},\"dropped\":[]}',NULL,'2025-10-04 19:37:22','2025-10-04 19:37:22'),(2,'xc_6947ff28b66047d7924024ca6d58aeaec','{\"blueprint_uuid\":\"6947ff28-b660-47d7-9240-24ca6d58aeae\",\"blueprint_type\":\"entry\",\"multisite_sync\":false}','{\"active\":{\"avatar\":{\"type\":\"mediumText\",\"name\":\"avatar\",\"nullable\":true},\"email\":{\"type\":\"text\",\"name\":\"email\",\"nullable\":true},\"role\":{\"type\":\"text\",\"name\":\"role\",\"nullable\":true},\"about\":{\"type\":\"mediumText\",\"name\":\"about\",\"nullable\":true}},\"dropped\":[]}',NULL,'2025-10-04 19:37:22','2025-10-04 19:37:23'),(3,'xc_edcd102e05254e4db07e633ae6c18db6c','{\"blueprint_uuid\":\"edcd102e-0525-4e4d-b07e-633ae6c18db6\",\"blueprint_type\":\"stream\",\"multisite_sync\":false}','{\"active\":{\"content\":{\"type\":\"mediumText\",\"name\":\"content\",\"nullable\":true},\"author_id\":{\"type\":\"integer\",\"name\":\"author_id\",\"autoIncrement\":false,\"unsigned\":true,\"nullable\":true},\"featured_text\":{\"type\":\"mediumText\",\"name\":\"featured_text\",\"nullable\":true},\"gallery_media\":{\"type\":\"mediumText\",\"name\":\"gallery_media\",\"nullable\":true}},\"dropped\":[]}',NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(4,'xc_85e471d209b94f3da63b1ae9d92d2879c','{\"blueprint_uuid\":\"85e471d2-09b9-4f3d-a63b-1ae9d92d2879\",\"blueprint_type\":\"entry\",\"multisite_sync\":false}','{\"active\":{\"slug\":{\"type\":\"text\",\"name\":\"slug\",\"nullable\":true}},\"dropped\":[]}',NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(5,'xc_339b11b769ad43c49be16953e7738827c','{\"blueprint_uuid\":\"339b11b7-69ad-43c4-9be1-6953e7738827\",\"blueprint_type\":\"structure\",\"multisite_sync\":false}','{\"active\":{\"content\":{\"type\":\"mediumText\",\"name\":\"content\",\"nullable\":true},\"show_in_toc\":{\"type\":\"boolean\",\"name\":\"show_in_toc\",\"nullable\":true},\"summary_text\":{\"type\":\"mediumText\",\"name\":\"summary_text\",\"nullable\":true}},\"dropped\":[]}',NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(6,'xc_a63fabaf7c0b4c74b36f7abf1a3ad1c1c','{\"blueprint_uuid\":\"a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1\",\"blueprint_type\":\"single\",\"multisite_sync\":false}','{\"active\":[],\"dropped\":[]}',NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(7,'xc_sitestaffboardheroc','{\"blueprint_uuid\":\"site-staff-board-hero\",\"blueprint_type\":\"single\",\"multisite_sync\":false}','{\"active\":{\"title\":{\"type\":\"text\",\"name\":\"title\",\"nullable\":true},\"subtitle\":{\"type\":\"text\",\"name\":\"subtitle\",\"nullable\":true},\"intro\":{\"type\":\"mediumText\",\"name\":\"intro\",\"nullable\":true},\"cta_text\":{\"type\":\"text\",\"name\":\"cta_text\",\"nullable\":true},\"cta_url\":{\"type\":\"text\",\"name\":\"cta_url\",\"nullable\":true},\"cta_new_tab\":{\"type\":\"boolean\",\"name\":\"cta_new_tab\",\"nullable\":true}},\"dropped\":[]}',NULL,'2026-01-07 04:51:17','2026-01-07 04:51:17'),(8,'xc_sitepfltpagec','{\"blueprint_uuid\":\"site-pflt-page\",\"blueprint_type\":\"single\",\"multisite_sync\":false}','{\"active\":{\"intro\":{\"type\":\"mediumText\",\"name\":\"intro\",\"nullable\":true},\"section_a_title\":{\"type\":\"text\",\"name\":\"section_a_title\",\"nullable\":true},\"section_a_body\":{\"type\":\"mediumText\",\"name\":\"section_a_body\",\"nullable\":true},\"section_b_title\":{\"type\":\"text\",\"name\":\"section_b_title\",\"nullable\":true},\"section_b_body\":{\"type\":\"mediumText\",\"name\":\"section_b_body\",\"nullable\":true},\"provide_title\":{\"type\":\"text\",\"name\":\"provide_title\",\"nullable\":true},\"provide_list\":{\"type\":\"mediumText\",\"name\":\"provide_list\",\"nullable\":true},\"cta_text\":{\"type\":\"text\",\"name\":\"cta_text\",\"nullable\":true},\"cta_url\":{\"type\":\"text\",\"name\":\"cta_url\",\"nullable\":true},\"cta_new_tab\":{\"type\":\"boolean\",\"name\":\"cta_new_tab\",\"nullable\":true}},\"dropped\":[]}',NULL,'2026-01-08 01:08:08','2026-01-08 01:08:08');
;






DROP TABLE IF EXISTS "tailor_global_joins";
;
;
CREATE TABLE "tailor_global_joins" (
  "parent_id" int DEFAULT NULL,
  "relation_id" int DEFAULT NULL,
  "relation_type" varchar(255)nicode_ci DEFAULT NULL,
  "field_name" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
);
;






;
;






DROP TABLE IF EXISTS "tailor_global_repeaters";
;
;
CREATE TABLE "tailor_global_repeaters" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "host_id" int DEFAULT NULL,
  "host_field" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "content_value" mediumtextnicode_ci,
  "content_spawn_path" textnicode_ci,
  "parent_id" int DEFAULT NULL,
  "sort_order" int DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "tailor_globals";
;
;
CREATE TABLE "tailor_globals" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "site_id" int DEFAULT NULL,
  "site_root_id" int DEFAULT NULL,
  "blueprint_uuid" varchar(255)nicode_ci DEFAULT NULL,
  "content" longtextnicode_ci,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "tailor_preview_tokens";
;
;
CREATE TABLE "tailor_preview_tokens" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "site_id" int DEFAULT NULL,
  "route" mediumtextnicode_ci,
  "token" varchar(255)nicode_ci DEFAULT NULL,
  "count_use" int NOT NULL DEFAULT '0',
  "count_limit" int NOT NULL DEFAULT '0',
  "created_user_id" int unsigned DEFAULT NULL,
  "expired_at" timestamp NULL DEFAULT NULL,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "tailor_preview_tokens" VALUES (1,NULL,'{\"uri\":\"\\/about\",\"id\":1}','z5vxce62luBqXpHTQ9Vju4Mr2XpnFtuV',4,0,1,'2025-10-06 19:44:02',NULL,'2025-10-04 19:44:02','2025-10-04 21:46:17');
;






DROP TABLE IF EXISTS "xc_339b11b769ad43c49be16953e7738827c";
;
;
CREATE TABLE "xc_339b11b769ad43c49be16953e7738827c" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "site_id" int DEFAULT NULL,
  "site_root_id" int DEFAULT NULL,
  "blueprint_uuid" varchar(255)nicode_ci DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "title" varchar(255)nicode_ci DEFAULT NULL,
  "slug" varchar(255)nicode_ci DEFAULT NULL,
  "is_enabled" tinyint(1) DEFAULT NULL,
  "published_at" timestamp NULL DEFAULT NULL,
  "published_at_date" timestamp NULL DEFAULT NULL,
  "expired_at" timestamp NULL DEFAULT NULL,
  "draft_mode" int NOT NULL DEFAULT '1',
  "primary_id" int unsigned DEFAULT NULL,
  "primary_attrs" mediumtextnicode_ci,
  "is_version" tinyint(1) NOT NULL DEFAULT '0',
  "fullslug" varchar(255)nicode_ci DEFAULT NULL,
  "parent_id" int DEFAULT NULL,
  "nest_left" int DEFAULT NULL,
  "nest_right" int DEFAULT NULL,
  "nest_depth" int DEFAULT NULL,
  "content" mediumtextnicode_ci,
  "show_in_toc" tinyint(1) DEFAULT NULL,
  "summary_text" mediumtextnicode_ci,
  "created_user_id" int unsigned DEFAULT NULL,
  "updated_user_id" int unsigned DEFAULT NULL,
  "deleted_user_id" int unsigned DEFAULT NULL,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "xc_339b11b769ad43c49be16953e7738827c" VALUES (1,1,1,'339b11b7-69ad-43c4-9be1-6953e7738827',NULL,'Our Locations','our-locations',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,'our-locations',NULL,NULL,NULL,NULL,'<p>The term location generally implies a higher degree of certainty than place, the latter often indicating an entity with an ambiguous boundary, relying more on human or social attributes of place identity and sense of place than on geometry. An absolute location can be designated using a specific pairing of latitude and longitude in a Cartesian coordinate grid (for example, a spherical coordinate system or an ellipsoid-based system such as the World Geodetic System) or similar methods. For instance, the position of Lake Maracaibo in Venezuela can be expressed using the coordinate system as the location 9.80°N (latitude), 71.56°W (longitude).</p>',1,'In geography, location or place are used to denote a region (point, line, or area) on Earth\'s surface or elsewhere.',NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(2,1,2,'339b11b7-69ad-43c4-9be1-6953e7738827',NULL,'Canberra','canberra',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,'our-locations/canberra',1,NULL,NULL,NULL,'<p>Unusual among Australian cities, it is an entirely planned city. The city is located at the northern end of the Australian Capital Territory[11] at the northern tip of the Australian Alps, the country\'s highest mountain range. As of June 2020, Canberra\'s estimated population was 431,380.[12]</p><p>The area chosen for the capital had been inhabited by Indigenous Australians for up to 21,000 years,[13] with the principal group being the Ngunnawal people. European settlement commenced in the first half of the 19th century, as evidenced by surviving landmarks such as St John\'s Anglican Church and Blundells Cottage. On 1 January 1901, federation of the colonies of Australia was achieved. Following a long dispute over whether Sydney or Melbourne should be the national capital,[14] a compromise was reached: the new capital would be built in New South Wales, so long as it was at least 100 miles (160 km) from Sydney. The capital city was founded and formally named as Canberra in 1913. A blueprint by American architects Walter Burley Griffin and Marion Mahony Griffin was selected after an international design contest, and construction commenced in 1913.[15] The Griffins\' plan featured geometric motifs and was centred on axes aligned with significant topographical landmarks such as Black Mountain, Mount Ainslie, Capital Hill and City Hill. Canberra\'s mountainous location makes it the only mainland Australian city where snow-capped mountains can be seen in winter; although snow in the city itself is rare.</p><p>As the seat of the Government of Australia, Canberra is home to many important institutions of the federal government, national monuments and museums. This includes Parliament House, Government House, the High Court and the headquarters of numerous government agencies. It is the location of many social and cultural institutions of national significance such as the Australian War Memorial, the Australian National University, the Royal Australian Mint, the Australian Institute of Sport, the National Gallery, the National Museum and the National Library. The city is home to many important institutions of the Australian Defence Force including the Royal Military College Duntroon and the Australian Defence Force Academy. It hosts all foreign embassies in Australia as well as regional headquarters of many international organisations, not-for-profit groups, lobbying groups and professional associations.</p>',1,'Canberra (/ˈkænbərə/ KAN-bə-rə) is the capital city of Australia. Founded following the federation of the colonies of Australia as the seat of government for the new nation, it is Australia\'s largest inland city and the eighth-largest city overall.',NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(3,1,3,'339b11b7-69ad-43c4-9be1-6953e7738827',NULL,'Sydney','sydney',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,'our-locations/sydney',1,NULL,NULL,NULL,'<p>Located on Australia\'s east coast, the metropolis surrounds Port Jackson and extends about 70 km (43.5 mi) on its periphery towards the Blue Mountains to the west, Hawkesbury to the north, the Royal National Park to the south and Macarthur to the south-west. Sydney is made up of 658 suburbs, spread across 33 local government areas. Residents of the city are known as \"Sydneysiders\". As of June 2020, Sydney\'s estimated metropolitan population was 5,361,466, meaning the city is home to approximately 66% of the state\'s population. Nicknames of the city include the \'Emerald City\' and the \'Harbour City\'.</p><p>Indigenous Australians have inhabited the Sydney area for at least 30,000 years, and thousands of Aboriginal engravings remain throughout the region. During his first Pacific voyage in 1770, Lieutenant James Cook and his crew became the first Europeans to chart the eastern coast of Australia, making landfall at Botany Bay. In 1788, the First Fleet of convicts, led by Arthur Phillip, founded Sydney as a British penal colony, the first European settlement in Australia. After World War II, it experienced mass migration and became one of the most multicultural cities in the world. Furthermore, 45.4% of the population reported having been born overseas, and the city has the third-largest foreign-born population of any city in the world after London and New York City.</p><p>Despite being one of the most expensive cities in the world, Sydney frequently ranks in the top ten most liveable cities in the world. It is classified as an Alpha global city by the Globalization and World Cities Research Network, indicating its influence in the region and throughout the world. Ranked eleventh in the world for economic opportunity, Sydney has an advanced market economy with strengths in finance, manufacturing and tourism. Established in 1850, the University of Sydney was Australia\'s first university and is regarded as one of the world\'s leading universities.</p>',1,'Sydney is the capital city of the state of New South Wales, and the most populous city in Australia and Oceania.',NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(4,1,4,'339b11b7-69ad-43c4-9be1-6953e7738827',NULL,'Vancouver','vancouver',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,'our-locations/vancouver',1,NULL,NULL,NULL,'<p>As the most populous city in the province, the 2021 census recorded 662,248 people in the city, up from 631,486 in 2016. The Greater Vancouver area had a population of 2,642,825 in 2021, making it the third-largest metropolitan area in Canada. Vancouver has the highest population density in Canada, with over 5,400 people per square kilometre. Vancouver is one of the most ethnically and linguistically diverse cities in Canada: 52 percent of its residents are not native English speakers, 48.9 percent are native speakers of neither English nor French, and 50.6 percent of residents belong to visible minority groups.</p><p>Vancouver is one of the most livable cities in Canada and in the world. In terms of housing affordability, Vancouver is also one of the most expensive cities in Canada and in the world. Vancouver plans to become the greenest city in the world. Vancouverism is the city\'s urban planning design philosophy.</p><p>Indigenous settlement of Vancouver began more than 10,000 years ago, and the city is on the traditional and unceded territories of the Squamish, Musqueam, and Tsleil-Waututh (Burrard) peoples. The beginnings of the modern city, which was originally named Gastown, grew around the site of a makeshift tavern on the western edges of Hastings Mill that was built on July 1, 1867, and owned by proprietor Gassy Jack. The original site is marked by the Gastown steam clock. Gastown then formally registered as a townsite dubbed Granville, Burrard Inlet. The city was renamed \"Vancouver\" in 1886, through a deal with the Canadian Pacific Railway (CPR). The Canadian Pacific transcontinental railway was extended to the city by 1887. The city\'s large natural seaport on the Pacific Ocean became a vital link in the trade between Asia-Pacific, East Asia, Europe, and Eastern Canada.</p>',1,'Vancouver is a major city in western Canada, located in the Lower Mainland region of British Columbia.',NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(5,1,5,'339b11b7-69ad-43c4-9be1-6953e7738827',NULL,'Knowledge Base','knowledge-base',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,'our-locations/knowledge-base',NULL,NULL,NULL,NULL,'<p>Knowledge Base</p>',1,'',NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23');
;






DROP TABLE IF EXISTS "xc_339b11b769ad43c49be16953e7738827j";
;
;
CREATE TABLE "xc_339b11b769ad43c49be16953e7738827j" (
  "parent_id" int DEFAULT NULL,
  "relation_id" int DEFAULT NULL,
  "relation_type" varchar(255)nicode_ci DEFAULT NULL,
  "field_name" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
);
;






;
;






DROP TABLE IF EXISTS "xc_339b11b769ad43c49be16953e7738827r";
;
;
CREATE TABLE "xc_339b11b769ad43c49be16953e7738827r" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "host_id" int DEFAULT NULL,
  "host_field" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "content_value" mediumtextnicode_ci,
  "content_spawn_path" textnicode_ci,
  "parent_id" int DEFAULT NULL,
  "sort_order" int DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "xc_339b11b769ad43c49be16953e7738827r" VALUES (1,2,'external_links',NULL,NULL,'{\"link_text\":\"Canberra travel guide from Wikivoyage\",\"link_url\":\"https:\\/\\/en.wikivoyage.org\\/wiki\\/Canberra\"}','Tailor\\Models\\EntryRecord@339b11b7-69ad-43c4-9be1-6953e7738827.external_links',NULL,1,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(2,2,'external_links',NULL,NULL,'{\"link_text\":\"Official Tourism Website\",\"link_url\":\"https:\\/\\/visitcanberra.com.au\\/\"}','Tailor\\Models\\EntryRecord@339b11b7-69ad-43c4-9be1-6953e7738827.external_links',NULL,2,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(3,2,'external_links',NULL,NULL,'{\"link_text\":\"Canberra 100 – Celebrating Canberra\'s 100th anniversary\",\"link_url\":\"https:\\/\\/www.canberra100.com.au\\/\"}','Tailor\\Models\\EntryRecord@339b11b7-69ad-43c4-9be1-6953e7738827.external_links',NULL,3,'2025-10-04 19:37:23','2025-10-04 19:37:23');
;






DROP TABLE IF EXISTS "xc_6947ff28b66047d7924024ca6d58aeaec";
;
;
CREATE TABLE "xc_6947ff28b66047d7924024ca6d58aeaec" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "site_id" int DEFAULT NULL,
  "site_root_id" int DEFAULT NULL,
  "blueprint_uuid" varchar(255)nicode_ci DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "title" varchar(255)nicode_ci DEFAULT NULL,
  "slug" varchar(255)nicode_ci DEFAULT NULL,
  "is_enabled" tinyint(1) DEFAULT NULL,
  "published_at" timestamp NULL DEFAULT NULL,
  "published_at_date" timestamp NULL DEFAULT NULL,
  "expired_at" timestamp NULL DEFAULT NULL,
  "draft_mode" int NOT NULL DEFAULT '1',
  "primary_id" int unsigned DEFAULT NULL,
  "primary_attrs" mediumtextnicode_ci,
  "is_version" tinyint(1) NOT NULL DEFAULT '0',
  "avatar" mediumtextnicode_ci,
  "email" textnicode_ci,
  "role" textnicode_ci,
  "about" mediumtextnicode_ci,
  "created_user_id" int unsigned DEFAULT NULL,
  "updated_user_id" int unsigned DEFAULT NULL,
  "deleted_user_id" int unsigned DEFAULT NULL,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "xc_6947ff28b66047d7924024ca6d58aeaec" VALUES (1,1,1,'6947ff28-b660-47d7-9240-24ca6d58aeae',NULL,'John Smith','john-smith',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,NULL,'john.smith@techinnovators.ltd','Manager','Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.',NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(2,1,2,'6947ff28-b660-47d7-9240-24ca6d58aeae',NULL,'Jane Doe','jane-doe',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,NULL,'jane.doe@devsolutions.ltd','Lead Developer','Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.',NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23');
;






DROP TABLE IF EXISTS "xc_6947ff28b66047d7924024ca6d58aeaej";
;
;
CREATE TABLE "xc_6947ff28b66047d7924024ca6d58aeaej" (
  "parent_id" int DEFAULT NULL,
  "relation_id" int DEFAULT NULL,
  "relation_type" varchar(255)nicode_ci DEFAULT NULL,
  "field_name" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
);
;






;
;






DROP TABLE IF EXISTS "xc_6947ff28b66047d7924024ca6d58aeaer";
;
;
CREATE TABLE "xc_6947ff28b66047d7924024ca6d58aeaer" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "host_id" int DEFAULT NULL,
  "host_field" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "content_value" mediumtextnicode_ci,
  "content_spawn_path" textnicode_ci,
  "parent_id" int DEFAULT NULL,
  "sort_order" int DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "xc_6947ff28b66047d7924024ca6d58aeaer" VALUES (1,1,'social_links',NULL,NULL,'{\"platform\":\"twitter\",\"url\":\"https:\\/\\/twitter.com\\/octobercms\"}','Tailor\\Models\\EntryRecord@6947ff28-b660-47d7-9240-24ca6d58aeae.social_links',NULL,1,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(2,1,'social_links',NULL,NULL,'{\"platform\":\"youtube\",\"url\":\"https:\\/\\/www.youtube.com\\/c\\/OctoberCMSOfficial\"}','Tailor\\Models\\EntryRecord@6947ff28-b660-47d7-9240-24ca6d58aeae.social_links',NULL,2,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(3,1,'social_links',NULL,NULL,'{\"platform\":\"facebook\",\"url\":\"https:\\/\\/facebook.com\\/octobercms\"}','Tailor\\Models\\EntryRecord@6947ff28-b660-47d7-9240-24ca6d58aeae.social_links',NULL,3,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(4,1,'social_links',NULL,NULL,'{\"platform\":\"linkedin\",\"url\":\"https:\\/\\/www.linkedin.com\\/company\\/october-cms\\/\"}','Tailor\\Models\\EntryRecord@6947ff28-b660-47d7-9240-24ca6d58aeae.social_links',NULL,4,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(5,2,'social_links',NULL,NULL,'{\"platform\":\"twitter\",\"url\":\"https:\\/\\/twitter.com\\/octobercms\"}','Tailor\\Models\\EntryRecord@6947ff28-b660-47d7-9240-24ca6d58aeae.social_links',NULL,1,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(6,2,'social_links',NULL,NULL,'{\"platform\":\"youtube\",\"url\":\"https:\\/\\/www.youtube.com\\/c\\/OctoberCMSOfficial\"}','Tailor\\Models\\EntryRecord@6947ff28-b660-47d7-9240-24ca6d58aeae.social_links',NULL,2,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(7,2,'social_links',NULL,NULL,'{\"platform\":\"facebook\",\"url\":\"https:\\/\\/facebook.com\\/octobercms\"}','Tailor\\Models\\EntryRecord@6947ff28-b660-47d7-9240-24ca6d58aeae.social_links',NULL,3,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(8,2,'social_links',NULL,NULL,'{\"platform\":\"linkedin\",\"url\":\"https:\\/\\/www.linkedin.com\\/company\\/october-cms\\/\"}','Tailor\\Models\\EntryRecord@6947ff28-b660-47d7-9240-24ca6d58aeae.social_links',NULL,4,'2025-10-04 19:37:23','2025-10-04 19:37:23');
;






DROP TABLE IF EXISTS "xc_85e471d209b94f3da63b1ae9d92d2879c";
;
;
CREATE TABLE "xc_85e471d209b94f3da63b1ae9d92d2879c" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "site_id" int DEFAULT NULL,
  "site_root_id" int DEFAULT NULL,
  "blueprint_uuid" varchar(255)nicode_ci DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "title" varchar(255)nicode_ci DEFAULT NULL,
  "slug" varchar(255)nicode_ci DEFAULT NULL,
  "is_enabled" tinyint(1) DEFAULT NULL,
  "published_at" timestamp NULL DEFAULT NULL,
  "published_at_date" timestamp NULL DEFAULT NULL,
  "expired_at" timestamp NULL DEFAULT NULL,
  "draft_mode" int NOT NULL DEFAULT '1',
  "primary_id" int unsigned DEFAULT NULL,
  "primary_attrs" mediumtextnicode_ci,
  "is_version" tinyint(1) NOT NULL DEFAULT '0',
  "created_user_id" int unsigned DEFAULT NULL,
  "updated_user_id" int unsigned DEFAULT NULL,
  "deleted_user_id" int unsigned DEFAULT NULL,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "xc_85e471d209b94f3da63b1ae9d92d2879c" VALUES (1,1,1,'85e471d2-09b9-4f3d-a63b-1ae9d92d2879','regular_menu','Footer Menu','footer-nav',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(2,1,2,'85e471d2-09b9-4f3d-a63b-1ae9d92d2879','sitemap_menu','Sitemap','sitemap',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23');
;






DROP TABLE IF EXISTS "xc_85e471d209b94f3da63b1ae9d92d2879j";
;
;
CREATE TABLE "xc_85e471d209b94f3da63b1ae9d92d2879j" (
  "parent_id" int DEFAULT NULL,
  "relation_id" int DEFAULT NULL,
  "relation_type" varchar(255)nicode_ci DEFAULT NULL,
  "field_name" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
);
;






;
;






DROP TABLE IF EXISTS "xc_85e471d209b94f3da63b1ae9d92d2879r";
;
;
CREATE TABLE "xc_85e471d209b94f3da63b1ae9d92d2879r" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "host_id" int DEFAULT NULL,
  "host_field" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "content_value" mediumtextnicode_ci,
  "content_spawn_path" textnicode_ci,
  "parent_id" int DEFAULT NULL,
  "sort_order" int DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "xc_85e471d209b94f3da63b1ae9d92d2879r" VALUES (1,1,'items',NULL,NULL,'{\"title\":\"Company\",\"reference\":\"\",\"is_hidden\":\"0\",\"code\":\"company\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:regular_menu.items',NULL,1,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(2,1,'items',NULL,NULL,'{\"title\":\"Blog\",\"reference\":\"october:\\/\\/cms-page@link\\/blog\\/index?title=Blog+Homepage+%28blog%2Findex%29\",\"is_hidden\":\"0\",\"code\":\"blog\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:regular_menu.items',1,2,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(3,1,'items',NULL,NULL,'{\"title\":\"Technology\",\"reference\":\"\",\"is_hidden\":\"0\",\"code\":\"technology\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:regular_menu.items',NULL,2,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(4,1,'items',NULL,NULL,'{\"title\":\"Wiki\",\"reference\":\"october:\\/\\/cms-page@link\\/wiki\\/index?title=Wiki+Docs+Demo+%28wiki%2Findex%29\",\"is_hidden\":\"0\",\"code\":\"wiki\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:regular_menu.items',1,3,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(5,1,'items',NULL,NULL,'{\"title\":\"AJAX Demo\",\"reference\":\"october:\\/\\/cms-page@link\\/ajax?title=AJAX+Framework+%28ajax%29\",\"is_hidden\":\"0\",\"code\":\"ajax-demo\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:regular_menu.items',3,3,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(6,1,'items',NULL,NULL,'{\"title\":\"October CMS\",\"reference\":\"\",\"is_hidden\":\"0\",\"code\":\"october-cms\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:regular_menu.items',NULL,3,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(7,1,'items',NULL,NULL,'{\"title\":\"About\",\"reference\":\"october:\\/\\/cms-page@link\\/about?title=About+Page+%28about%29\",\"is_hidden\":\"0\",\"code\":\"about\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:regular_menu.items',1,4,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(8,1,'items',NULL,NULL,'{\"title\":\"Components Demo\",\"reference\":\"october:\\/\\/cms-page@link\\/components?title=Components+Demo+%28components%29\",\"is_hidden\":\"0\",\"code\":\"components-demo\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:regular_menu.items',3,4,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(9,1,'items',NULL,NULL,'{\"title\":\"Documentation\",\"reference\":\"https:\\/\\/docs.octobercms.com\\/\",\"is_hidden\":\"0\",\"code\":\"documentation\",\"css_class\":\"\",\"is_external\":\"1\",\"nesting\":\"0\",\"replace\":\"0\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:regular_menu.items',6,4,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(10,1,'items',NULL,NULL,'{\"title\":\"Contact\",\"reference\":\"october:\\/\\/cms-page@link\\/contact?title=Contact+Us+%28contact%29\",\"is_hidden\":\"0\",\"code\":\"contact\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:regular_menu.items',1,5,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(11,1,'items',NULL,NULL,'{\"title\":\"Buy a License\",\"reference\":\"https:\\/\\/octobercms.com\\/pricing\",\"is_hidden\":\"0\",\"code\":\"buy-license\",\"css_class\":\"\",\"is_external\":\"1\",\"nesting\":\"0\",\"replace\":\"0\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:regular_menu.items',6,5,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(12,1,'items',NULL,NULL,'{\"title\":\"YouTube Channel\",\"reference\":\"https:\\/\\/www.youtube.com\\/c\\/OctoberCMSOfficial\",\"is_hidden\":\"0\",\"code\":\"youtube-channel\",\"css_class\":\"\",\"is_external\":\"1\",\"nesting\":\"0\",\"replace\":\"0\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:regular_menu.items',6,6,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(13,2,'sitemap_items',NULL,NULL,'{\"title\":\"Homepage\",\"reference\":\"october:\\/\\/cms-page@link\\/index?title=Demonstration+%28index%29\",\"is_hidden\":\"0\",\"code\":\"homepage\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\",\"priority\":\"0.1\",\"changefreq\":\"weekly\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:sitemap_menu.sitemap_items',NULL,1,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(14,2,'sitemap_items',NULL,NULL,'{\"title\":\"Blog\",\"reference\":\"october:\\/\\/cms-page@link\\/blog\\/index?title=Blog+Homepage+%28blog%2Findex%29\",\"is_hidden\":\"0\",\"code\":\"blog\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\",\"priority\":\"0.2\",\"changefreq\":\"always\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:sitemap_menu.sitemap_items',NULL,2,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(15,2,'sitemap_items',NULL,NULL,'{\"title\":\"Blog Posts\",\"reference\":\"october:\\/\\/list-entry-edcd102e-0525-4e4d-b07e-633ae6c18db6@link\\/?cms_page=blog%2Fpost\",\"is_hidden\":\"0\",\"code\":\"blog-posts\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\",\"priority\":\"0.3\",\"changefreq\":\"daily\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:sitemap_menu.sitemap_items',NULL,3,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(16,2,'sitemap_items',NULL,NULL,'{\"title\":\"Blog Categories\",\"reference\":\"october:\\/\\/list-entry-b022a74b-15e6-4c6b-9eb9-17efc5103543@link\\/?cms_page=blog%2Fcategory\",\"is_hidden\":\"0\",\"code\":\"blog-categories\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\",\"priority\":\"0.4\",\"changefreq\":\"weekly\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:sitemap_menu.sitemap_items',NULL,4,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(17,2,'sitemap_items',NULL,NULL,'{\"title\":\"Wiki\",\"reference\":\"october:\\/\\/cms-page@link\\/wiki\\/index?title=Wiki+Docs+Demo+%28wiki%2Findex%29\",\"is_hidden\":\"0\",\"code\":\"wiki\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\",\"priority\":\"0.2\",\"changefreq\":\"daily\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:sitemap_menu.sitemap_items',NULL,5,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(18,2,'sitemap_items',NULL,NULL,'{\"title\":\"All Articles\",\"reference\":\"october:\\/\\/list-entry-339b11b7-69ad-43c4-9be1-6953e7738827@link\\/?cms_page=wiki%2Farticle\",\"is_hidden\":\"0\",\"code\":\"all-articles\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"1\",\"replace\":\"0\",\"priority\":\"0.3\",\"changefreq\":\"daily\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:sitemap_menu.sitemap_items',NULL,6,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(19,2,'sitemap_items',NULL,NULL,'{\"title\":\"About\",\"reference\":\"october:\\/\\/cms-page@link\\/about?title=About+Page+%28about%29\",\"is_hidden\":\"0\",\"code\":\"about\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\",\"priority\":\"0.6\",\"changefreq\":\"weekly\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:sitemap_menu.sitemap_items',NULL,7,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(20,2,'sitemap_items',NULL,NULL,'{\"title\":\"Contact\",\"reference\":\"october:\\/\\/cms-page@link\\/contact?title=Contact+Us+%28contact%29\",\"is_hidden\":\"0\",\"code\":\"contact\",\"css_class\":\"\",\"is_external\":\"0\",\"nesting\":\"0\",\"replace\":\"0\",\"priority\":\"0.6\",\"changefreq\":\"weekly\"}','Tailor\\Models\\EntryRecord@85e471d2-09b9-4f3d-a63b-1ae9d92d2879:sitemap_menu.sitemap_items',NULL,8,'2025-10-04 19:37:23','2025-10-04 19:37:23');
;






DROP TABLE IF EXISTS "xc_a63fabaf7c0b4c74b36f7abf1a3ad1c1c";
;
;
CREATE TABLE "xc_a63fabaf7c0b4c74b36f7abf1a3ad1c1c" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "site_id" int DEFAULT NULL,
  "site_root_id" int DEFAULT NULL,
  "blueprint_uuid" varchar(255)nicode_ci DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "title" varchar(255)nicode_ci DEFAULT NULL,
  "slug" varchar(255)nicode_ci DEFAULT NULL,
  "is_enabled" tinyint(1) DEFAULT NULL,
  "published_at" timestamp NULL DEFAULT NULL,
  "published_at_date" timestamp NULL DEFAULT NULL,
  "expired_at" timestamp NULL DEFAULT NULL,
  "draft_mode" int NOT NULL DEFAULT '1',
  "primary_id" int unsigned DEFAULT NULL,
  "primary_attrs" mediumtextnicode_ci,
  "is_version" tinyint(1) NOT NULL DEFAULT '0',
  "created_user_id" int unsigned DEFAULT NULL,
  "updated_user_id" int unsigned DEFAULT NULL,
  "deleted_user_id" int unsigned DEFAULT NULL,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "xc_a63fabaf7c0b4c74b36f7abf1a3ad1c1c" VALUES (1,1,1,'a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1',NULL,'About Us','about-us',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,NULL,1,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:44:02');
;






DROP TABLE IF EXISTS "xc_a63fabaf7c0b4c74b36f7abf1a3ad1c1j";
;
;
CREATE TABLE "xc_a63fabaf7c0b4c74b36f7abf1a3ad1c1j" (
  "parent_id" int DEFAULT NULL,
  "relation_id" int DEFAULT NULL,
  "relation_type" varchar(255)nicode_ci DEFAULT NULL,
  "field_name" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
);
;






;
;






DROP TABLE IF EXISTS "xc_a63fabaf7c0b4c74b36f7abf1a3ad1c1r";
;
;
CREATE TABLE "xc_a63fabaf7c0b4c74b36f7abf1a3ad1c1r" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "host_id" int DEFAULT NULL,
  "host_field" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "content_value" mediumtextnicode_ci,
  "content_spawn_path" textnicode_ci,
  "parent_id" int DEFAULT NULL,
  "sort_order" int DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "xc_a63fabaf7c0b4c74b36f7abf1a3ad1c1r" VALUES (1,1,'blocks',NULL,'image_slice','{\"image\":\"\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:image_slice',NULL,1,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(2,1,'blocks',NULL,'paragraph_block','{\"title\":\"Outstanding performance\",\"content\":\"<p>Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione voluptatem sequi nesciunt. Neque porro quisquam est, qui dolorem ipsum quia dolor sit amet, consectetur, adipisci velit, sed quia non numquam eius modi tempora incidunt ut labore et dolore magnam aliquam quaerat voluptatem.<\\/p>\",\"image\":\"\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:paragraph_block',NULL,2,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(3,1,'blocks',NULL,'detailed_block','{\"title\":\"Why work with us\",\"content\":\"<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.<\\/p>\",\"list_items\":\"[{\\\"text\\\":\\\"Doloremque\\\"},{\\\"text\\\":\\\"Beatae vitae\\\"},{\\\"text\\\":\\\"Totam rem aperiam\\\"}]\",\"button_text\":\"Learn more about our process\",\"button_url\":\"https:\\/\\/octobercms.com\\/features\",\"image\":\"\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:detailed_block',NULL,3,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(4,1,'blocks',NULL,'scoreboard_metrics','[]','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:scoreboard_metrics',NULL,4,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(5,4,'metrics',NULL,NULL,'{\"number\":3912,\"description\":\"Sed ut perspiciatis\",\"icon\":\"notepad\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:scoreboard_metrics.metrics',NULL,1,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(6,4,'metrics',NULL,NULL,'{\"number\":223,\"description\":\"Nemo enim ipsam\",\"icon\":\"shield\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:scoreboard_metrics.metrics',NULL,2,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(7,4,'metrics',NULL,NULL,'{\"number\":863,\"description\":\"Nam libero tempore\",\"icon\":\"basket\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:scoreboard_metrics.metrics',NULL,3,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(8,4,'metrics',NULL,NULL,'{\"number\":865,\"description\":\"Et harum quidem rerum\",\"icon\":\"briefcase\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:scoreboard_metrics.metrics',NULL,4,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(9,1,'blocks',NULL,'team_leaders','[]','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders',NULL,5,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(10,9,'members',NULL,NULL,'{\"title\":\"Andy Anderson\",\"role\":\"Sales Manager\",\"description\":\"Ut enim ad minima veniam, quis nostrum exercitationem ullam corporis suscipit laboriosam.\",\"avatar\":\"\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members',NULL,1,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(11,10,'social_links',NULL,NULL,'{\"platform\":\"twitter\",\"url\":\"https:\\/\\/twitter.com\\/octobercms\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,1,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(12,10,'social_links',NULL,NULL,'{\"platform\":\"linkedin\",\"url\":\"https:\\/\\/www.linkedin.com\\/company\\/october-cms\\/\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,2,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(13,10,'social_links',NULL,NULL,'{\"platform\":\"facebook\",\"url\":\"https:\\/\\/facebook.com\\/octobercms\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,3,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(14,9,'members',NULL,NULL,'{\"title\":\"Bob Harris\",\"role\":\"Product Designer\",\"description\":\"Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque.\",\"avatar\":\"\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members',NULL,2,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(15,14,'social_links',NULL,NULL,'{\"platform\":\"twitter\",\"url\":\"https:\\/\\/twitter.com\\/octobercms\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,1,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(16,14,'social_links',NULL,NULL,'{\"platform\":\"youtube\",\"url\":\"https:\\/\\/www.youtube.com\\/c\\/OctoberCMSOfficial\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,2,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(17,14,'social_links',NULL,NULL,'{\"platform\":\"dribbble\",\"url\":\"https:\\/\\/www.dribbble.com\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,3,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(18,14,'social_links',NULL,NULL,'{\"platform\":\"facebook\",\"url\":\"https:\\/\\/facebook.com\\/octobercms\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,4,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(19,9,'members',NULL,NULL,'{\"title\":\"Ann Lewis\",\"role\":\"Marketing Manager\",\"description\":\"Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla.\",\"avatar\":\"\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members',NULL,3,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(20,19,'social_links',NULL,NULL,'{\"platform\":\"twitter\",\"url\":\"https:\\/\\/twitter.com\\/octobercms\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,1,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(21,19,'social_links',NULL,NULL,'{\"platform\":\"linkedin\",\"url\":\"https:\\/\\/www.linkedin.com\\/company\\/october-cms\\/\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,2,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(22,19,'social_links',NULL,NULL,'{\"platform\":\"facebook\",\"url\":\"https:\\/\\/facebook.com\\/octobercms\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,3,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(23,9,'members',NULL,NULL,'{\"title\":\"Christina Thompson\",\"role\":\"System Analyst\",\"description\":\"Et harum quidem rerum facilis est et expedita distinctio.\",\"avatar\":\"\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members',NULL,4,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(24,23,'social_links',NULL,NULL,'{\"platform\":\"twitter\",\"url\":\"https:\\/\\/twitter.com\\/octobercms\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,1,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(25,23,'social_links',NULL,NULL,'{\"platform\":\"youtube\",\"url\":\"https:\\/\\/www.youtube.com\\/c\\/OctoberCMSOfficial\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,2,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(26,23,'social_links',NULL,NULL,'{\"platform\":\"dribbble\",\"url\":\"https:\\/\\/www.dribbble.com\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,3,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(27,23,'social_links',NULL,NULL,'{\"platform\":\"facebook\",\"url\":\"https:\\/\\/facebook.com\\/octobercms\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,4,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(28,9,'members',NULL,NULL,'{\"title\":\"John Smith\",\"role\":\"President\",\"description\":\"Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium.\",\"avatar\":\"\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members',NULL,5,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(29,28,'social_links',NULL,NULL,'{\"platform\":\"dribbble\",\"url\":\"https:\\/\\/www.dribbble.com\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,1,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(30,28,'social_links',NULL,NULL,'{\"platform\":\"linkedin\",\"url\":\"https:\\/\\/www.linkedin.com\\/company\\/october-cms\\/\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,2,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(31,28,'social_links',NULL,NULL,'{\"platform\":\"youtube\",\"url\":\"https:\\/\\/www.youtube.com\\/c\\/OctoberCMSOfficial\"}','Tailor\\Models\\EntryRecord@a63fabaf-7c0b-4c74-b36f-7abf1a3ad1c1.blocks:team_leaders.members.social_links',NULL,3,'2025-10-04 19:37:23','2025-10-04 19:37:23');
;






DROP TABLE IF EXISTS "xc_b022a74b15e64c6b9eb917efc5103543c";
;
;
CREATE TABLE "xc_b022a74b15e64c6b9eb917efc5103543c" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "site_id" int DEFAULT NULL,
  "site_root_id" int DEFAULT NULL,
  "blueprint_uuid" varchar(255)nicode_ci DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "title" varchar(255)nicode_ci DEFAULT NULL,
  "slug" varchar(255)nicode_ci DEFAULT NULL,
  "is_enabled" tinyint(1) DEFAULT NULL,
  "published_at" timestamp NULL DEFAULT NULL,
  "published_at_date" timestamp NULL DEFAULT NULL,
  "expired_at" timestamp NULL DEFAULT NULL,
  "draft_mode" int NOT NULL DEFAULT '1',
  "primary_id" int unsigned DEFAULT NULL,
  "primary_attrs" mediumtextnicode_ci,
  "is_version" tinyint(1) NOT NULL DEFAULT '0',
  "fullslug" varchar(255)nicode_ci DEFAULT NULL,
  "parent_id" int DEFAULT NULL,
  "nest_left" int DEFAULT NULL,
  "nest_right" int DEFAULT NULL,
  "nest_depth" int DEFAULT NULL,
  "description" textnicode_ci,
  "created_user_id" int unsigned DEFAULT NULL,
  "updated_user_id" int unsigned DEFAULT NULL,
  "deleted_user_id" int unsigned DEFAULT NULL,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "xc_b022a74b15e64c6b9eb917efc5103543c" VALUES (1,1,1,'b022a74b-15e6-4c6b-9eb9-17efc5103543',NULL,'Announcements','announcements',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,'At vero eos et accusamus et iusto odio dignissimos ducimus qui blanditiis praesentium voluptatum deleniti atque corrupti quos dolores et quas molestias excepturi sint occaecati cupiditate non provident, similique sunt in culpa qui officia deserunt molliti',NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(2,1,2,'b022a74b-15e6-4c6b-9eb9-17efc5103543',NULL,'News','news',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,'Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione voluptatem sequi nesciunt.',NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(3,1,3,'b022a74b-15e6-4c6b-9eb9-17efc5103543',NULL,'Startup Ideas','startup-ideas',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,'Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proide',NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(4,1,4,'b022a74b-15e6-4c6b-9eb9-17efc5103543',NULL,'Updates','updates',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,'At vero eos et accusamus et iusto odio dignissimos ducimus qui blanditiis praesentium voluptatum deleniti atque corrupti quos dolores et quas molestias excepturi sint occaecati cupiditate non provident, similique sunt in culpa qui officia deserunt molliti',NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(5,1,5,'b022a74b-15e6-4c6b-9eb9-17efc5103543',NULL,'Automation','automation',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.',NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23');
;






DROP TABLE IF EXISTS "xc_b022a74b15e64c6b9eb917efc5103543j";
;
;
CREATE TABLE "xc_b022a74b15e64c6b9eb917efc5103543j" (
  "parent_id" int DEFAULT NULL,
  "relation_id" int DEFAULT NULL,
  "relation_type" varchar(255)nicode_ci DEFAULT NULL,
  "field_name" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
);
;






;
;






DROP TABLE IF EXISTS "xc_b022a74b15e64c6b9eb917efc5103543r";
;
;
CREATE TABLE "xc_b022a74b15e64c6b9eb917efc5103543r" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "host_id" int DEFAULT NULL,
  "host_field" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "content_value" mediumtextnicode_ci,
  "content_spawn_path" textnicode_ci,
  "parent_id" int DEFAULT NULL,
  "sort_order" int DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "xc_edcd102e05254e4db07e633ae6c18db6c";
;
;
CREATE TABLE "xc_edcd102e05254e4db07e633ae6c18db6c" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "site_id" int DEFAULT NULL,
  "site_root_id" int DEFAULT NULL,
  "blueprint_uuid" varchar(255)nicode_ci DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "title" varchar(255)nicode_ci DEFAULT NULL,
  "slug" varchar(255)nicode_ci DEFAULT NULL,
  "is_enabled" tinyint(1) DEFAULT NULL,
  "published_at" timestamp NULL DEFAULT NULL,
  "published_at_date" timestamp NULL DEFAULT NULL,
  "expired_at" timestamp NULL DEFAULT NULL,
  "draft_mode" int NOT NULL DEFAULT '1',
  "primary_id" int unsigned DEFAULT NULL,
  "primary_attrs" mediumtextnicode_ci,
  "is_version" tinyint(1) NOT NULL DEFAULT '0',
  "published_at_day" int DEFAULT NULL,
  "published_at_month" int DEFAULT NULL,
  "published_at_year" int DEFAULT NULL,
  "content" mediumtextnicode_ci,
  "author_id" int unsigned DEFAULT NULL,
  "featured_text" mediumtextnicode_ci,
  "gallery_media" mediumtextnicode_ci,
  "created_user_id" int unsigned DEFAULT NULL,
  "updated_user_id" int unsigned DEFAULT NULL,
  "deleted_user_id" int unsigned DEFAULT NULL,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "xc_edcd102e05254e4db07e633ae6c18db6c" VALUES (1,1,1,'edcd102e-0525-4e4d-b07e-633ae6c18db6','regular_post','Consectetur adipiscing elit','consectetur-adipiscing-elit',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,NULL,NULL,NULL,'<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.</p><p>Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione voluptatem sequi nesciunt. Neque porro quisquam est, qui dolorem ipsum quia dolor sit amet, consectetur, adipisci velit, sed quia non numquam eius modi tempora incidunt ut labore et dolore magnam aliquam quaerat voluptatem. Ut enim ad minima veniam, quis nostrum exercitationem ullam corporis suscipit laboriosam, nisi ut aliquid ex ea commodi consequatur? Quis autem vel eum iure reprehenderit qui in ea voluptate velit esse quam nihil molestiae consequatur, vel illum qui dolorem eum fugiat quo voluptas nulla pariatur?</p>',1,'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.',NULL,NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23'),(2,1,2,'edcd102e-0525-4e4d-b07e-633ae6c18db6','regular_post','Nemo enim ipsam','nemo-enim-ipsam',1,NULL,'2025-10-04 19:37:23',NULL,1,NULL,NULL,0,NULL,NULL,NULL,'<p>Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.</p><p>Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos qui ratione voluptatem sequi nesciunt. Neque porro quisquam est, qui dolorem ipsum quia dolor sit amet, consectetur, adipisci velit, sed quia non numquam eius modi tempora incidunt ut labore et dolore magnam aliquam quaerat voluptatem. Ut enim ad minima veniam, quis nostrum exercitationem ullam corporis suscipit laboriosam, nisi ut aliquid ex ea commodi consequatur? Quis autem vel eum iure reprehenderit qui in ea voluptate velit esse quam nihil molestiae consequatur, vel illum qui dolorem eum fugiat quo voluptas nulla pariatur?</p>',1,'At vero eos et accusamus et iusto odio dignissimos ducimus qui blanditiis praesentium voluptatum deleniti atque corrupti quos dolores et quas molestias excepturi sint occaecati cupiditate non provident, similique sunt in culpa qui officia deserunt mollitia animi, id est laborum et dolorum fuga.',NULL,NULL,NULL,NULL,NULL,'2025-10-04 19:37:23','2025-10-04 19:37:23');
;






DROP TABLE IF EXISTS "xc_edcd102e05254e4db07e633ae6c18db6j";
;
;
CREATE TABLE "xc_edcd102e05254e4db07e633ae6c18db6j" (
  "parent_id" int DEFAULT NULL,
  "relation_id" int DEFAULT NULL,
  "relation_type" varchar(255)nicode_ci DEFAULT NULL,
  "field_name" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
);
;






;
INSERT INTO "xc_edcd102e05254e4db07e633ae6c18db6j" VALUES (1,1,'Tailor\\Models\\EntryRecord@xc_b022a74b15e64c6b9eb917efc5103543c','categories',NULL),(2,2,'Tailor\\Models\\EntryRecord@xc_b022a74b15e64c6b9eb917efc5103543c','categories',NULL);
;






DROP TABLE IF EXISTS "xc_edcd102e05254e4db07e633ae6c18db6r";
;
;
CREATE TABLE "xc_edcd102e05254e4db07e633ae6c18db6r" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "host_id" int DEFAULT NULL,
  "host_field" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "content_value" mediumtextnicode_ci,
  "content_spawn_path" textnicode_ci,
  "parent_id" int DEFAULT NULL,
  "sort_order" int DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "xc_sitepfltpagec";
;
;
CREATE TABLE "xc_sitepfltpagec" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "site_id" int DEFAULT NULL,
  "site_root_id" int DEFAULT NULL,
  "blueprint_uuid" varchar(255)nicode_ci DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "title" varchar(255)nicode_ci DEFAULT NULL,
  "slug" varchar(255)nicode_ci DEFAULT NULL,
  "is_enabled" tinyint(1) DEFAULT NULL,
  "published_at" timestamp NULL DEFAULT NULL,
  "published_at_date" timestamp NULL DEFAULT NULL,
  "expired_at" timestamp NULL DEFAULT NULL,
  "draft_mode" int NOT NULL DEFAULT '1',
  "primary_id" int unsigned DEFAULT NULL,
  "primary_attrs" mediumtextnicode_ci,
  "is_version" tinyint(1) NOT NULL DEFAULT '0',
  "intro" mediumtextnicode_ci,
  "section_a_title" textnicode_ci,
  "section_a_body" mediumtextnicode_ci,
  "section_b_title" textnicode_ci,
  "section_b_body" mediumtextnicode_ci,
  "provide_title" textnicode_ci,
  "provide_list" mediumtextnicode_ci,
  "cta_text" textnicode_ci,
  "cta_url" textnicode_ci,
  "cta_new_tab" tinyint(1) DEFAULT NULL,
  "created_user_id" int unsigned DEFAULT NULL,
  "updated_user_id" int unsigned DEFAULT NULL,
  "deleted_user_id" int unsigned DEFAULT NULL,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "xc_sitepfltpagec" VALUES (1,1,1,'site-pflt-page',NULL,NULL,NULL,1,NULL,'2026-01-08 01:08:24',NULL,1,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,NULL,'2026-01-08 01:08:24','2026-01-08 01:08:24');
;






DROP TABLE IF EXISTS "xc_sitepfltpagej";
;
;
CREATE TABLE "xc_sitepfltpagej" (
  "parent_id" int DEFAULT NULL,
  "relation_id" int DEFAULT NULL,
  "relation_type" varchar(255)nicode_ci DEFAULT NULL,
  "field_name" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
);
;






;
;






DROP TABLE IF EXISTS "xc_sitepfltpager";
;
;
CREATE TABLE "xc_sitepfltpager" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "host_id" int DEFAULT NULL,
  "host_field" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "content_value" mediumtextnicode_ci,
  "content_spawn_path" textnicode_ci,
  "parent_id" int DEFAULT NULL,
  "sort_order" int DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
;






DROP TABLE IF EXISTS "xc_sitestaffboardheroc";
;
;
CREATE TABLE "xc_sitestaffboardheroc" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "site_id" int DEFAULT NULL,
  "site_root_id" int DEFAULT NULL,
  "blueprint_uuid" varchar(255)nicode_ci DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "title" varchar(255)nicode_ci DEFAULT NULL,
  "slug" varchar(255)nicode_ci DEFAULT NULL,
  "is_enabled" tinyint(1) DEFAULT NULL,
  "published_at" timestamp NULL DEFAULT NULL,
  "published_at_date" timestamp NULL DEFAULT NULL,
  "expired_at" timestamp NULL DEFAULT NULL,
  "draft_mode" int NOT NULL DEFAULT '1',
  "primary_id" int unsigned DEFAULT NULL,
  "primary_attrs" mediumtextnicode_ci,
  "is_version" tinyint(1) NOT NULL DEFAULT '0',
  "subtitle" textnicode_ci,
  "intro" mediumtextnicode_ci,
  "cta_text" textnicode_ci,
  "cta_url" textnicode_ci,
  "cta_new_tab" tinyint(1) DEFAULT NULL,
  "created_user_id" int unsigned DEFAULT NULL,
  "updated_user_id" int unsigned DEFAULT NULL,
  "deleted_user_id" int unsigned DEFAULT NULL,
  "deleted_at" timestamp NULL DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
INSERT INTO "xc_sitestaffboardheroc" VALUES (1,1,1,'site-staff-board-hero',NULL,'ONMB Staff and Board','onmb-staff-and-board',1,NULL,'2026-01-07 04:51:21',NULL,1,NULL,NULL,0,'','','','',0,1,1,NULL,NULL,'2026-01-07 04:51:21','2026-01-07 04:54:22');
;






DROP TABLE IF EXISTS "xc_sitestaffboardheroj";
;
;
CREATE TABLE "xc_sitestaffboardheroj" (
  "parent_id" int DEFAULT NULL,
  "relation_id" int DEFAULT NULL,
  "relation_type" varchar(255)nicode_ci DEFAULT NULL,
  "field_name" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
);
;






;
;






DROP TABLE IF EXISTS "xc_sitestaffboardheror";
;
;
CREATE TABLE "xc_sitestaffboardheror" (
  "id" int unsigned NOT NULL AUTO_INCREMENT,
  "host_id" int DEFAULT NULL,
  "host_field" varchar(255)nicode_ci DEFAULT NULL,
  "site_id" int DEFAULT NULL,
  "content_group" varchar(255)nicode_ci DEFAULT NULL,
  "content_value" mediumtextnicode_ci,
  "content_spawn_path" textnicode_ci,
  "parent_id" int DEFAULT NULL,
  "sort_order" int DEFAULT NULL,
  "created_at" timestamp NULL DEFAULT NULL,
  "updated_at" timestamp NULL DEFAULT NULL,
  ,
);
;






;
;

;

;
;
;
;
;
;
;


