-- cau 1
SELECT 
    c.course_name,
    i.instructor_name
FROM courses c
LEFT JOIN instructors i 
    ON c.instructor_id = i.instructor_id;

-- cau 2
SELECT *
FROM students
WHERE YEAR(date_of_birth) = 2005;

-- cau 3
SELECT 
    s.student_name,
    s.student_id,
    g.score
FROM grades g
JOIN students s 
    ON g.student_id = s.student_id
JOIN courses c 
    ON g.course_id = c.course_id
WHERE c.course_name = 'Lập trình Web'
ORDER BY g.score DESC; 

-- cau 4
SELECT 
    s.student_name,
    c.course_name,
    i.instructor_name
FROM enrollments e
JOIN students s 
    ON e.student_id = s.student_id
JOIN courses c 
    ON e.course_id = c.course_id
LEFT JOIN instructors i 
    ON c.instructor_id = i.instructor_id;