// ==UserScript==
// @name        4chan theme
// @namespace   construct
// @version     1.0
// @match       https://boards.4chan.org/*
// @match       https://boards.4channel.org/*
// @run-at      document-start
// @grant       none
// ==/UserScript==

(() => {
  const theme = "Tomorrow";
  const domain = location.hostname.slice("boards.".length);
  for (const key of ["ws_style", "nws_style"]) {
    document.cookie = `${key}=${encodeURIComponent(theme)}; Domain=${domain}; Path=/; Secure; SameSite=Lax`;
  }
})();
