import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "cents"]
  static values = { offerRate: Number, minCents: Number, maxCents: Number }

  connect() {
    this.update()
  }

  update() {
    const pounds = Number.parseInt(this.inputTarget.value.replace(/\D/g, "") || "0", 10)
    const balanceCents = Number.isFinite(pounds) ? pounds * 100 : 0
    const offerCents = Math.round(balanceCents * this.offerRateValue)

    this.centsTarget.value = balanceCents > 0 ? balanceCents : ""
    this.validateRange(balanceCents)

    this.element.dispatchEvent(
      new CustomEvent("offer-calculator:changed", {
        bubbles: true,
        detail: {
          amount: offerCents,
          balanceCents
        }
      })
    )
  }

  validateRange(balanceCents) {
    const outOfRange = balanceCents < this.minCentsValue || balanceCents > this.maxCentsValue
    const min = this.minCentsValue / 100
    const max = this.maxCentsValue / 100
    this.inputTarget.setCustomValidity(outOfRange ? `Enter a value between £${min} and £${max}.` : "")
  }
}
