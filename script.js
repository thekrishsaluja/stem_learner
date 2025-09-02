document.getElementById("goBtn").addEventListener("click", () => {
  const subject = document.getElementById("subjectSelect").value;
  if (subject) {
    window.location.href = subject;
  } else {
    alert("Please select a subject first!");
  }
});
