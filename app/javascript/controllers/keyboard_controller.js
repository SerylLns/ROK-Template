import { Controller } from "@hotwired/stimulus"

// Global keyboard shortcuts.
//
// Usage: <body data-controller="keyboard">
export default class extends Controller {
  connect() {
    this.handleKeydown = this.handleKeydown.bind(this)
    document.addEventListener("keydown", this.handleKeydown)
  }

  disconnect() {
    document.removeEventListener("keydown", this.handleKeydown)
  }

  handleKeydown(event) {
    // Ignore when typing in inputs
    if (this.isTyping(event)) return

    switch (event.key) {
      case "/":
        event.preventDefault()
        this.focusSearch()
        break
      case "Escape":
        this.blurActive()
        break
    }
  }

  focusSearch() {
    const search = document.querySelector("[data-search-target='input']")
    if (search) search.focus()
  }

  blurActive() {
    if (document.activeElement) document.activeElement.blur()
  }

  isTyping(event) {
    const tag = event.target.tagName
    return tag === "INPUT" || tag === "TEXTAREA" || event.target.isContentEditable
  }
}
