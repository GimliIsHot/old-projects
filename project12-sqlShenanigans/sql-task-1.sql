SELECT v1.NAME FROM 
person_namesday v1
LEFT JOIN
person_namesday v2
ON v1.NAME LIKE CONCAT(LEFT(v2.name,1),'%',RIGHT(v2.name,1))
WHERE v2.name="placeholder"

#SELECT NAME FROM 
#person_namesday
#where NAME LIKE CONCAT(LEFT('placeholder',1),'%',RIGHT('placeholder',1))