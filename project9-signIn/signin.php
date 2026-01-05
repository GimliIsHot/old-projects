<!DOCTYPE html>
<html>
    <body>
        <div class="main">
            <h1>Sign In</h1>
                <form>
                    <label for="username">Username:</label><br>
                    <input type="text" id="username" placeholder="Enter your Username" required><br>

                    <label for="password">Password:</label><br>
                    <input type="text" id="password" placeholder="Enter your Password" required><br>

                    <label for="name">Name:</label><br>
                    <input type="text" id="name" placeholder="Enter your Name" required><br>

                    <label for="surname">Surname:</label><br>
                    <input type="text" id="surname" placeholder="Enter your Surname" required><br><br>

                    <button type="button" onclick="Submit(event)">Submit</button>
                </form>
                <p>Already have an account? <a href="http://localhost/login.php"style="text-decoration: none;">Log in</a></p>
        </div>
    </body>
</html>
<script>

    function Submit(event)
    {
        event.preventDefault();

        var username = document.getElementById("username").value;
        var password = document.getElementById("password").value;
        var name = document.getElementById("name").value;
        var surname = document.getElementById("surname").value;

        let SignInData = new FormData();

        SignInData.append('username1', username);
        SignInData.append('password1', password);
        SignInData.append('name1', name);
        SignInData.append('surname1', surname);

        fetch("savesignininfo.php", //fetch = we create a link to such and such page address
        {
            method: 'post', //method that does not show sender data from Let Data
            body: SignInData, //data that we send
        })
        .then(x => x.text()) //when and IF the link is successfully created, then we collect the link information in variable x in text form
        .then(y => 
        {
            document.getElementById("username").value = y
        });

        var answer = document.getElementById("username").value;
        var checktimebutton = document.getElementById("CheckTime");

        if (answer == "account created succesfully") 
        {
            checktimebutton.disabled = false;
            console.log("Account created succesfully");
        }

    };

</script>
