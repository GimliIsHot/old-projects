SELECT v1.NAME, v1.Month from
person_namesday v1
LEFT JOIN
person_namesday v2
ON 
v1.MONTH=month(DATE_ADD(curdate(), INTERVAL v2.day month))
WHERE
v2.name="placeholder";

#SELECT NAME, MONTH from
#person_namesday 
#WHERE MONTH(DATE_ADD('2023-12-30', INTERVAL 30 MONTH)) = MONTH