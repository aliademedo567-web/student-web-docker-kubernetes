const clickButton = document.getElementById("clickButton");
const countDisplay = document.getElementById("count");

let clickCount = 0;

clickButton.addEventListener("click", () => {
  clickCount += 1;
  countDisplay.textContent = clickCount;
});
