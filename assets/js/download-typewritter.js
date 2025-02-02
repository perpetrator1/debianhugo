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
