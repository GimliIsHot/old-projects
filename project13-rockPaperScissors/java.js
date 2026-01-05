
    window.onload = loopingthing;
    function loopingthing() 
    {
        var button = document.getElementById("item2");
        var icons = ['fa-solid fa-square', 'fa-solid fa-scroll', 'fa-solid fa-scissors'];
        var currentIndex = 0;

        function changeIcon() 
        {   
            button.className = icons[currentIndex];
            currentIndex = (currentIndex + 1) % icons.length; //loops basically
            setTimeout(function()
            {
            if(loop == true)
                {
                    changeIcon();
                }

            }, 1000);
        }
        changeIcon()
    };

    var loop = true;
    //dotaja sadala pogam ir pieskirtas ipasibas kuras palaiz funkcijas
    document.getElementById("rock").addEventListener("click", function()
    {
        document.getElementById("item1").className = 'fa-solid fa-square';
        loop = false;
        gaming("rock")
    });
    document.getElementById("paper").addEventListener("click", function()
    {
        document.getElementById("item1").className = 'fa-solid fa-scroll';
        loop = false;
        gaming("paper")
    });
    document.getElementById("scissors").addEventListener("click", function()
    {
        document.getElementById("item1").className = 'fa-solid fa-scissors';
        loop = false;
        gaming("scissors")
    });


    //saja sadala notiek punktu pieskirsana un bota darbosanas
    function gaming(item) 
    {
    var thing = document.getElementById("item1");
    var thing2 = document.getElementById("item2");
    var header = document.getElementById("trashgame");
    var p1score = parseInt(document.getElementById("player1_score").innerHTML);
    var p2score = parseInt(document.getElementById("player2_score").innerHTML);
    console.log(p1score, p2score);


    var help = 
    {
        "rock": "fa-solid fa-square",
        "paper": "fa-solid fa-scroll",
        "scissors": "fa-solid fa-scissors"
    };
    //izvelamies random key elementu no help
    const pickElements = document.querySelectorAll('.pick');
    var randomIndex = Math.floor(Math.random() * Object.keys(help).length); //izvelamies random skaitli (0, 1, 2)
    var options = Object.keys(help); //izveido array [rock, paper, scissors]
    var garbageitem = options[randomIndex]; //izvelamies no array random elementu 
    thing2.className = help[garbageitem]; //pieskiram objekta []ielikta ELEMENTA IPASIBU (piemeram, rock elementa ipasiba ir fa-solid fa-square)
    console.log(help[garbageitem])
    console.log(item)
    // objekts ar nosacijumiem
    var outcomes = {
        "rock": { "rock": "draw", "paper": "win", "scissors": "lose" },
        "paper": { "rock": "lose", "paper": "draw", "scissors": "win" },
        "scissors": { "rock": "win", "paper": "lose", "scissors": "draw" }
    };
    var outcome = outcomes[garbageitem][item];
    console.log(outcome)
    //switch kura tiek izpilditi uzvaras, zaudesanas un nicas nosacijumi
    switch (outcome) {
        case "win":
            thing.style.backgroundColor = "green";
            thing2.style.backgroundColor = "brown";
            document.getElementById("trashgame").textContent = "You win";
            p1score += 1;
            document.getElementById("player1_score").innerHTML = p1score;
            pickElements.forEach(element => 
            {
            element.disabled = true;
            });
            break;
        case "lose":
            thing.style.backgroundColor = "brown";
            thing2.style.backgroundColor = "green";
            document.getElementById("trashgame").textContent = "You lose";
            p2score += 1;
            document.getElementById("player2_score").innerHTML = p2score;
            pickElements.forEach(element => 
            {
            element.disabled = true;
            });
            break;
        case "draw":
            thing.style.backgroundColor = "green";
            thing2.style.backgroundColor = "green";
            document.getElementById("trashgame").textContent = "It's a draw";
            pickElements.forEach(element => 
            {
            element.disabled = true;
            });
            break;
    }
    //parbauda punktu skaitu un izpilda uzvaras nosacijumus
    if (p1score >= 3)
        {
            header.textContent = "You beat the game";
            document.querySelector('.container').style.backgroundColor = "#00BFFF";
            setTimeout(function() 
            {
                location.reload();
            }, 3000);
        }
    else if (p2score >= 3)
        {
            header.textContent = "damn, you suck"; 
            document.querySelector('.container').style.backgroundColor = "#CD5C5C";
            setTimeout(function() 

            {
                location.reload();
            }, 3000);
        }
        //partraukums pirms spele turpinas
    setTimeout(function() 
    {
        loop = true;
        thing.style.backgroundColor = "white";
        thing2.style.backgroundColor = "white";
        thing.className = 'fa-solid fa-circle';
        header.textContent = "Rock paper scissors game";
        loopingthing();
        pickElements.forEach(element => 
            {
            element.disabled = false;
            });
    }, 4000);
}