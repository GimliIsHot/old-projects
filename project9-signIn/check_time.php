<?php
    $servername = "127.0.0.1"; 
	$username = "root";
	$password = "";
	$dbname = "metodes"; //database name

	// Create connection
	$conn = new mysqli($servername, $username, $password, $dbname);
	// Check connection
	if ($conn->connect_error) 
    {
	  die("Connection failed: " . $conn->connect_error);
	}

    $loginid = $_POST['user_id1'];
    $sql = "SELECT fun_data(?) as rez";
    $sqlcheck = $conn->prepare($sql);
    $sqlcheck->bind_param("i", $loginid);
    $sqlcheck->execute();
    $result = $sqlcheck->get_result();
    $row = $result->fetch_assoc();
    echo $row["rez"];
?>