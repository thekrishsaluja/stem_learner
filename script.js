document.getElementById('goBtn').addEventListener('click', () => {
  const select = document.getElementById('subjectSelect');
  const value = select.value;

  if (!value) {
    alert('Please choose a subject.');
    return;
  }

  const comingSoon = new Set(['genchem.html', 'mech.html']);

  if (comingSoon.has(value)) {
    alert('Thanks for your interest! Resources for this subject are coming soon.');
    return;
  }

  window.location.href = value;
});
