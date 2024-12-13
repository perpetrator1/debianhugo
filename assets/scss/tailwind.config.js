const path = require("path");
const themeDir = path.resolve(__dirname, "../../");

module.exports = {
  purge: {
    enabled: true,
    content: [
      path.join(themeDir, "layouts/**/*.html"),
      path.join(themeDir, "content/**/*.md"),
      path.join(themeDir, "content/**/*.html"),
      path.join(themeDir, "assets/scss/**/*.scss"),
      path.join(themeDir, "assets/js/**/*.js"),
    ],
  },
  darkMode: "media",
  theme: {
    fontFamily: {
      serif: ["Outfit", "sans-serif"],
      sans: ["Inter", "sans-serif"],
    },
    extend: {
      colors: {
        red: {
          50: "#fce3ea",
          100: "#f8b9cc",
          200: "#f38caa",
          300: "#ed5e88",
          400: "#e83b6f",
          500: "#e31557",
          600: "#d31155",
          700: "#be0d51",
          800: "#a9074d",
          900: "#850146",
        },
        gray: {
          50: "#f5f5f5",
          100: "#eaeaea",
          200: "#dbdbdb",
          300: "#c6c6c6",
          400: "#a0a0a0",
          500: "#7e7e7e",
          600: "#585858",
          700: "#454545",
          800: "#282828",
          900: "#040404",
        },
      },
      boxShadow: {
        "3xl": "8px 8px 0px 0px rgba(208, 213, 221, 1)",
      },
    },
    screens: {
      sm: "640px",
      md: "768px",
      lg: "1100px",
      xl: "1280px",
      "2xl": "1536px",
    },
  },
  variants: {
    extend: {},
  },
  plugins: [require("@tailwindcss/typography")],
};
