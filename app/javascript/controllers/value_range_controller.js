import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["exactField", "rangeFields", "exactPounds", "exactCents", "rangeMinPounds", "rangeMinCents", "rangeMaxPounds", "rangeMaxCents"]

  toggle(event) {
    const value = event.target.value
    this.exactFieldTarget.hidden  = value !== "exact"
    this.rangeFieldsTarget.hidden = value !== "range"
  }

  convertExact(event) {
    const pounds = parseInt(event.target.value) || 0
    this.exactCentsTarget.value = pounds * 100
  }

  convertMinCents(event) {
    const minPounds = parseInt(event.target.value) || 0
    this.rangeMinCentsTarget.value = minPounds * 100
  }

  convertMaxCents(event) {
    const maxPounds = parseInt(event.target.value) || 0
    this.rangeMaxCentsTarget.value = maxPounds * 100
  }
}
