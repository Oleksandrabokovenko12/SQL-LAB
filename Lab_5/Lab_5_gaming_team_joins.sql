-- =====================================================================
-- Лабораторна робота 5. Вибірка даних з кількох таблиць. SQL Joins
-- Предметна область: "Інформаційна система геймерської команди" (БД gaming_team)
-- Виконав(ла): Боковенко О.
--
-- Скрипт САМОДОСТАТНІЙ: спочатку (Блок 0) створює базу, таблиці фінальної
-- схеми (після Лаби 3.1) і наповнює їх даними, далі - завдання лаби.
-- Запуск у MySQL Workbench: вставити весь текст -> Ctrl+Shift+Enter.
-- Кожен SELECT відкриється в окремій вкладці Result внизу.
-- Немає прав на CREATE DATABASE -> закоментуйте 2 перші рядки Блоку 0
-- і виберіть свою схему (подвійний клік у панелі SCHEMAS).
-- УВАГА: скрипт видаляє і створює заново таблиці squad, member, opponent,
-- tournament, game_match, performance - не запускайте його в спільній схемі,
-- де вже є чужі таблиці з такими назвами.
-- =====================================================================

-- ---------------------------------------------------------------------
-- Блок 0. Підготовка бази (таблиці + дані)
-- ---------------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS gaming_team;
USE gaming_team;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `performance`;
DROP TABLE IF EXISTS `game_match`;
DROP TABLE IF EXISTS `member`;
DROP TABLE IF EXISTS `opponent`;
DROP TABLE IF EXISTS `tournament`;
DROP TABLE IF EXISTS `squad`;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE `squad` (
    `squad_id`      INT          NOT NULL,
    `squad_name`    VARCHAR(30)  NOT NULL,
    `game`          VARCHAR(20)  NOT NULL,
    `city`          VARCHAR(30)  NOT NULL DEFAULT 'Kyiv',
    `gaming_house`  VARCHAR(50),
    PRIMARY KEY (`squad_id`)
);
CREATE TABLE `member` (
    `member_id`   INT          NOT NULL,
    `nickname`    VARCHAR(20)  NOT NULL UNIQUE,
    `first_name`  VARCHAR(30)  NOT NULL,
    `last_name`   VARCHAR(30)  NOT NULL,
    `role`        VARCHAR(20)  NOT NULL,
    `join_date`   DATE         NOT NULL,
    `squad_id`    INT,
    `captain_id`  INT,
    `salary`      FLOAT        NOT NULL,
    `bonus`       FLOAT,
    PRIMARY KEY (`member_id`),
    CONSTRAINT `member_fk0` FOREIGN KEY (`squad_id`)   REFERENCES `squad`(`squad_id`),
    CONSTRAINT `member_fk1` FOREIGN KEY (`captain_id`) REFERENCES `member`(`member_id`)
);
CREATE TABLE `opponent` (
    `opponent_id`    INT          NOT NULL AUTO_INCREMENT,
    `team_name`      VARCHAR(40)  NOT NULL UNIQUE,
    `tag`            VARCHAR(5)   NOT NULL,
    `country`        VARCHAR(30)  NOT NULL,
    `region`         VARCHAR(15)  NOT NULL,
    `founded_date`   DATE         NOT NULL,
    `world_rank`     INT(3)       NOT NULL,
    `contact_email`  VARCHAR(50),
    PRIMARY KEY (`opponent_id`)
);
CREATE TABLE `tournament` (
    `tournament_id`    INT          NOT NULL,
    `tournament_name`  VARCHAR(40)  NOT NULL UNIQUE,
    `game`             VARCHAR(20)  NOT NULL,
    `organizer`        VARCHAR(30)  NOT NULL,
    `tier`             VARCHAR(1)   NOT NULL,
    `format`           VARCHAR(10)  NOT NULL,
    `location`         VARCHAR(40)  NOT NULL,
    `start_date`       DATE         NOT NULL,
    `prize_pool`       FLOAT        NOT NULL,
    PRIMARY KEY (`tournament_id`)
);
CREATE TABLE `game_match` (
    `match_id`       BIGINT       NOT NULL,
    `tournament_id`  INT          NOT NULL,
    `opponent_id`    INT,
    `match_format`   VARCHAR(3)   NOT NULL DEFAULT 'BO3',
    `match_moment`   DATETIME     NOT NULL,
    `result`         VARCHAR(5)   NOT NULL,
    PRIMARY KEY (`match_id`),
    CONSTRAINT `game_match_fk0` FOREIGN KEY (`tournament_id`) REFERENCES `tournament`(`tournament_id`),
    CONSTRAINT `game_match_fk1` FOREIGN KEY (`opponent_id`)   REFERENCES `opponent`(`opponent_id`)
);
CREATE TABLE `performance` (
    `record_id`   INT     NOT NULL AUTO_INCREMENT,
    `member_id`   INT     NOT NULL,
    `match_id`    BIGINT  NOT NULL,
    `kills`       INT     NOT NULL DEFAULT 0,
    `deaths`      INT     NOT NULL DEFAULT 0,
    PRIMARY KEY (`record_id`),
    CONSTRAINT `performance_fk0` FOREIGN KEY (`member_id`) REFERENCES `member`(`member_id`),
    CONSTRAINT `performance_fk3` FOREIGN KEY (`match_id`)  REFERENCES `game_match`(`match_id`)
);

-- Склади
INSERT INTO `squad` (squad_id, squad_name, game, city, gaming_house) VALUES
    (1, 'NOVA CS2', 'CS2', 'Kyiv', 'Kyiv Bootcamp, Hlybochytska 32'),
    (2, 'NOVA Dota', 'Dota 2', 'Lviv', 'Lviv Gaming House, Zelena 115'),
    (3, 'NOVA Valorant', 'Valorant', 'Kyiv', NULL),
    (4, 'NOVA LoL', 'League of Legends', 'Kharkiv', NULL),
    (5, 'NOVA Academy', 'CS2', 'Lviv', 'Lviv Gaming House, Zelena 115');

