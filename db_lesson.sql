-- Q1
CREATE TABLE departments (
department_id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(20) NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NULL,
updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP
);

-- Q2
ALTER TABLE people ADD department_id INT unsigned NULL AFTER email;

-- Q3
INSERT INTO departments (name) VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

INSERT INTO people (name, email, department_id, age, gender) VALUES
('営業一郎', 'Sales1@gizumo.jp', 1, 50, 1),
('営業二郎', 'Sales2@gizumo.jp', 1, 45, 1),
('営業三郎', 'Sales3@gizumo.jp', 1, 40, 1),
('開発一郎', 'Development1@gizumo.jp', 2, 40, 1),
('開発二郎', 'Development2@gizumo.jp', 2, 35, 1),
('開発三郎', 'Development3@gizumo.jp', 2, 30, 1),
('開発四郎', 'Development4@gizumo.jp', 2, 25, 1),
('経理太郎', 'Accounting@gizumo.jp', 3, 33, 1),
('人事太郎', 'HumanResources@gizumo.jp', 4, 44, 1),
('情報太郎', 'InformationSystems@gizumo.jp', 5, 55, 1)
;

INSERT INTO reports (person_id, content) VALUES
(1, '日報11_aaaaa'),
(1, '日報12_aaaaa'),
(2, '日報13_aaaaa'),
(2, '日報14_aaaaa'),
(3, '日報15_aaaaa'),
(3, '日報16_aaaaa'),
(3, '日報17_aaaaa'),
(4, '日報18_aaaaa'),
(4, '日報19_aaaaa'),
(90, '日報20_aaaaa')
;

-- Q4
UPDATE people SET department_id = 2 WHERE department_id IS NULL;

-- Q5
SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;

-- Q6
SELECT
  `name`, `email`, `age`
FROM
  `people`
WHERE
  `department_id` = 1
ORDER BY
  `created_at`;

/*
people テーブルの department_id カラムの値が1になっているレコードを
created_at カラムの値の昇順に並び替え
name・email・age カラムを取得
*/

-- Q7
SELECT name FROM people WHERE (gender = 2 AND age BETWEEN 20 AND 29) OR (gender = 1 AND age BETWEEN 40 AND 49);

-- Q8
SELECT * FROM people WHERE department_id = 1 ORDER BY age;

-- Q9
SELECT AVG(age) AS average_age FROM people WHERE gender = 2;

-- Q10
SELECT departments.name, people.name, reports.content FROM departments INNER JOIN people USING (department_id) INNER JOIN reports USING (person_id);

-- Q11
SELECT name FROM people LEFT OUTER JOIN reports USING (person_id) WHERE content IS NULL;