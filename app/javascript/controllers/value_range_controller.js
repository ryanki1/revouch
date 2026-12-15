import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["exactField", "rangeFields"]

  toggle(event) {
    const value = event.target.value
    this.exactFieldTarget.hidden  = value !== "Exact value"
    this.rangeFieldsTarget.hidden = value !== "Value range"
  }
}
