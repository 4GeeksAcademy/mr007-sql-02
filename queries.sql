--- Q1
SELECT s.name, c.title, e.completion_percentage
FROM enrollments e
INNER JOIN courses c
  ON e.course_id = c.id
INNER JOIN students s
  ON e.student_id = s.id;

--- Q2
SELECT s.name, s.email, c.title
FROM enrollments e
INNER JOIN courses c
  ON e.course_id = c.id
INNER JOIN students s
  ON e.student_id = s.id
WHERE e.passed = true;


--- Q3
SELECT 
  c.instructor_name,
  AVG(e.completion_percentage) AS completion_avrage
FROM enrollments e
INNER JOIN courses c
  ON e.course_id = c.id
INNER JOIN students s
  ON e.student_id = s.id
GROUP BY instructor_name
ORDER BY completion_avrage DESC;


--- Q4
SELECT s.name, e.enrollment_date
FROM students s
LEFT JOIN enrollments e
  ON e.student_id = s.id
WHERE e.enrollment_date IS NULL;

--- Q5
SELECT
  c.title,
  COUNT(e.student_id) AS course_enrollments
FROM courses c
LEFT JOIN enrollments e
  ON e.course_id = c.id
GROUP BY c.title
HAVING COUNT(e.student_id) = 0;


--- Q6
SELECT
  s.name,
  COUNT(e.course_id) AS count_enrroled_courses
FROM students s
inner JOIN enrollments e
  ON e.course_id = s.id
GROUP BY s.name;


--- Q7
SELECT 
  c.category,
  SUM(c.monthly_fee) as total_revenue
FROM enrollments e
inner join courses c on e.course_id = c.id
group by c.category; 


--- Q8
SELECT 
  c.instructor_name,
  SUM(e.student_id) as instructors_student_amount
FROM enrollments e
inner join courses c on e.course_id = c.id
group by c.instructor_name; 


--- Q9
select *
from students s
left join enrollments e
  on s.id = e.student_id
where enrollment_date IS NULL;


--- Q10
select c.title, c.id, e.course_id
from courses c
left join enrollments e
  on c.id = e.course_id
where course_id is null;