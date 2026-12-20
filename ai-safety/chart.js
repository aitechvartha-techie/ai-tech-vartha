const cardSwitch = document.querySelector('#cards');
const safetyBars = [...document.querySelectorAll('.plot .actions')];
const label = document.querySelector('#series-name');
const growthLabel = document.querySelector('#growth-label');
const growthRate = document.querySelector('#growth-rate');

function updateComparison() {
  const includeCards = cardSwitch.checked;
  const counts = safetyBars.map(bar => {
    const total = Number(bar.dataset.actions) + (includeCards ? Number(bar.dataset.cards) : 0);
    bar.style.setProperty('--value', total);
    bar.textContent = total;
    return total;
  });

  const growth = (counts[3] / counts[2] - 1) * 100;
  label.textContent = includeCards ? 'Actions plus cards' : 'Safety actions';
  growthLabel.textContent = label.textContent;
  growthRate.textContent = '+' + growth.toFixed(1) + '%';
}

document.querySelector('#chart-control').hidden = false;
cardSwitch.addEventListener('change', updateComparison);
window.addEventListener('pageshow', updateComparison);
updateComparison();
