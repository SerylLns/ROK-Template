import { Controller } from "@hotwired/stimulus"

// Manages dark/light theme toggle.
// Dark-first: <html> has no class = dark. .light = light mode.
//
// Usage: <body data-controller="theme">
//        <button data-action="theme#toggle">Toggle</button>
export default class extends Controller {
  static values = { key: { type: String, default: "rok-theme" } }

  connect() {
    this.applyTheme(this.currentTheme)
  }

  toggle() {
    const next = this.currentTheme === "light" ? "dark" : "light"
    localStorage.setItem(this.keyValue, next)
    this.applyTheme(next)
  }

  get currentTheme() {
    return localStorage.getItem(this.keyValue) || this.systemPreference
  }

  get systemPreference() {
    return window.matchMedia("(prefers-color-scheme: light)").matches ? "light" : "dark"
  }

  applyTheme(theme) {
    document.documentElement.classList.toggle("light", theme === "light")
  }
}
