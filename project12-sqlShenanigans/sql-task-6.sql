SELECT v1.NAME, v1.month,v1.day FROM
person_namesday v1
LEFT JOIN
person_namesday v2
on LEFT(v1.name,1)=LEFT(v2.name,1) 
WHERE 
v2.name="placeholder"
ORDER BY MONTH DESC, DAY ASC