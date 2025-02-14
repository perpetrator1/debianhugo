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

function showTab(tabId) {
  // Remove active class from all tabs and hide all content
  console.log(document.querySelectorAll(".download-tab"));
  document
    .querySelectorAll(".download-tab")
    .forEach((li) => li.classList.remove("active"));
  document
    .querySelectorAll(".tab-pane")
    .forEach((content) => content.classList.remove("active"));

  // Add active class to the clicked tab's parent <li> and show the corresponding content
  const activeLink = document.querySelector(`a[href="${tabId}"]`);
  if (activeLink) {
    activeLink.parentElement.classList.add("active"); // Add active class to <li>
  }

  const activeTab = document.querySelector(tabId);
  if (activeTab) {
    activeTab.classList.add("active");
  }
}

// Event listener for anchor link clicks
document.querySelectorAll(".tabs a").forEach((tab) => {
  tab.addEventListener("click", function (e) {
    e.preventDefault(); // Prevent default anchor click behavior
    const tabId = this.getAttribute("href");
    showTab(tabId);
    window.location.hash = tabId; // Update the URL hash
  });
});

// Event listener for hash changes
window.addEventListener("hashchange", function () {
  const tabId = window.location.hash || "#amd64"; // Default to AMD64 if no hash
  showTab(tabId);
});

// Show the tab based on the current hash on page load
window.addEventListener("load", function () {
  // Set the first tab to active if no hash is present
  const tabId = window.location.hash || "#amd64"; // Default to AMD64
  showTab(tabId);
});

// Initial setup to ensure only the first tab pane is active on load
window.addEventListener("DOMContentLoaded", function () {
  const firstTabPane = document.querySelector(".tab-pane");
  const allTabPanes = document.querySelectorAll(".tab-pane");

  // Hide all tab panes except the first one
  allTabPanes.forEach((pane, index) => {
    if (index !== 0) {
      pane.classList.remove("active");
    }
  });

  // Set the first <li> to active
  const firstTabLi = document.querySelector(".tabs li");
  if (firstTabLi) {
    firstTabLi.classList.add("active");
  }
});

// Function to handle the change event for select dropdowns
document.querySelectorAll(".cdmirrors").forEach((select) => {
  select.addEventListener("change", function () {
    const selectedMirror = this.value; // Get the selected mirror URL
    console.log(selectedMirror);
    const isoLink = this.parentElement.previousElementSibling; // Get the sibling <a> element with the class iso-url
    console.log(isoLink);

    if (isoLink) {
      const originalUrl = isoLink.href; // Get the original ISO URL
      const newUrl = originalUrl.replace(
        /https:\/\/cdimage\.debian\.org\/debian-cd\//,
        selectedMirror,
      ); // Replace the base URL with the selected mirror
      isoLink.href = newUrl; // Update the href of the <a> element

      // Optionally, trigger the download
      window.location.href = newUrl; // This will start the download

      this.selectedIndex = 0;
    }
  });
});
