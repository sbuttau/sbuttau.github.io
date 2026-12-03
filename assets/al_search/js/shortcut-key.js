// Local override of al_search's shortcut-key.js (sbuttau.github.io).
// Upstream rewrites the search button label to "⌘ k" on Macs; here the label is
// reduced to the magnifying-glass icon on every platform. The Ctrl/⌘+K shortcut
// itself is handled elsewhere and keeps working.
(function () {
  function iconOnly() {
    const label = document.querySelector("#search-toggle .nav-link");
    if (label) {
      label.innerHTML = '<i class="fa-solid fa-magnifying-glass" aria-hidden="true"></i>';
    }
    const button = document.getElementById("search-toggle");
    if (button) {
      const isMac = navigator.platform.toUpperCase().indexOf("MAC") >= 0;
      button.title = isMac ? "Search (⌘ K)" : "Search (Ctrl K)";
    }
  }
  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", iconOnly);
  } else {
    iconOnly();
  }
})();
