function copyTo(from, to)
{
    document.getElementById(to).innerHTML = document.getElementById(from).value;
}

function changecolor(elementID, color, random)
{
    if (random == false)
    {
        if (document.getElementById(elementID).style['background-color'] == color)
        {
            document.getElementById(elementID).style['background-color'] = 'rgb(224, 204, 190)';
        }
        else
        {
            document.getElementById(elementID).style['background-color'] = color;
        }
    }
    else
    {
        var presetColors = ['red', 'blue', 'green', 'orange', 'yellow'];
        var selector = Math.floor(Math.random() * 5);

        document.getElementById(elementID).style['background-color'] = presetColors[selector];
    }
}



function swapInvisible(elementID)
{
    if (document.getElementById(elementID).style['display'] == 'none')
    {
        document.getElementById(elementID).style['display'] = 'inline-block';
    }
    else
    {
        document.getElementById(elementID).style['display'] = 'none';
    }
}

function countUp(elementID, delay)
{
    if (isTimerOn)
    {
        if (parseInt(document.getElementById(elementID).innerHTML) < 10)
        {
            document.getElementById(elementID).innerHTML = parseInt(document.getElementById(elementID).innerHTML)+1;
            sleep(delay).then(() => { countUp(elementID, delay) });
        }
        else
        {
            isTimerOn = false
        }
    }
    else
    {
        document.getElementById(elementID).innerHTML = 0;
    }
}

function changeEverything()
{
    document.body.style['backgroundColor'] = "#000000";
    var allBoxes = document.getElementsByClassName('box');
    for (let i = 0; i < allBoxes.length; i++)
    {
        allBoxes[i].style['backgroundColor'] = "#18D5E1";
    }
}

function timer(elementID, timer, delay)
{
    isTimerOn = timer;
    sleep(delay).then(() => { countUp(elementID, delay) });
}



function sleep(ms) 
{
    return new Promise(resolve => setTimeout(resolve, ms));
}

var isTimerOn = false;

function izdevasfunkcija(elementID)
{
    document.getElementById(elementID).innerHTML = "tev izdevas woohoo";
}

function changeToInvisible(elementID)
{
    document.getElementById(elementID).style['display'] = 'none';

}