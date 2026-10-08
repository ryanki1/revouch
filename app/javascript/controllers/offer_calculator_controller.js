import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input"]
  static values = { offerRate: Number }

  connect() {
    this.update()
  }

  update() {
    const rawValue = Number.parseInt(this.inputTarget.value || "0", 10)
    const balanceCents = Number.isFinite(rawValue) ? rawValue : 0
    const offerCents = Math.round(balanceCents * this.offerRateValue)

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
}