-- Учасники (спочатку керівники, потім підлеглі - через FK captain_id)
INSERT INTO `member` (member_id, nickname, first_name, last_name, role, join_date, squad_id, captain_id, salary, bonus) VALUES
    (1, 'Phantom', 'Oleksii', 'Lysenko', 'Owner', '2014-03-01', NULL, NULL, 150000, NULL),
    (2, 'Viper', 'Dmytro', 'Pavlenko', 'Manager', '2015-06-15', NULL, 1, 95000, 20000),
    (3, 'Kraken', 'Andrii', 'Fedorenko', 'Content Creator', '2021-09-01', NULL, 2, 42000, NULL),
    (4, 'Frosty', 'Maksym', 'Hrytsenko', 'Coach', '2016-08-15', 1, 2, 70000, NULL),
    (5, 'Blaze', 'Ivan', 'Shevchuk', 'Performance Coach', '2019-09-10', 1, 4, 52000, NULL),
    (6, 'Zenit', 'Bohdan', 'Boiko', 'Analyst', '2019-07-28', 1, 4, 45000, 5000),
    (7, 'Echo', 'Yurii', 'Kuzmenko', 'Captain', '2016-10-22', 1, 4, 85000, 12000),
    (8, 'Raven', 'Taras', 'Yatsenko', 'Player', '2016-04-12', 1, 7, 55000, 9000),
    (9, 'Nomad', 'Roman', 'Kravchenko', 'Player', '2016-07-02', 1, 7, 75000, NULL),
    (10, 'Pulse', 'Artem', 'Savchenko', 'Player', '2020-09-03', 1, 7, 55000, 10000);
INSERT INTO `member` (member_id, nickname, first_name, last_name, role, join_date, squad_id, captain_id, salary, bonus) VALUES
    (11, 'Shadow', 'Denys', 'Ponomarenko', 'Player', '2016-12-08', 1, 7, 60000, NULL),
    (12, 'Titan', 'Vladyslav', 'Bilyk', 'Coach', '2016-08-21', 2, 2, 70000, 10000),
    (13, 'Spark', 'Serhii', 'Bondarenko', 'Performance Coach', '2020-09-10', 2, 12, 52000, NULL),
    (14, 'Ghost', 'Nazar', 'Marchenko', 'Analyst', '2020-09-16', 2, 12, 45000, NULL),
    (15, 'Hunter', 'Oleh', 'Klymenko', 'Captain', '2016-10-17', 2, 12, 85000, 12000),
    (16, 'Comet', 'Kyrylo', 'Zinchenko', 'Player', '2021-03-18', 2, 15, 55000, NULL),
    (17, 'Storm', 'Mykola', 'Didenko', 'Player', '2020-08-25', 2, 15, 55000, 10000),
    (18, 'Lynx', 'Ihor', 'Polishchuk', 'Player', '2020-03-27', 2, 15, 75000, 10000),
    (19, 'Orbit', 'Pavlo', 'Moroz', 'Player', '2021-08-18', 2, 15, 70000, 10000),
    (20, 'Rogue', 'Vitalii', 'Sydorenko', 'Coach', '2020-02-28', 3, 2, 65000, 10000);
INSERT INTO `member` (member_id, nickname, first_name, last_name, role, join_date, squad_id, captain_id, salary, bonus) VALUES
    (21, 'Falcon', 'Danylo', 'Vasylenko', 'Analyst', '2022-01-20', 3, 20, 45000, 5000),
    (22, 'Drift', 'Yaroslav', 'Oliinyk', 'Captain', '2020-10-21', 3, 20, 85000, NULL),
    (23, 'Nova', 'Ostap', 'Melnyk', 'Player', '2020-05-11', 3, 22, 70000, NULL),
    (24, 'Wraith', 'Stanislav', 'Levchenko', 'Player', '2022-09-05', 3, 22, 70000, NULL),
    (25, 'Sable', 'Anton', 'Prykhodko', 'Player', '2023-05-19', 3, 22, 70000, 10000),
    (26, 'Cobalt', 'Markiian', 'Tkachenko', 'Player', '2023-06-24', 3, 22, 60000, NULL),
    (27, 'Onyx', 'Ruslan', 'Rudenko', 'Coach', '2019-09-27', 4, 2, 70000, 15000),
    (28, 'Vortex', 'Viktor', 'Hnatiuk', 'Analyst', '2023-09-22', 4, 27, 45000, NULL),
    (29, 'Quill', 'Eduard', 'Honchar', 'Captain', '2019-12-17', 4, 27, 85000, 18000),
    (30, 'Jinx', 'Liubomyr', 'Kovalenko', 'Player', '2023-10-14', 4, 29, 55000, 10000);
INSERT INTO `member` (member_id, nickname, first_name, last_name, role, join_date, squad_id, captain_id, salary, bonus) VALUES
    (31, 'Ember', 'Oleksii', 'Lysenko', 'Player', '2024-04-07', 4, 29, 55000, NULL),
    (32, 'Glitch', 'Dmytro', 'Pavlenko', 'Player', '2019-10-25', 4, 29, 60000, 8000),
    (33, 'Havoc', 'Andrii', 'Fedorenko', 'Player', '2019-01-04', 4, 29, 70000, 10000),
    (34, 'Ivory', 'Maksym', 'Hrytsenko', 'Coach', '2023-04-14', 5, 2, 70000, 10000),
    (35, 'Karma', 'Ivan', 'Shevchuk', 'Captain', '2023-12-17', 5, 34, 40000, 12000),
    (36, 'Mirage', 'Bohdan', 'Boiko', 'Player', '2025-11-05', 5, 35, 30000, 6000),
    (37, 'Nimbus', 'Yurii', 'Kuzmenko', 'Player', '2025-03-13', 5, 35, 30000, 6000),
    (38, 'Pixel', 'Taras', 'Yatsenko', 'Player', '2023-02-17', 5, 35, 30000, NULL),
    (39, 'Saber', 'Roman', 'Kravchenko', 'Player', '2023-06-26', 5, 35, 25000, 8000);

