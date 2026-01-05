<!DOCTYPE html>
<html>
    <body>
        <div class="main">
            <h1>Log In</h1>
                <form>
                    <label for="username">Username:</label><br>
                    <input type="text" id="username" placeholder="Enter your Username" required><br>

                    <label for="password">Password:</label><br>
                    <input type="text" id="password" placeholder="Enter your Password" required><br><br>

                    <button type="button" onclick="LogIn(event)">Submit</button><br><br>
                    <button id="CheckTime" type="button" onclick="TimeCheck()" disabled>CheckTime</button>
                </form>
                <p>Don't have an account? <a href="http://localhost/signin.php"style="text-decoration: none;">Create an account</a></p>
        </div> 
    </body>
</html>

<script>

    var user_id = 0;

    function LogIn(event)
    {
        
        event.preventDefault();

        var username = document.getElementById("username").value;
        var password = document.getElementById("password").value;
        let Data = new FormData();

        Data.append('username1', username);
        Data.append('password1', password);

        fetch("savelogininfo.php", //fetch = we create a link to such and such page address
        {
            method: 'post', //method that does not show sender data from Let Data
            body: Data, //data that we send
        })
        .then(x => x.text()) //when and IF the link is successfully created, then we collect the link information in variable x in text form
        .then(y => 
        {
            document.getElementById("username").value = y;
            document.getElementById("password").value = y;
            user_id = document.getElementById("password").value;
            console.log(user_id);   
            document.getElementById("CheckTime").disabled = false;
        }); //y is the converted variable x value. which we then output with alert   
    };
 
    function TimeCheck()
    {
        console.log("TimeCheck");  
        let LogInInfo = new FormData();

        LogInInfo.append('user_id1', user_id);

        fetch("check_time.php",
        {
            method: 'post',
            body: LogInInfo,
        })
        .then(x => x.text())
        .then(y =>
        {
            alert(y);
        });
    };

</script>
