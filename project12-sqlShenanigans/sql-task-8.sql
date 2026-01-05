SELECT MIN(v1.NAME), MAX(v1.NAME)
FROM
person_namesday v1
LEFT JOIN
person_namesday v2
on LEFT(v1.NAME,1) = RIGHT(v2.name,1)
WHERE
v2.name="placeholder"