-- Суперники
INSERT INTO `opponent` (opponent_id, team_name, tag, country, region, founded_date, world_rank, contact_email) VALUES
    (1, 'Iron Wolves', 'IRW', 'Poland', 'Europe', '2012-05-10', 14, 'team@ironwolves.gg'),
    (2, 'Northern Lights', 'NRL', 'Sweden', 'Europe', '2010-09-01', 6, 'contact@nrl.gg'),
    (3, 'Desert Eagles', 'DSE', 'Turkey', 'Europe', '2016-02-20', 22, NULL),
    (4, 'Red Phoenix', 'RPX', 'Brazil', 'South America', '2014-07-07', 11, 'info@redphoenix.gg'),
    (5, 'Steel Panthers', 'STP', 'Germany', 'Europe', '2008-11-11', 3, 'mgmt@steelpanthers.gg'),
    (6, 'Blue Dragons', 'BLD', 'South Korea', 'Asia', '2011-03-15', 5, NULL),
    (7, 'Polar Bears', 'PLB', 'Finland', 'Europe', '2018-01-09', 31, 'hello@polarbears.gg'),
    (8, 'Black Mamba', 'BLM', 'USA', 'North America', '2015-06-30', 9, 'team@blackmamba.gg'),
    (9, 'Golden Lions', 'GLL', 'Denmark', 'Europe', '2013-08-21', 7, NULL),
    (10, 'Thunder Hawks', 'THK', 'Canada', 'North America', '2019-04-04', 27, 'contact@thawks.gg');
INSERT INTO `opponent` (opponent_id, team_name, tag, country, region, founded_date, world_rank, contact_email) VALUES
    (11, 'Crimson Tide', 'CRT', 'Spain', 'Europe', '2017-10-12', 18, 'info@crimsontide.gg'),
    (12, 'Jade Tigers', 'JDT', 'China', 'Asia', '2009-12-01', 2, NULL),
    (13, 'Silver Foxes', 'SVF', 'Czechia', 'Europe', '2020-05-05', 40, 'team@silverfoxes.gg'),
    (14, 'Storm Riders', 'STR', 'Kazakhstan', 'CIS', '2016-09-17', 15, 'mail@stormriders.gg'),
    (15, 'Night Owls', 'NOW', 'France', 'Europe', '2021-02-14', 45, NULL),
    (16, 'Copper Rhinos', 'CRH', 'Argentina', 'South America', '2019-11-30', 38, 'info@rhinos.gg'),
    (17, 'Arctic Fox Gaming', 'AFG', 'Norway', 'Europe', '2014-01-25', 12, 'afg@arcticfox.gg'),
    (18, 'Sunrise Samurai', 'SSM', 'Japan', 'Asia', '2018-06-18', 24, 'team@samurai.gg'),
    (19, 'Emerald Snakes', 'EMS', 'Ireland', 'Europe', '2022-03-03', 52, NULL),
    (20, 'Wild Mustangs', 'WMS', 'USA', 'North America', '2012-10-10', 10, 'office@mustangs.gg');

-- Турніри
INSERT INTO `tournament` (tournament_id, tournament_name, game, organizer, tier, `format`, location, start_date, prize_pool) VALUES
    (1, 'Kyiv Major 2025', 'CS2', 'PGL', 'S', 'LAN', 'Kyiv, Ukraine', '2025-05-12', 1250000),
    (2, 'Carpathian Cup 2024', 'CS2', 'WePlay', 'A', 'LAN', 'Lviv, Ukraine', '2024-08-03', 250000),
    (3, 'European Pro League S20', 'CS2', 'ESL', 'S', 'LAN', 'Malta', '2024-09-21', 850000),
    (4, 'Academy Clash 2025', 'CS2', 'StarLadder', 'C', 'online', 'Online', '2025-02-10', 20000),
    (5, 'Dota Winter Invitational', 'Dota 2', 'PGL', 'A', 'LAN', 'Bucharest, Romania', '2024-12-02', 400000),
    (6, 'Ancient Battle Series', 'Dota 2', 'WePlay', 'B', 'online', 'Online', '2025-03-15', 75000),
    (7, 'Valorant Challengers EMEA', 'Valorant', 'Riot Games', 'A', 'online', 'Online', '2025-01-20', 150000),
    (8, 'Spike Masters Berlin', 'Valorant', 'Riot Games', 'S', 'LAN', 'Berlin, Germany', '2025-06-08', 1000000),
    (9, 'Rift Legends Cup', 'League of Legends', 'ESL', 'B', 'online', 'Online', '2024-10-11', 60000),
    (10, 'Summoners Arena 2025', 'League of Legends', 'BLAST', 'A', 'LAN', 'Warsaw, Poland', '2025-04-18', 220000);
INSERT INTO `tournament` (tournament_id, tournament_name, game, organizer, tier, `format`, location, start_date, prize_pool) VALUES
    (11, 'Winter Frag Fest', 'CS2', 'BLAST', 'B', 'online', 'Online', '2024-12-14', 50000),
    (12, 'Ultimate Dota Masters', 'Dota 2', 'ESL', 'S', 'LAN', 'Stockholm, Sweden', '2025-07-01', 1500000);

-- Матчі (opponent_id NULL - шоу-матч / мікс-команда)
INSERT INTO `game_match` (match_id, tournament_id, opponent_id, match_format, match_moment, result) VALUES
    (100001, 1, 19, 'BO3', '2025-05-12 14:00:00', 'win'),
    (100002, 1, 3, 'BO3', '2025-05-12 15:00:00', 'win'),
    (100003, 1, 8, 'BO3', '2025-05-13 14:00:00', 'win'),
    (100004, 1, 4, 'BO3', '2025-05-13 15:00:00', 'win'),
    (100005, 1, 10, 'BO3', '2025-05-14 12:00:00', 'loss'),
    (100006, 1, 10, 'BO3', '2025-05-14 17:00:00', 'win'),
    (100007, 1, 18, 'BO5', '2025-05-15 14:00:00', 'loss'),
    (100008, 2, 14, 'BO3', '2024-08-03 12:00:00', 'loss'),
    (100009, 2, 9, 'BO3', '2024-08-03 15:00:00', 'win'),
    (100010, 2, 9, 'BO3', '2024-08-04 12:00:00', 'loss'),
    (100011, 2, 10, 'BO3', '2024-08-04 16:00:00', 'loss'),
    (100012, 2, 5, 'BO3', '2024-08-05 12:00:00', 'loss'),
    (100013, 2, NULL, 'BO3', '2024-08-05 15:00:00', 'win'),
    (100014, 3, 18, 'BO3', '2024-09-21 12:00:00', 'win'),
    (100015, 3, 1, 'BO3', '2024-09-21 15:00:00', 'loss'),
    (100016, 3, 3, 'BO3', '2024-09-22 12:00:00', 'loss'),
    (100017, 3, 2, 'BO3', '2024-09-22 15:00:00', 'loss'),
    (100018, 3, 11, 'BO3', '2024-09-23 14:00:00', 'loss'),
    (100019, 3, 7, 'BO3', '2024-09-23 16:00:00', 'win'),
    (100020, 3, 5, 'BO5', '2024-09-24 12:00:00', 'loss');
