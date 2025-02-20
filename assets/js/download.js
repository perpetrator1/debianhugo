import Typewriter from "typewriter-effect/dist/core";

// var header = document.getElementById("header");

// var typewriter = new Typewriter(header, {
//   loop: true,
//   delay: 75,
// });

// typewriter
//   .typeString('<span style="color: #d31156;">Debian</span>')
//   .pauseFor(1000)
//   .deleteChars(6)
//   .typeString("mirror")
//   .pauseFor(1000)
//   .deleteChars(6)
//   .typeString("platform")
//   .pauseFor(1000)
//   .start();

const validHashes = ["#amd64", "#arm64"];

const cloudHashes = ["#cloud-amd64", "#cloud-arm64", "#cloud-powerpc"];

function showTab(tabId) {
  document
    .querySelectorAll(".install-tab")
    .forEach((li) => li.classList.remove("active"));
  document
    .querySelectorAll(".install-pane")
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

function showCloudTab(tabId) {
  document
    .querySelectorAll(".cloud-tab")
    .forEach((li) => li.classList.remove("active"));
  document
    .querySelectorAll(".cloud-pane")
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

// // Event listener for anchor link clicks
// document.querySelectorAll(".install-tabs a").forEach((tab) => {
//   tab.addEventListener("click", function (e) {
//     e.preventDefault();
//     const tabId = this.getAttribute("href");
//     showTab(tabId);
//     window.location.hash = tabId;
//   });
// });

// Event listener for hash changes
window.addEventListener("hashchange", function () {
  const tabId = window.location.hash;
  if (validHashes.includes(tabId)) {
    showTab(tabId);
  }

  if (cloudHashes.includes(tabId)) {
    showCloudTab(tabId);
  }
});

// Show the tab based on the current hash on page load
window.addEventListener("load", function () {
  const tabId = window.location.hash;
  if (validHashes.includes(tabId)) {
    showTab(tabId);
  }

  if (cloudHashes.includes(tabId)) {
    showCloudTab(tabId);
  }
});

// Initial setup to ensure only the first tab pane is active on load
window.addEventListener("DOMContentLoaded", function () {
  const firstInstallTabPane = document.querySelector(".install-pane");
  const allInstallTabPanes = document.querySelectorAll(".install-pane");

  const firstCloudTabPane = document.querySelector(".cloud-pane");
  const allCloudTabPanes = document.querySelectorAll(".cloud-pane");

  allInstallTabPanes.forEach((pane, index) => {
    if (index !== 0) {
      pane.classList.remove("active");
    }
  });

  const firstTabLi = document.querySelector(".install-tabs li");
  if (firstTabLi) {
    firstTabLi.classList.add("active");
  }

  allCloudTabPanes.forEach((pane, index) => {
    if (index !== 0) {
      pane.classList.remove("active");
    }
  });

  const firstCloudTabLi = document.querySelector(".cloud-tabs li");
  if (firstCloudTabLi) {
    firstCloudTabLi.classList.add("active");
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
