 show databases;
+---------------------+
| Database            |
+---------------------+
| csda                |
| information_schema  |
| intern_training_db  |
| mysql               |
| performance_schema  |
| sys                 |
| web_student_tracker |
+---------------------+
7 rows in set (0.12 sec)

mysql> use intern_training_db;
Database changed
mysql> CREATE TABLE departments (
    ->     department_id INT PRIMARY KEY,
    ->     department_name VARCHAR(50) NOT NULL,
    ->     location VARCHAR(50)
    -> );
Query OK, 0 rows affected (0.12 sec)

mysql> CREATE TABLE employees (
    ->     employee_id INT PRIMARY KEY,
    ->     employee_name VARCHAR(50) NOT NULL,
    ->     salary DECIMAL(10,2),
    ->     department_id INT,
    ->     CONSTRAINT fk_department
    ->         FOREIGN KEY (department_id)
    ->         REFERENCES departments(department_id)
    ->         ON DELETE CASCADE
    -> );
Query OK, 0 rows affected (0.09 sec)

mysql> INSERT INTO departments VALUES
    -> (1, 'HR', 'Mumbai'),
    -> (2, 'IT', 'Bangalore'),
    -> (3, 'Finance', 'Delhi');
Query OK, 3 rows affected (0.01 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> INSERT INTO employees VALUES
    -> (101, 'Amit', 50000, 1),
    -> (102, 'Riya', 65000, 2),
    -> (103, 'Karan', 70000, 3);
Query OK, 3 rows affected (0.02 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM employees;
+-------------+---------------+----------+---------------+
| employee_id | employee_name | salary   | department_id |
+-------------+---------------+----------+---------------+
|         101 | Amit          | 50000.00 |             1 |
|         102 | Riya          | 65000.00 |             2 |
|         103 | Karan         | 70000.00 |             3 |
+-------------+---------------+----------+---------------+
3 rows in set (0.00 sec)

mysql> DELETE FROM departments WHERE department_id = 2;
Query OK, 1 row affected (0.01 sec)

mysql> SELECT * FROM employees;
+-------------+---------------+----------+---------------+
| employee_id | employee_name | salary   | department_id |
+-------------+---------------+----------+---------------+
|         101 | Amit          | 50000.00 |             1 |
|         103 | Karan         | 70000.00 |             3 |
+-------------+---------------+----------+---------------+
2 rows in set (0.00 sec)