INSERT INTO `game_match` (match_id, tournament_id, opponent_id, match_format, match_moment, result) VALUES
    (100021, 4, 7, 'BO1', '2025-02-10 13:00:00', 'win'),
    (100022, 4, 12, 'BO1', '2025-02-10 15:00:00', 'loss'),
    (100023, 4, 1, 'BO3', '2025-02-11 13:00:00', 'win'),
    (100024, 4, 19, 'BO3', '2025-02-11 15:00:00', 'loss'),
    (100025, 4, 18, 'BO3', '2025-02-12 13:00:00', 'win'),
    (100026, 5, 10, 'BO3', '2024-12-02 14:00:00', 'loss'),
    (100027, 5, 4, 'BO3', '2024-12-02 16:00:00', 'loss'),
    (100028, 5, 5, 'BO3', '2024-12-03 14:00:00', 'win'),
    (100029, 5, 10, 'BO3', '2024-12-03 15:00:00', 'loss'),
    (100030, 5, 8, 'BO3', '2024-12-04 13:00:00', 'win'),
    (100031, 5, 6, 'BO3', '2024-12-04 16:00:00', 'win'),
    (100032, 6, 4, 'BO1', '2025-03-15 13:00:00', 'loss'),
    (100033, 6, 17, 'BO1', '2025-03-15 17:00:00', 'win'),
    (100034, 6, 4, 'BO3', '2025-03-16 14:00:00', 'win'),
    (100035, 6, 1, 'BO3', '2025-03-16 17:00:00', 'win'),
    (100036, 6, NULL, 'BO3', '2025-03-17 14:00:00', 'loss'),
    (100037, 7, 8, 'BO3', '2025-01-20 14:00:00', 'win'),
    (100038, 7, 11, 'BO3', '2025-01-20 16:00:00', 'win'),
    (100039, 7, 9, 'BO3', '2025-01-21 12:00:00', 'win'),
    (100040, 7, 14, 'BO3', '2025-01-21 16:00:00', 'win');
INSERT INTO `game_match` (match_id, tournament_id, opponent_id, match_format, match_moment, result) VALUES
    (100041, 7, 14, 'BO3', '2025-01-22 13:00:00', 'loss'),
    (100042, 7, 1, 'BO3', '2025-01-22 15:00:00', 'loss'),
    (100043, 8, 17, 'BO3', '2025-06-08 12:00:00', 'win'),
    (100044, 8, 13, 'BO3', '2025-06-08 17:00:00', 'loss'),
    (100045, 8, 11, 'BO3', '2025-06-09 13:00:00', 'loss'),
    (100046, 8, 14, 'BO3', '2025-06-09 17:00:00', 'win'),
    (100047, 8, 1, 'BO3', '2025-06-10 14:00:00', 'win'),
    (100048, 8, 17, 'BO3', '2025-06-10 16:00:00', 'loss'),
    (100049, 8, 4, 'BO5', '2025-06-11 13:00:00', 'win'),
    (100050, 9, 4, 'BO1', '2024-10-11 13:00:00', 'loss'),
    (100051, 9, 18, 'BO1', '2024-10-11 17:00:00', 'win'),
    (100052, 9, 1, 'BO3', '2024-10-12 14:00:00', 'win'),
    (100053, 9, 10, 'BO3', '2024-10-12 17:00:00', 'loss'),
    (100054, 9, NULL, 'BO3', '2024-10-13 12:00:00', 'loss'),
    (100055, 10, 19, 'BO3', '2025-04-18 14:00:00', 'win'),
    (100056, 10, 1, 'BO3', '2025-04-18 15:00:00', 'win'),
    (100057, 10, 7, 'BO3', '2025-04-19 13:00:00', 'loss'),
    (100058, 10, 9, 'BO3', '2025-04-19 15:00:00', 'win'),
    (100059, 10, 17, 'BO3', '2025-04-20 14:00:00', 'win'),
    (100060, 10, 20, 'BO3', '2025-04-20 16:00:00', 'win');
INSERT INTO `game_match` (match_id, tournament_id, opponent_id, match_format, match_moment, result) VALUES
    (100061, 11, 2, 'BO1', '2024-12-14 12:00:00', 'win'),
    (100062, 11, 16, 'BO1', '2024-12-14 17:00:00', 'loss'),
    (100063, 11, 3, 'BO3', '2024-12-15 12:00:00', 'loss'),
    (100064, 11, 16, 'BO3', '2024-12-15 16:00:00', 'win'),
    (100065, 11, 1, 'BO3', '2024-12-16 12:00:00', 'loss'),
    (100066, 11, 15, 'BO1', '2024-12-14 12:00:00', 'win'),
    (100067, 11, 16, 'BO1', '2024-12-14 15:00:00', 'win'),
    (100068, 11, 9, 'BO3', '2024-12-15 13:00:00', 'loss'),
    (100069, 11, 20, 'BO3', '2024-12-15 17:00:00', 'win'),
    (100070, 11, 6, 'BO3', '2024-12-16 13:00:00', 'win'),
    (100071, 12, 13, 'BO3', '2025-07-01 14:00:00', 'win'),
    (100072, 12, 19, 'BO3', '2025-07-01 16:00:00', 'win'),
    (100073, 12, 1, 'BO3', '2025-07-02 12:00:00', 'win'),
    (100074, 12, 7, 'BO3', '2025-07-02 16:00:00', 'loss'),
    (100075, 12, 10, 'BO3', '2025-07-03 14:00:00', 'loss'),
    (100076, 12, 19, 'BO3', '2025-07-03 17:00:00', 'win'),
    (100077, 12, 17, 'BO5', '2025-07-04 13:00:00', 'win');

