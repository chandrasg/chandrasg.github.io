// Builds email links at runtime so the address is not present in the page source.
document.addEventListener("DOMContentLoaded", function () {
  document.querySelectorAll("a.js-email").forEach(function (link) {
    var address = link.dataset.user + "@" + link.dataset.domain;
    link.href = "mailto:" + address;
    var text = link.querySelector(".js-email-text");
    if (text) text.textContent = address;
  });
});
