// inspect element browseri -> console, tur jāparādās šim tekstam.
console.log('Ready to code!');

// Tiek nodefinēts mainīgais, izvēloties elementu ar klasi 'header'
const clickButton = document.querySelector('.header');

let isClicked = false;
let clickedMore = false;

/* Nodefinētajam mainīgajam ,kas ir poga, tiek piešķirts Event listener, ar kura
palīdzību tiek veiktas funkciju izpildes uz klikšķi */
clickButton.addEventListener('click', () => {
    if(!isClicked) {
        clickButton.style.color = 'black';
        clickButton.innerHTML = 'Nice! Maybe again?';
        isClicked = true;
    } else {
        clickedMore = true;
    }
    if(clickedMore) {
        clickButton.innerHTML += ' again?'
    }
});

function MyFunction1(button)
{
    if (button.style.backgroundColor === 'darkred') {
        button.style.backgroundColor = 'blue';
    }
    else {
        button.style.backgroundColor = 'darkred';
    }
}
function MyFunction2(button)
{
    if (button.style.padding === '10px')
    {
        button.style.padding = '40px';
    }
    else
    {
        button.style.padding = '10px';
    }
}

function MyFunction3(button)
{
    if (button.style.marginLeft === '0px') {
        button.style.marginLeft = '30px';
    }
    else
    {
        button.style.marginLeft = '0px';
    }
}

function MyFunction4(button)
{
    var currentFontSize = parseFloat(window.getComputedStyle(button).fontSize);
    currentFontSize += 5;
   
    if (currentFontSize > 30)
    {
        currentFontSize = 20;
    }
    button.style.fontSize = currentFontSize + 'px';
}

function MyFunction5(button)
{
    var currentWidth = parseFloat(window.getComputedStyle(button).width);
    currentWidth += 30;

    if (currentWidth > 200)
    {
        currentWidth = 100;
    }
    button.style.width = currentWidth + 'px';
}