-- Статистика гравців у матчах
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (1, 7, 100001, 32, 19),
    (2, 8, 100001, 31, 24),
    (3, 9, 100001, 19, 19),
    (4, 10, 100001, 24, 23),
    (5, 11, 100001, 18, 16),
    (6, 7, 100002, 24, 22),
    (7, 8, 100002, 27, 21),
    (8, 9, 100002, 27, 27),
    (9, 10, 100002, 21, 18),
    (10, 11, 100002, 18, 11),
    (11, 7, 100003, 11, 18),
    (12, 8, 100003, 15, 12),
    (13, 9, 100003, 23, 28),
    (14, 10, 100003, 13, 24),
    (15, 11, 100003, 28, 10),
    (16, 7, 100004, 34, 27),
    (17, 8, 100004, 9, 8),
    (18, 9, 100004, 26, 11),
    (19, 10, 100004, 33, 26),
    (20, 11, 100004, 27, 18),
    (21, 7, 100005, 27, 16),
    (22, 8, 100005, 14, 28),
    (23, 9, 100005, 9, 28),
    (24, 10, 100005, 20, 25),
    (25, 11, 100005, 26, 21);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (26, 7, 100006, 18, 14),
    (27, 8, 100006, 16, 22),
    (28, 9, 100006, 28, 28),
    (29, 10, 100006, 29, 9),
    (30, 11, 100006, 19, 8),
    (31, 7, 100007, 30, 26),
    (32, 8, 100007, 22, 25),
    (33, 9, 100007, 12, 28),
    (34, 10, 100007, 11, 20),
    (35, 11, 100007, 20, 19),
    (36, 7, 100008, 32, 17),
    (37, 8, 100008, 10, 11),
    (38, 9, 100008, 24, 21),
    (39, 10, 100008, 23, 25),
    (40, 11, 100008, 19, 10),
    (41, 7, 100009, 19, 24),
    (42, 8, 100009, 8, 12),
    (43, 9, 100009, 25, 22),
    (44, 10, 100009, 17, 11),
    (45, 11, 100009, 19, 16),
    (46, 7, 100010, 8, 27),
    (47, 8, 100010, 32, 18),
    (48, 9, 100010, 17, 28),
    (49, 10, 100010, 16, 9),
    (50, 11, 100010, 8, 8);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (51, 7, 100011, 9, 13),
    (52, 8, 100011, 31, 19),
    (53, 9, 100011, 25, 18),
    (54, 10, 100011, 27, 19),
    (55, 11, 100011, 28, 12),
    (56, 7, 100012, 15, 16),
    (57, 8, 100012, 8, 23),
    (58, 9, 100012, 23, 23),
    (59, 10, 100012, 13, 14),
    (60, 11, 100012, 15, 27),
    (61, 7, 100013, 16, 12),
    (62, 8, 100013, 11, 16),
    (63, 9, 100013, 34, 16),
    (64, 10, 100013, 15, 9),
    (65, 11, 100013, 21, 24),
    (66, 7, 100014, 28, 14),
    (67, 8, 100014, 14, 9),
    (68, 9, 100014, 24, 11),
    (69, 10, 100014, 18, 23),
    (70, 11, 100014, 17, 20),
    (71, 7, 100015, 12, 8),
    (72, 8, 100015, 14, 19),
    (73, 9, 100015, 12, 16),
    (74, 10, 100015, 17, 28),
    (75, 11, 100015, 8, 12);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (76, 7, 100016, 12, 14),
    (77, 8, 100016, 12, 23),
    (78, 9, 100016, 32, 27),
    (79, 10, 100016, 26, 12),
    (80, 11, 100016, 11, 25),
    (81, 7, 100017, 25, 12),
    (82, 8, 100017, 29, 11),
    (83, 9, 100017, 10, 18),
    (84, 10, 100017, 14, 28),
    (85, 11, 100017, 19, 12),
    (86, 7, 100018, 23, 15),
    (87, 8, 100018, 13, 18),
    (88, 9, 100018, 25, 14),
    (89, 10, 100018, 27, 15),
    (90, 11, 100018, 17, 25),
    (91, 7, 100019, 33, 28),
    (92, 8, 100019, 13, 26),
    (93, 9, 100019, 22, 19),
    (94, 10, 100019, 21, 9),
    (95, 11, 100019, 28, 13),
    (96, 7, 100020, 32, 9),
    (97, 8, 100020, 34, 18),
    (98, 9, 100020, 17, 28),
    (99, 10, 100020, 12, 26),
    (100, 11, 100020, 30, 25);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (101, 35, 100021, 22, 27),
    (102, 36, 100021, 28, 11),
    (103, 37, 100021, 20, 18),
    (104, 38, 100021, 22, 12),
    (105, 39, 100021, 34, 11),
    (106, 35, 100022, 34, 11),
    (107, 36, 100022, 28, 28),
    (108, 37, 100022, 26, 18),
    (109, 38, 100022, 11, 26),
    (110, 39, 100022, 8, 28),
    (111, 35, 100023, 31, 17),
    (112, 36, 100023, 29, 17),
    (113, 37, 100023, 18, 12),
    (114, 38, 100023, 8, 22),
    (115, 39, 100023, 24, 10),
    (116, 35, 100024, 18, 28),
    (117, 36, 100024, 12, 25),
    (118, 37, 100024, 30, 24),
    (119, 38, 100024, 19, 28),
    (120, 39, 100024, 28, 18),
    (121, 35, 100025, 31, 11),
    (122, 36, 100025, 11, 22),
    (123, 37, 100025, 30, 13),
    (124, 38, 100025, 26, 9),
    (125, 39, 100025, 31, 24);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (126, 15, 100026, 2, 3),
    (127, 16, 100026, 5, 2),
    (128, 17, 100026, 11, 8),
    (129, 18, 100026, 6, 2),
    (130, 19, 100026, 6, 7),
    (131, 15, 100027, 12, 3),
    (132, 16, 100027, 2, 3),
    (133, 17, 100027, 9, 10),
    (134, 18, 100027, 10, 0),
    (135, 19, 100027, 6, 0),
    (136, 15, 100028, 1, 1),
    (137, 16, 100028, 6, 7),
    (138, 17, 100028, 9, 6),
    (139, 18, 100028, 7, 8),
    (140, 19, 100028, 2, 4),
    (141, 15, 100029, 4, 0),
    (142, 16, 100029, 10, 9),
    (143, 17, 100029, 8, 9),
    (144, 18, 100029, 1, 5),
    (145, 19, 100029, 13, 4),
    (146, 15, 100030, 8, 10),
    (147, 16, 100030, 3, 2),
    (148, 17, 100030, 13, 7),
    (149, 18, 100030, 12, 3),
    (150, 19, 100030, 10, 3);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (151, 15, 100031, 4, 4),
    (152, 16, 100031, 0, 10),
    (153, 17, 100031, 3, 4),
    (154, 18, 100031, 6, 2),
    (155, 19, 100031, 0, 4),
    (156, 15, 100032, 13, 10),
    (157, 16, 100032, 12, 5),
    (158, 17, 100032, 5, 7),
    (159, 18, 100032, 1, 10),
    (160, 19, 100032, 13, 7),
    (161, 15, 100033, 5, 6),
    (162, 16, 100033, 1, 2),
    (163, 17, 100033, 6, 10),
    (164, 18, 100033, 5, 8),
    (165, 19, 100033, 9, 9),
    (166, 15, 100034, 6, 8),
    (167, 16, 100034, 9, 5),
    (168, 17, 100034, 2, 5),
    (169, 18, 100034, 13, 7),
    (170, 19, 100034, 3, 5),
    (171, 15, 100035, 14, 6),
    (172, 16, 100035, 9, 2),
    (173, 17, 100035, 10, 0),
    (174, 18, 100035, 6, 5),
    (175, 19, 100035, 9, 6);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (176, 15, 100036, 9, 10),
    (177, 16, 100036, 7, 7),
    (178, 17, 100036, 14, 8),
    (179, 18, 100036, 3, 0),
    (180, 19, 100036, 8, 4),
    (181, 22, 100037, 9, 22),
    (182, 23, 100037, 34, 26),
    (183, 24, 100037, 9, 11),
    (184, 25, 100037, 15, 10),
    (185, 26, 100037, 25, 16),
    (186, 22, 100038, 33, 19),
    (187, 23, 100038, 33, 22),
    (188, 24, 100038, 31, 12),
    (189, 25, 100038, 20, 15),
    (190, 26, 100038, 12, 20),
    (191, 22, 100039, 25, 22),
    (192, 23, 100039, 10, 20),
    (193, 24, 100039, 31, 25),
    (194, 25, 100039, 14, 19),
    (195, 26, 100039, 26, 23),
    (196, 22, 100040, 24, 15),
    (197, 23, 100040, 32, 25),
    (198, 24, 100040, 24, 15),
    (199, 25, 100040, 20, 16),
    (200, 26, 100040, 20, 14);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (201, 22, 100041, 25, 9),
    (202, 23, 100041, 20, 13),
    (203, 24, 100041, 9, 22),
    (204, 25, 100041, 13, 27),
    (205, 26, 100041, 20, 21),
    (206, 22, 100042, 25, 25),
    (207, 23, 100042, 11, 9),
    (208, 24, 100042, 18, 18),
    (209, 25, 100042, 9, 13),
    (210, 26, 100042, 26, 17),
    (211, 22, 100043, 18, 23),
    (212, 23, 100043, 33, 17),
    (213, 24, 100043, 27, 16),
    (214, 25, 100043, 24, 11),
    (215, 26, 100043, 25, 17),
    (216, 22, 100044, 18, 26),
    (217, 23, 100044, 17, 12),
    (218, 24, 100044, 21, 13),
    (219, 25, 100044, 21, 17),
    (220, 26, 100044, 15, 23),
    (221, 22, 100045, 19, 10),
    (222, 23, 100045, 23, 19),
    (223, 24, 100045, 13, 12),
    (224, 25, 100045, 19, 26),
    (225, 26, 100045, 10, 15);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (226, 22, 100046, 10, 12),
    (227, 23, 100046, 24, 11),
    (228, 24, 100046, 9, 11),
    (229, 25, 100046, 27, 18),
    (230, 26, 100046, 8, 11),
    (231, 22, 100047, 26, 14),
    (232, 23, 100047, 20, 22),
    (233, 24, 100047, 13, 21),
    (234, 25, 100047, 14, 9),
    (235, 26, 100047, 23, 15),
    (236, 22, 100048, 18, 8),
    (237, 23, 100048, 14, 19),
    (238, 24, 100048, 19, 8),
    (239, 25, 100048, 14, 8),
    (240, 26, 100048, 21, 28),
    (241, 22, 100049, 33, 27),
    (242, 23, 100049, 31, 18),
    (243, 24, 100049, 19, 25),
    (244, 25, 100049, 22, 27),
    (245, 26, 100049, 16, 19),
    (246, 29, 100050, 9, 6),
    (247, 30, 100050, 14, 4),
    (248, 31, 100050, 6, 3),
    (249, 32, 100050, 8, 0),
    (250, 33, 100050, 1, 2);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (251, 29, 100051, 10, 5),
    (252, 30, 100051, 2, 9),
    (253, 31, 100051, 9, 6),
    (254, 32, 100051, 2, 8),
    (255, 33, 100051, 11, 6),
    (256, 29, 100052, 0, 7),
    (257, 30, 100052, 8, 8),
    (258, 31, 100052, 9, 1),
    (259, 32, 100052, 2, 1),
    (260, 33, 100052, 4, 2),
    (261, 29, 100053, 6, 4),
    (262, 30, 100053, 13, 1),
    (263, 31, 100053, 2, 8),
    (264, 32, 100053, 3, 2),
    (265, 33, 100053, 5, 7),
    (266, 29, 100054, 7, 6),
    (267, 30, 100054, 7, 10),
    (268, 31, 100054, 12, 1),
    (269, 32, 100054, 0, 3),
    (270, 33, 100054, 1, 7),
    (271, 29, 100055, 13, 3),
    (272, 30, 100055, 13, 0),
    (273, 31, 100055, 5, 6),
    (274, 32, 100055, 11, 4),
    (275, 33, 100055, 13, 10);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (276, 29, 100056, 0, 7),
    (277, 30, 100056, 14, 0),
    (278, 31, 100056, 7, 1),
    (279, 32, 100056, 9, 10),
    (280, 33, 100056, 2, 0),
    (281, 29, 100057, 7, 8),
    (282, 30, 100057, 9, 2),
    (283, 31, 100057, 7, 1),
    (284, 32, 100057, 1, 3),
    (285, 33, 100057, 12, 0),
    (286, 29, 100058, 6, 10),
    (287, 30, 100058, 0, 6),
    (288, 31, 100058, 1, 6),
    (289, 32, 100058, 0, 4),
    (290, 33, 100058, 9, 8),
    (291, 29, 100059, 12, 1),
    (292, 30, 100059, 6, 1),
    (293, 31, 100059, 4, 8),
    (294, 32, 100059, 9, 1),
    (295, 33, 100059, 3, 3),
    (296, 29, 100060, 9, 5),
    (297, 30, 100060, 2, 10),
    (298, 31, 100060, 8, 4),
    (299, 32, 100060, 9, 9),
    (300, 33, 100060, 4, 0);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (301, 7, 100061, 13, 28),
    (302, 8, 100061, 33, 23),
    (303, 9, 100061, 22, 22),
    (304, 10, 100061, 18, 12),
    (305, 11, 100061, 16, 13),
    (306, 7, 100062, 17, 22),
    (307, 8, 100062, 11, 17),
    (308, 9, 100062, 10, 17),
    (309, 10, 100062, 11, 13),
    (310, 11, 100062, 25, 15),
    (311, 7, 100063, 25, 18),
    (312, 8, 100063, 9, 27),
    (313, 9, 100063, 13, 28),
    (314, 10, 100063, 25, 21),
    (315, 11, 100063, 20, 12),
    (316, 7, 100064, 31, 14),
    (317, 8, 100064, 30, 23),
    (318, 9, 100064, 31, 17),
    (319, 10, 100064, 15, 10),
    (320, 11, 100064, 13, 8),
    (321, 7, 100065, 18, 13),
    (322, 8, 100065, 20, 13),
    (323, 9, 100065, 9, 8),
    (324, 10, 100065, 28, 11),
    (325, 11, 100065, 31, 26);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (326, 35, 100066, 16, 24),
    (327, 36, 100066, 34, 11),
    (328, 37, 100066, 14, 8),
    (329, 38, 100066, 27, 14),
    (330, 39, 100066, 13, 22),
    (331, 35, 100067, 24, 14),
    (332, 36, 100067, 21, 13),
    (333, 37, 100067, 15, 23),
    (334, 38, 100067, 19, 13),
    (335, 39, 100067, 14, 11),
    (336, 35, 100068, 14, 8),
    (337, 36, 100068, 17, 16),
    (338, 37, 100068, 10, 18),
    (339, 38, 100068, 25, 21),
    (340, 39, 100068, 8, 17),
    (341, 35, 100069, 14, 20),
    (342, 36, 100069, 25, 25),
    (343, 37, 100069, 18, 12),
    (344, 38, 100069, 12, 22),
    (345, 39, 100069, 10, 19),
    (346, 35, 100070, 18, 17),
    (347, 36, 100070, 32, 8),
    (348, 37, 100070, 15, 16),
    (349, 38, 100070, 13, 13),
    (350, 39, 100070, 11, 14);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (351, 15, 100071, 1, 5),
    (352, 16, 100071, 10, 0),
    (353, 17, 100071, 6, 2),
    (354, 18, 100071, 9, 3),
    (355, 19, 100071, 7, 10),
    (356, 15, 100072, 2, 0),
    (357, 16, 100072, 5, 1),
    (358, 17, 100072, 10, 1),
    (359, 18, 100072, 11, 10),
    (360, 19, 100072, 10, 10),
    (361, 15, 100073, 4, 1),
    (362, 16, 100073, 6, 9),
    (363, 17, 100073, 14, 2),
    (364, 18, 100073, 0, 7),
    (365, 19, 100073, 0, 2),
    (366, 15, 100074, 0, 10),
    (367, 16, 100074, 14, 9),
    (368, 17, 100074, 12, 4),
    (369, 18, 100074, 10, 0),
    (370, 19, 100074, 12, 0),
    (371, 15, 100075, 7, 5),
    (372, 16, 100075, 3, 9),
    (373, 17, 100075, 0, 9),
    (374, 18, 100075, 13, 10),
    (375, 19, 100075, 4, 6);
