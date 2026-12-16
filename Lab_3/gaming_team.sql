-- =====================================================================
-- Лабораторна робота 3. Фізична модель БД предметної області
-- "Інформаційна система геймерської команди"   (БД: gaming_team)
-- Виконав(ла): Боковенко О.            СУБД: MySQL 5.7 / 8.x
--
-- Відповідність сутностей загальній схемі "company":
--   squad        (склади команди)            ~ department
--   member       (гравці, тренери, персонал) ~ employee
--   opponent     (команди-суперники)         ~ customer
--   tournament   (турніри)                   ~ product
--   performance  (виступ гравця в матчі)     ~ orders
-- =====================================================================
-- Запуск у MySQL Workbench: відкрити файл (або вставити текст) і натиснути
-- Ctrl+Shift+Enter (блискавка "Execute"). Скрипт можна запускати повторно.
-- Якщо на сервері немає прав створювати бази: закоментуйте 2 рядки нижче
-- і виберіть свою схему двічі клацнувши по ній у панелі SCHEMAS.
-- =====================================================================
CREATE DATABASE IF NOT EXISTS gaming_team;
USE gaming_team;

-- Скидання: видаляємо таблиці (якщо вже є), щоб скрипт можна було запускати повторно
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `performance`;
DROP TABLE IF EXISTS `game_match`;
DROP TABLE IF EXISTS `member`;
DROP TABLE IF EXISTS `opponent`;
DROP TABLE IF EXISTS `tournament`;
DROP TABLE IF EXISTS `squad`;
SET FOREIGN_KEY_CHECKS = 1;

-- Склади (ростери) команди за дисциплінами. gaming_house - не обов'язкове
CREATE TABLE `squad` (
    `squad_id`      INT          NOT NULL,
    `squad_name`    VARCHAR(30)  NOT NULL,
    `game`          VARCHAR(20)  NOT NULL,
    `city`          VARCHAR(30)  NOT NULL DEFAULT 'Kyiv',
    `gaming_house`  VARCHAR(50),
    PRIMARY KEY (`squad_id`)
);

-- Учасники: гравці, капітани, тренери, аналітики, менеджмент.
-- captain_id - безпосередній керівник (капітан / тренер / менеджер), NULL у власника
CREATE TABLE `member` (
    `member_id`   INT          NOT NULL,
    `nickname`    VARCHAR(20)  NOT NULL,
    `first_name`  VARCHAR(30)  NOT NULL,
    `last_name`   VARCHAR(30)  NOT NULL,
    `role`        VARCHAR(15)  NOT NULL,
    `join_date`   DATE         NOT NULL,
    `squad_id`    INT,
    `captain_id`  INT,
    `salary`      FLOAT        NOT NULL,
    `bonus`       FLOAT,
    PRIMARY KEY (`member_id`)
);

-- Команди-суперники
CREATE TABLE `opponent` (
    `opponent_id`    INT          NOT NULL AUTO_INCREMENT,
    `team_name`      VARCHAR(30)  NOT NULL,
    `tag`            VARCHAR(5)   NOT NULL,
    `country`        VARCHAR(30)  NOT NULL,
    `region`         VARCHAR(15)  NOT NULL,
    `founded_date`   DATE         NOT NULL,
    `world_rank`     INT(3)       NOT NULL,
    `contact_email`  VARCHAR(50)  NOT NULL,
    PRIMARY KEY (`opponent_id`)
);

-- Турніри. tier: S / A / B / C;  format: LAN / online
CREATE TABLE `tournament` (
    `tournament_id`    INT          NOT NULL,
    `tournament_name`  VARCHAR(40)  NOT NULL,
    `game`             VARCHAR(20)  NOT NULL,
    `organizer`        VARCHAR(30)  NOT NULL,
    `tier`             VARCHAR(1)   NOT NULL,
    `format`           VARCHAR(10)  NOT NULL,
    `location`         VARCHAR(40)  NOT NULL,
    `start_date`       DATE         NOT NULL,
    `prize_pool`       FLOAT        NOT NULL,
    PRIMARY KEY (`tournament_id`)
);

-- Виступ гравця в матчі. result: win / loss / draw
CREATE TABLE `performance` (
    `record_id`      INT          NOT NULL AUTO_INCREMENT,
    `member_id`      INT          NOT NULL,
    `tournament_id`  INT          NOT NULL,
    `opponent_id`    INT          NOT NULL,
    `match_moment`   DATETIME     NOT NULL,
    `result`         VARCHAR(5)   NOT NULL,
    `score`          INT          NOT NULL,
    PRIMARY KEY (`record_id`)
);

-- Зовнішні ключі
ALTER TABLE `member` ADD CONSTRAINT `member_fk0`
    FOREIGN KEY (`squad_id`) REFERENCES `squad`(`squad_id`);
ALTER TABLE `member` ADD CONSTRAINT `member_fk1`
    FOREIGN KEY (`captain_id`) REFERENCES `member`(`member_id`);
ALTER TABLE `performance` ADD CONSTRAINT `performance_fk0`
    FOREIGN KEY (`member_id`) REFERENCES `member`(`member_id`);
ALTER TABLE `performance` ADD CONSTRAINT `performance_fk1`
    FOREIGN KEY (`tournament_id`) REFERENCES `tournament`(`tournament_id`);
ALTER TABLE `performance` ADD CONSTRAINT `performance_fk2`
    FOREIGN KEY (`opponent_id`) REFERENCES `opponent`(`opponent_id`);

-- Перевірка: список створених таблиць
SHOW TABLES;
