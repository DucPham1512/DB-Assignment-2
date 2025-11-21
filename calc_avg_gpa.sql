WITH course_grade AS (
    SELECT
        at.Stu_id,
        b.Course_id,
        SUM(at.Grade * a.Percentile / 100) AS course_raw_score
    FROM assign_to at
    JOIN assignment a 
        ON at.Assignment_id = a.Assignment_id
    JOIN (
        SELECT
            Resource_id,
            MIN(Course_id) AS Course_id
        FROM belong_to
        GROUP BY Resource_id
    ) b
        ON a.Assignment_id = b.Resource_id
    GROUP BY at.Stu_id, b.Course_id
),
course_gpa AS (
    SELECT
        cg.Stu_id,
        cg.Course_id,
        cg.course_raw_score,

        CASE
            WHEN cg.course_raw_score >= 8.5 THEN 4.0      -- A
            WHEN cg.course_raw_score >= 8.0 THEN 3.5      -- B+
            WHEN cg.course_raw_score >= 7.0 THEN 3.0      -- B
            WHEN cg.course_raw_score >= 6.5 THEN 2.5      -- C+
            WHEN cg.course_raw_score >= 5.5 THEN 2.0      -- C
            WHEN cg.course_raw_score >= 5.0 THEN 1.5      -- D+
            WHEN cg.course_raw_score >= 4.0 THEN 1.0      -- D
            ELSE 0                                        -- F
        END AS gpa4
        FROM course_grade cg
)


SELECT
    s.User_id      AS Stu_id,
    ROUND(SUM(cg.gpa4 * c.Credit) / SUM(c.Credit), 1) as Average_gpa
FROM course_gpa cg
JOIN course c ON cg.Course_id = c.Course_id
JOIN student s ON s.User_id = cg.Stu_id
GROUP BY s.User_id;