INSERT INTO `performance` (record_id, member_id, match_id, kills, deaths) VALUES
    (376, 15, 100076, 0, 0),
    (377, 16, 100076, 13, 5),
    (378, 17, 100076, 8, 2),
    (379, 18, 100076, 1, 3),
    (380, 19, 100076, 0, 7),
    (381, 15, 100077, 12, 7),
    (382, 16, 100077, 9, 6),
    (383, 17, 100077, 5, 7),
    (384, 18, 100077, 9, 4),
    (385, 19, 100077, 9, 7);

-- =====================================================================
-- Блок 1. Завдання лабораторної: SQL Joins
-- =====================================================================

-- Завдання 5.1 (Aliases): список керівників (Менеджери)
SELECT Managers.member_id       AS 'Manager ID',
       Managers.last_name       AS 'Manager Last Name',
       Managers.first_name      AS 'Manager First Name',
       Managers.role            AS 'Manager Title',
       Managers.join_date       AS 'Manager Join Date'
FROM member AS Managers
WHERE Managers.role IN ('Owner', 'Manager', 'Coach', 'Captain');

-- Завдання 5.2 (Self Join): учасники та їхні керівники
SELECT Members.member_id        AS 'Member ID',
       Members.last_name        AS 'Member Last Name',
       Members.first_name       AS 'Member First Name',
       Members.role             AS 'Member Title',
       Members.join_date        AS 'Join Date',
       Managers.member_id       AS 'Manager ID',
       Managers.last_name       AS 'Manager Last Name',
       Managers.first_name      AS 'Manager First Name',
       Managers.role            AS 'Manager Title'
