# SQL LAB. БД «gaming_team»

**Предметна область:** інформаційна система геймерської команди
**Виконав(ла):** Боковенко О.
**СУБД:** MySQL 5.7 / 8.x (MySQL Workbench)

| Папка | Тема | Головний файл |
|---|---|---|
| `Lab_2` | Концептуальна ER-модель (+ `company/`) | `Bokovenko_Lab2_ER_gaming_team.drawio` |
| `Lab_3` | Фізична модель БД | `gaming_team.sql`, `gaming_team_dbdesigner.txt` |
| `Lab_3.1` | ALTER TABLE, обмеження, дані | `Lab_3.1_gaming_team_alter_data.sql` |
| `Lab_4` | Прості запити | `Lab_4_gaming_team_simple_queries.sql` |
| `Lab_5` | SQL Joins | `Lab_5_gaming_team_joins.sql` |
| `Lab_6` | Функції, GROUP BY, HAVING | `Lab_6_gaming_team_functions_group_by.sql` |
| `Lab_7` | Вкладені запити | `Lab_7_gaming_team_subqueries.sql` |

## Як запустити
Кожен скрипт **самодостатній**: сам створює базу `gaming_team`, таблиці й дані. Тому його можна відкрити з GitHub (кнопка *Copy raw file*), вставити в нову вкладку MySQL Workbench і запустити `Ctrl+Shift+Enter`. Попередні лаби запускати не треба.

Якщо на сервері немає прав на `CREATE DATABASE`, закоментуй рядки `CREATE DATABASE` / `USE` і вибери свою схему в панелі SCHEMAS.

## Схема (після лаби 3.1)
`squad` 1—N `member` (керівник: `captain_id`) 1—N `performance` N—1 `game_match` N—1 `tournament`; `game_match` N—0..1 `opponent`.

Відповідність «company»: squad ~ department, member ~ employee, opponent ~ customer, tournament ~ product, game_match ~ invoice, performance ~ orders.
