class App {
  constructor() {
    this.hamburger = document.querySelector(".hamburger");
    this.languageButton = document.querySelector(".language-button");
    this.header = document.querySelector("nav");
    this.languageMenu = document.querySelector(".language-menu");
    this.htmlElement = document.documentElement;

    this.init();
  }

  init() {
    this.hamburger.addEventListener("click", (event) => {
      this.toggleMenu();
      event.stopPropagation(); // Prevent event from bubbling up
    });

    this.languageButton.addEventListener("click", (event) => {
      this.toggleLanguageMenu();
      event.stopPropagation(); // Prevent event from bubbling up
    });

    document.addEventListener("click", (event) => {
      if (
        !this.languageMenu.contains(event.target) &&
        !this.languageButton.contains(event.target)
      ) {
        this.languageMenu.classList.add("hidden");
      }
    });
  }

  toggleMenu() {
    const isMenuVisible = this.header.classList.toggle("show-menu");
    this.htmlElement.classList.toggle("overflow-hidden", isMenuVisible);
  }

  toggleLanguageMenu() {
    this.languageMenu.classList.toggle("hidden");
  }
}

// Initialize the App class when the DOM is fully loaded
document.addEventListener("DOMContentLoaded", () => {
  new App();
});