FROM member AS Members, member AS Managers
WHERE Members.captain_id = Managers.member_id;

-- Завдання 5.3 (Equijoin): учасники та назви їхніх складів
SELECT Members.member_id        AS 'Member ID',
       Members.last_name        AS 'Member Last Name',
       Members.first_name       AS 'Member First Name',
       Members.role             AS 'Member Title',
       Squads.squad_name        AS 'Squad Name'
FROM member AS Members, squad AS Squads
WHERE Members.squad_id = Squads.squad_id;

-- Завдання 5.4 (INNER JOIN): учасники, які грали в матчах, і момент матчу
SELECT m.member_id      AS 'Member ID',
       m.last_name      AS 'Member Last Name',
       m.first_name     AS 'Member First Name',
       m.role           AS 'Member Title',
       g.match_id       AS 'Match',
       g.match_moment   AS 'Match moment'
FROM member AS m
INNER JOIN performance AS p ON m.member_id = p.member_id
INNER JOIN game_match  AS g ON p.match_id  = g.match_id;

-- Завдання 5.5 (NATURAL JOIN): те саме через NATURAL JOIN (спільні стовпці member_id, match_id)
SELECT member_id    AS 'Member ID',
       last_name    AS 'Member Last Name',
       first_name   AS 'Member First Name',
       role         AS 'Member Title',
       match_id     AS 'Match',
       match_moment AS 'Match moment'
