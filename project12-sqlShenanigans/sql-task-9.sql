SELECT v1.NAME, v1.MONTH, v1.day, v1.type
	FROM
	person_namesday v1
	LEFT JOIN
	person_namesday v2
	ON WEEK(DATE(CONCAT(YEAR(CURDATE()),"-",v2.month,"-",v2.day))) = WEEK(DATE(CONCAT(YEAR(CURDATE()),"-",v1.month,"-",v1.day)))
	where
	v2.name="placeholder";
