# Завдання 1. Розширена ER-модель БД «company»

**Студент(ка):** Боковенко О.

| Файл | Опис |
|---|---|
| `Bokovenko_Lab2_ER_company.drawio` | діаграма для https://app.diagrams.net/ |
| `Bokovenko_Lab2_ER_company.png` | картинка для звіту |
| `Bokovenko_Lab2_ER_company_code.txt` | код діаграми (Extras → Edit Diagram) |

![ER company](Bokovenko_Lab2_ER_company.png)

## Сутності та атрибути
| Сутність | Атрибути (PK **жирним**, *курсив* — необовʼязкові) |
|---|---|
| department | **department_id**, department_name, city, street, *building_no* |
| employee | **employee_id**, user_name, first_name, last_name, position, employment_date, *department_id* (FK), *manager_id* (FK), rate, *bonus* |
| customer | **customer_id**, first_name, last_name, gender, birth_date, phone_number, email, *discount* |
| product | **product_id**, product_name, product_description, category, manufacturer, product_type, amount, price |
| orders | **orders_id**, employee_id (FK), product_id (FK), customer_id (FK), transaction_type, transaction_moment, amount |

## Зв'язки
| Зв'язок | Сутності | Тип |
|---|---|---|
| works_for | employee – department | N : 1 |
| manages | employee – employee | 1 : N (рекурсивний) |
| places | employee – orders | 1 : N |
| sells | product – orders | 1 : N |
| buys | customer – orders | 1 : N |

Кратність показано позначками crow's foot: «||» один, «o|» нуль або один, «o<» нуль або багато.
