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
    // prepare and bind

$username1 = $_POST['username1'];//post method collects variables from javascript junk from post method
$password1 = $_POST['password1'];
$sql="SELECT login(?, ?) as rez"; //? marks mean i can put anything in there, and the whole select login thing is the same thing you'd launch in a query
$stmt = $conn->prepare($sql); //will check if the query is correct 
$stmt->bind_param("ss", $username1, $password1);//bind_param puts the question mark variables, ss = two string variables so ?? = ss, ???=sss 
$stmt->execute(); //we run the function
$result = $stmt->get_result();//the obtained results(record) from the function we put in variable result in one or more rows form
$row = $result->fetch_assoc();//fetch assoc splits the row COLUMNS 
echo $row["rez"];//we take only the rez column
 
// =$sql = "SELECT login('".$POST['username1']."', '".$POST['password1']."')";
?>
