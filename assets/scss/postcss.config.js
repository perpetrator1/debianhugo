const path = require("path");
const themeDir = path.resolve(__dirname, "../../");

module.exports = {
  plugins: [
    require("postcss-import")({
      path: [themeDir],
    }),
    require("tailwindcss")(
      path.join(themeDir, "assets/scss/tailwind.config.js"),
    ),
    require("autoprefixer"),
  ],
};
