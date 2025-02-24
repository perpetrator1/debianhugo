const validHashes = [
  "#amd64",
  "#arm64",
  "#armel",
  "#armhf",
  "#i386",
  "#mips64el",
  "#mipsel",
  "#ppc4el",
  "#s390x",
];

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

// Event listener for hash changes
window.addEventListener("hashchange", function () {
  const tabId = window.location.hash;
  if (validHashes.includes(tabId)) {
    showTab(tabId);
  }
});

// Show the tab based on the current hash on page load
window.addEventListener("load", function () {
  const tabId = window.location.hash;
  if (validHashes.includes(tabId)) {
    showTab(tabId);
  }
});

// Initial setup to ensure only the first tab pane is active on load
window.addEventListener("DOMContentLoaded", function () {
  const firstInstallTabPane = document.querySelector(".install-pane");
  const allInstallTabPanes = document.querySelectorAll(".install-pane");

  allInstallTabPanes.forEach((pane, index) => {
    if (index !== 0) {
      pane.classList.remove("active");
    }
  });

  const firstTabLi = document.querySelector(".install-tabs li");
  if (firstTabLi) {
    firstTabLi.classList.add("active");
  }
});