FROM member
NATURAL JOIN performance
NATURAL JOIN game_match;

-- Завдання 5.6 (JOIN кількох таблиць): гравці, матчі та суперники
SELECT m.member_id      AS 'Member ID',
       m.nickname       AS 'Nickname',
       m.role           AS 'Member Title',
       g.match_id       AS 'Match',
       g.match_moment   AS 'Match moment',
       o.opponent_id    AS 'Opponent ID',
       o.team_name      AS 'Opponent Team',
       o.country        AS 'Opponent Country'
FROM member AS m
JOIN performance AS p ON m.member_id   = p.member_id
JOIN game_match  AS g ON p.match_id    = g.match_id
JOIN opponent    AS o ON g.opponent_id = o.opponent_id;

-- Завдання 5.7 (LEFT JOIN): матчі без зареєстрованого суперника (шоу-матчі)
SELECT m.member_id      AS 'Member ID',
       m.nickname       AS 'Nickname',
       g.match_id       AS 'Match',
       g.match_moment   AS 'Match moment',
       o.team_name      AS 'Opponent Team'
FROM member AS m
JOIN performance AS p     ON m.member_id   = p.member_id
JOIN game_match  AS g     ON p.match_id    = g.match_id
LEFT JOIN opponent AS o   ON g.opponent_id = o.opponent_id
WHERE o.opponent_id IS NULL;

-- Завдання 5.8 (LEFT JOIN): організаційна структура команди
SELECT m.member_id                          AS 'Member ID',
       CONCAT(m.first_name, ' ', m.last_name) AS 'Member',
       m.role                               AS 'Title',
       s.squad_name                         AS 'Squad',
       s.city                               AS 'City',
       boss.member_id                       AS 'Manager ID',
       CONCAT(boss.first_name, ' ', boss.last_name) AS 'Manager',
       boss.role                            AS 'Manager Title'
FROM member AS m
LEFT JOIN squad  AS s    ON m.squad_id   = s.squad_id
LEFT JOIN member AS boss ON m.captain_id = boss.member_id
ORDER BY m.member_id;

-- Завдання 5.9 (UNION): хто може / не може виходити на сервер у матчі
SELECT member_id AS 'Member ID', nickname AS 'Nickname', role AS 'Title', 'Може грати в матчах' AS 'Status'
FROM member
WHERE role IN ('Player', 'Captain')
UNION
SELECT member_id, nickname, role, 'Не грає в матчах'
FROM member
WHERE role NOT IN ('Player', 'Captain')
ORDER BY 1;

-- =====================================================================
-- Блок 2. Домашнє завдання
-- =====================================================================

-- ДЗ 1: усі записи статистики з турніром, матчем і суперником (сортування за Record ID)
-- спосіб 1: JOIN ... ON
SELECT p.record_id          AS 'Record ID',
       t.tournament_name    AS 'Tournament name',
       t.game               AS 'Game',
       g.match_id           AS 'Match ID',
       g.match_moment       AS 'Match moment',
       o.team_name          AS 'Opponent team',
       m.nickname           AS 'Player'
FROM performance AS p
JOIN game_match  AS g ON p.match_id      = g.match_id
JOIN tournament  AS t ON g.tournament_id = t.tournament_id
JOIN member      AS m ON p.member_id     = m.member_id
LEFT JOIN opponent AS o ON g.opponent_id = o.opponent_id
ORDER BY p.record_id;

-- спосіб 2: перелік таблиць у FROM + умови у WHERE (equijoin)
SELECT p.record_id          AS 'Record ID',
       t.tournament_name    AS 'Tournament name',
       t.game               AS 'Game',
       g.match_id           AS 'Match ID',
       g.match_moment       AS 'Match moment',
       o.team_name          AS 'Opponent team',
       m.nickname           AS 'Player'
FROM performance p, game_match g, tournament t, member m, opponent o
WHERE p.match_id = g.match_id
  AND g.tournament_id = t.tournament_id
  AND p.member_id = m.member_id
  AND g.opponent_id = o.opponent_id
ORDER BY p.record_id;

-- ДЗ 2: гравці складу 'NOVA CS2' і матчі з '2024-08-01' по '2024-12-31'
SELECT p.record_id          AS 'Record ID',
       m.first_name         AS 'First name',
       m.last_name          AS 'Last name',
       t.tournament_name    AS 'Tournament name',
       g.match_id           AS 'Match ID',
       g.match_moment       AS 'Match moment',
       g.result             AS 'Result'
FROM member AS m
JOIN squad       AS s ON m.squad_id      = s.squad_id
JOIN performance AS p ON m.member_id     = p.member_id
JOIN game_match  AS g ON p.match_id      = g.match_id
JOIN tournament  AS t ON g.tournament_id = t.tournament_id
WHERE s.squad_name = 'NOVA CS2'
  AND g.match_moment BETWEEN '2024-08-01' AND '2024-12-31 23:59:59'
ORDER BY p.record_id;

-- ДЗ 3: усі суперники, суперники без матчів і матчі без суперників
-- (FULL OUTER JOIN у MySQL немає, тому LEFT JOIN + UNION + RIGHT JOIN)
SELECT o.opponent_id AS 'Opponent ID', o.team_name AS 'Team', o.country AS 'Country',
       g.match_id AS 'Match ID', g.match_moment AS 'Match Moment'
FROM opponent AS o
LEFT JOIN game_match AS g ON o.opponent_id = g.opponent_id
UNION
SELECT o.opponent_id, o.team_name, o.country, g.match_id, g.match_moment
FROM opponent AS o
RIGHT JOIN game_match AS g ON o.opponent_id = g.opponent_id
ORDER BY 4;
