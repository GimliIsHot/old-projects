SELECT v1.NAME, v1.month FROM 
person_namesday v1
LEFT JOIN
person_namesday v2
on LEFT(v1.NAME,1)=Right(v2.name,1) AND v1.MONTH = v2.Month
WHERE 
v2.name ="placeholder"

#on LEFT(v1.NAME,1)=LEFT(v2.name,1) AND Right(v1.NAME,1)=Right(v2.name,1) AND v1.MONTH = v2.Month