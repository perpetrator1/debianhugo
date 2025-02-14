import Typewriter from "typewriter-effect/dist/core";

var header = document.getElementById("header");

var typewriter = new Typewriter(header, {
  loop: true,
  delay: 75,
});

typewriter
  .typeString('<span style="color: #d31156;">Debian</span>')
  .pauseFor(1000)
  .deleteChars(6)
  .typeString("mirror")
  .pauseFor(1000)
  .deleteChars(6)
  .typeString("platform")
  .pauseFor(1000)
  .start();

const validHashes = ["#amd64", "#arm64"];

function showTab(tabId) {
  document
    .querySelectorAll(".download-tab")
    .forEach((li) => li.classList.remove("active"));
  document
    .querySelectorAll(".tab-pane")
    .forEach((content) => content.classList.remove("active"));

  const activeLink = document.querySelector(`a[href="${tabId}"]`);
  if (activeLink) {
    activeLink.parentElement.classList.add("active");
  }

  const activeTab = document.querySelector(tabId);
  if (activeTab) {
    activeTab.classList.add("active");
  }
}

// Event listener for anchor link clicks
document.querySelectorAll(".downloads-tabs a").forEach((tab) => {
  tab.addEventListener("click", function (e) {
    e.preventDefault();
    const tabId = this.getAttribute("href");
    showTab(tabId);
    window.location.hash = tabId;
  });
});

// Event listener for hash changes
window.addEventListener("hashchange", function () {
  const tabId = window.location.hash || "#amd64";
  if (validHashes.includes(tabId)) {
    showTab(tabId);
  }
});

// Show the tab based on the current hash on page load
window.addEventListener("load", function () {
  const tabId = window.location.hash || "#amd64";
  if (validHashes.includes(tabId)) {
    showTab(tabId);
  }
});

// Initial setup to ensure only the first tab pane is active on load
window.addEventListener("DOMContentLoaded", function () {
  const firstTabPane = document.querySelector(".tab-pane");
  const allTabPanes = document.querySelectorAll(".tab-pane");

  allTabPanes.forEach((pane, index) => {
    if (index !== 0) {
      pane.classList.remove("active");
    }
  });

  const firstTabLi = document.querySelector(".downloads-tabs li");
  if (firstTabLi) {
    firstTabLi.classList.add("active");
  }
});

// Function to handle the change event for select dropdowns
document.querySelectorAll(".cdmirrors").forEach((select) => {
  select.addEventListener("change", function () {
    const selectedMirror = this.value;
    console.log(selectedMirror);
    const isoLink = this.parentElement.previousElementSibling;
    console.log(isoLink);

    if (isoLink) {
      const originalUrl = isoLink.href;
      const newUrl = originalUrl.replace(
        /https:\/\/cdimage\.debian\.org\/debian-cd\//,
        selectedMirror,
      ); // Replace the base URL with the selected mirror

      //   isoLink.href = newUrl; // Update the href of the <a> element

      window.location.href = newUrl; // This will start the download

      this.selectedIndex = 0;
    }
  });
});
