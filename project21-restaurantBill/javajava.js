function calculate_price()
    {
        var price = parseInt(document.getElementById('cena').value); // Find the entered price data.
        console.log(price);
        var people_count = parseInt(document.getElementById('cilveku_skaits').value); // Find the entered number of people.
        console.log(people_count);
        var tip = tip_choice;
        var bill_payment_type = bill_type;
        var total_sum = 0;
        console.log("price is: ",price)
        var tip_amount = 0;


        switch(tip)  // switch could be replaced with if statements
        {
            case "slikta":
                console.log("bad tip");
            break;

            case "normala":
                console.log("normal tip");
                tip_amount = ((price/100)*5);
                console.log("tip amount:", tip_amount)
            break;

            case "laba":
                console.log("good tip");
                tip_amount = ((price/100)*10);
                console.log("tip amount:", tip_amount)
            break;

            case "loti_laba":
                console.log("very good tip");
                tip_amount = ((price/100)*20);
                console.log("tip amount:", tip_amount)
            break;
            
            default:
                console.log("how did you manage to break this");
                break;
        };

        switch(bill_payment_type) 
        {
            case "visu_rekinu":
                console.log("we will pay for everything")
                price = (price + tip_amount)/people_count
                console.log(price)
                total_sum = parseFloat(price).toFixed(2);
                document.getElementById("kopsummas_id").innerHTML = total_sum;
            break;

            case "dzeramnauda":
                console.log("i will pay for everything and a part of the tip")
                price = price + tip_amount/people_count;
                total_sum = parseFloat(price).toFixed(2);
                document.getElementById("kopsummas_id").innerHTML = total_sum;
            break;
            
            default:
                console.log("how did you manage to break this")
                break;
        };
    };


    // The goal of this set of functions is to disable or enable the other checkbox buttons in the container depending on whether the user has clicked (or not clicked) one of the buttons.
    var tip_choice;
    var bill_type;
    var total_sum;
    document.querySelectorAll(".checkbox_container").forEach(function(checkbox_container) //Find all checkbox containers with the class "checkbox_container" and run a loop.
    {
        checkbox_container.addEventListener("click", function(event)//To activate this function, the user must click on one of the interactive elements inside the container.
        {
            var clickedButton = event.target; // Find the button the user clicked.
            var clickedButtonId = event.target.getAttribute("id");
            if(clickedButton.type == "checkbox") //Check if the clicked button type is "checkbox", if it is then run a new function with parameters - the clicked button and the button container.
            {
                disable_or_enable_checkbox(clickedButton, checkbox_container, clickedButtonId);
            }
        });
    });

    function disable_or_enable_checkbox(clickedButton1, checkbox_container, clickedButtonId)
    {
        var inputsContainer = checkbox_container; 
        var checkboxInputs = inputsContainer.querySelectorAll('input[type="checkbox"]'); //find all checkboxes that belong to the container
        checkboxInputs.forEach(function(checkbox) //Run a loop where each checkbox in the container goes through multiple conditions
        {
        if (checkbox != clickedButton1 && clickedButton1.checked == true) //the function checks if the checkbox is NOT the clicked button and if the clicked checkbox value is true (the user selected the checkbox)
            {
                checkbox.disabled = true; //If the condition is met, then all other buttons except the clicked one will be disabled
                if (inputsContainer.id == "input1-container")
                {
                    tip_choice = clickedButtonId;
                }
                else if (inputsContainer.id == "input2-container")
                {
                    bill_type = clickedButtonId;
                }
            }
        else if(checkbox != clickedButton1 && clickedButton1.checked == false) //the same function is executed, but in this case we check if the clicked button value is NOT true (checkbox was unchecked [clicked a second time])
            {
                checkbox.disabled = false; //If the condition is met, then all other buttons are enabled.
            }
        });
    };
