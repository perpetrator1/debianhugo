import Typewriter from "typewriter-effect/dist/core";

var header = document.getElementById("header");

var typewriter = new Typewriter(header, {
  loop: true,
  delay: 75,
});

typewriter
  .typeString('Download <span style="color: #d31156;">Debian</span>')
  .pauseFor(1000)
  .deleteChars(15)
  .typeString("Choose <strong>your</strong> platform")
  .pauseFor(1000)
  .deleteChars(8)
  .typeString("mirror")
  .pauseFor(1000)
  .start();
