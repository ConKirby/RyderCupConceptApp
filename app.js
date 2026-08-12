(function () {
  "use strict";

  const ROUTES = ["map", "transport", "accessibility", "settings"];
  const STORAGE_KEY = "adare-field-guide-settings";
  const DEFAULTS = {
    textSize: "standard",
    highContrast: false,
    reduceMotion: false,
    mapLabels: true,
    defaultSection: "map"
  };

  let map;
  const markerGroups = {};

  function loadSettings() {
    try {
      return { ...DEFAULTS, ...JSON.parse(localStorage.getItem(STORAGE_KEY) || "{}") };
    } catch (_error) {
      return { ...DEFAULTS };
    }
  }

  let settings = loadSettings();

  function saveSettings(message = "Preferences saved on this device.") {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(settings));
    } catch (_error) {
      message = "Preferences applied for this visit only.";
    }
    const status = document.getElementById("save-status");
    if (status) status.textContent = message;
  }

  function applySettings() {
    document.body.classList.toggle("large-text", settings.textSize === "large");
    document.body.classList.toggle("high-contrast", settings.highContrast);
    document.body.classList.toggle("reduce-motion", settings.reduceMotion);
    document.body.classList.toggle("hide-map-labels", !settings.mapLabels);

    document.getElementById("text-size").value = settings.textSize;
    document.getElementById("high-contrast").checked = settings.highContrast;
    document.getElementById("reduce-motion").checked = settings.reduceMotion;
    document.getElementById("map-labels").checked = settings.mapLabels;
    document.getElementById("default-section").value = settings.defaultSection;
  }

  function currentRoute() {
    const route = window.location.hash.replace("#", "").split("/")[0];
    return ROUTES.includes(route) ? route : settings.defaultSection;
  }

  function currentAnchor() {
    const parts = window.location.hash.replace("#", "").split("/");
    return parts.length > 1 ? parts[1] : "";
  }

  function showRoute(route, { focus = false } = {}) {
    const safeRoute = ROUTES.includes(route) ? route : "map";

    document.querySelectorAll("[data-page]").forEach((page) => {
      page.hidden = page.dataset.page !== safeRoute;
    });

    document.querySelectorAll("[data-route]").forEach((link) => {
      if (link.dataset.route === safeRoute) {
        link.setAttribute("aria-current", "page");
      } else {
        link.removeAttribute("aria-current");
      }
    });

    document.title = `${safeRoute[0].toUpperCase()}${safeRoute.slice(1)} · Adare 2027 Field Guide`;
    const anchor = currentAnchor();
    if (anchor && safeRoute === "accessibility") {
      window.setTimeout(() => {
        const target = document.getElementById(anchor);
        if (target) target.scrollIntoView({ behavior: settings.reduceMotion ? "auto" : "smooth" });
      }, 0);
    } else {
      window.scrollTo({ top: 0, behavior: settings.reduceMotion ? "auto" : "smooth" });
    }

    if (safeRoute === "map" && map) {
      window.setTimeout(() => map.invalidateSize(), 0);
    }

    if (focus) {
      document.getElementById("main-content").focus({ preventScroll: true });
    }
  }

  function markerIcon(number, color) {
    return window.L.divIcon({
      className: "",
      html: `<span class="map-marker" style="--marker-color:${color}">${number}</span>`,
      iconSize: [30, 30],
      iconAnchor: [15, 15],
      popupAnchor: [0, -17]
    });
  }

  function initMap() {
    const mapElement = document.getElementById("event-map");

    if (!window.L) {
      mapElement.innerHTML = '<div class="map-loading">Map unavailable. Check your connection.</div>';
      return;
    }

    mapElement.innerHTML = "";
    map = window.L.map(mapElement, {
      zoomControl: true,
      scrollWheelZoom: false
    });

    window.L.tileLayer("https://tile.openstreetmap.org/{z}/{x}/{y}.png", {
      maxZoom: 18,
      attribution: "© OpenStreetMap contributors"
    }).addTo(map);

    const locations = [
      { number: 1, name: "Adare Manor", note: "Ryder Cup venue", coords: [52.5646, -8.7822], type: "venue", color: "#3f573e" },
      { number: 2, name: "Adare village", note: "Local services", coords: [52.5612, -8.7955], type: "venue", color: "#3f573e" },
      { number: 3, name: "Limerick Colbert", note: "Rail and proposed event shuttle", coords: [52.6587, -8.6245], type: "rail", color: "#23508a" },
      { number: 4, name: "Limerick Junction", note: "Intercity rail and proposed event shuttle", coords: [52.5006, -8.2001], type: "rail", color: "#23508a" },
      { number: 5, name: "Shannon Airport", note: "Regional airport", coords: [52.702, -8.9248], type: "air", color: "#a13a32" }
    ];

    ["venue", "rail", "air"].forEach((type) => {
      markerGroups[type] = window.L.layerGroup().addTo(map);
    });

    locations.forEach((location) => {
      window.L.marker(location.coords, { icon: markerIcon(location.number, location.color) })
        .bindPopup(`<strong>${location.name}</strong><span>${location.note}</span>`)
        .addTo(markerGroups[location.type]);
    });

    window.L.polyline(
      [[52.6587, -8.6245], [52.601, -8.702], [52.5646, -8.7822]],
      { color: "#23508a", weight: 3, opacity: 0.72, dashArray: "8 8" }
    ).addTo(map);

    map.fitBounds([
      [52.47, -8.99],
      [52.74, -8.15]
    ], { padding: [18, 18] });

    document.querySelectorAll("[data-map-filter]").forEach((input) => {
      input.addEventListener("change", () => {
        const group = markerGroups[input.dataset.mapFilter];
        if (input.checked) group.addTo(map);
        else map.removeLayer(group);
      });
    });
  }

  function bindSettings() {
    const form = document.getElementById("settings-form");

    form.addEventListener("change", (event) => {
      const target = event.target;
      if (!target.name) return;
      settings[target.name] = target.type === "checkbox" ? target.checked : target.value;
      applySettings();
      saveSettings();
      if (map) window.setTimeout(() => map.invalidateSize(), 0);
    });

    document.getElementById("reset-settings").addEventListener("click", () => {
      settings = { ...DEFAULTS };
      applySettings();
      saveSettings("Preferences reset.");
    });
  }

  document.querySelectorAll("[data-route]").forEach((link) => {
    link.addEventListener("click", () => {
      const route = link.dataset.route;
      if (currentRoute() === route) showRoute(route, { focus: true });
    });
  });

  window.addEventListener("hashchange", () => showRoute(currentRoute(), { focus: true }));

  applySettings();
  bindSettings();
  initMap();

  if (!window.location.hash) {
    window.history.replaceState(null, "", `#${settings.defaultSection}`);
  }
  showRoute(currentRoute());
})();
