const path = require("path");
const themeDir = path.resolve(__dirname, "../../");

module.exports = {
  purge: {
    enabled: true,
    content: [
      path.join(themeDir, "layouts/**/*.html"),
      path.join(themeDir, "content/**/*.md"),
      path.join(themeDir, "content/**/*.html"),
    ],
  },
  darkMode: false,
  theme: {
    extend: {},
  },
  variants: {
    extend: {},
  },
  plugins: [],
};
