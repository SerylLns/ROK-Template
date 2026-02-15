import { Controller } from "@hotwired/stimulus"

// Debounced search form submission via Turbo.
//
// Usage:
//   <form data-controller="search" data-action="input->search#submit">
//     <input data-search-target="input" type="search">
//   </form>
export default class extends Controller {
  static targets = ["input"]
  static values = { delay: { type: Number, default: 250 } }

  submit() {
    clearTimeout(this.timeout)
    this.timeout = setTimeout(() => {
      this.element.requestSubmit()
    }, this.delayValue)
  }

  // Allow keyboard controller to focus this input
  focus() {
    this.inputTarget.focus()
  }
}
