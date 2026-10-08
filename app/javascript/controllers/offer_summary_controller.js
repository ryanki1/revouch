import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["amount"]

  connect() {
    this.handleOfferChange = this.handleOfferChange.bind(this)
    window.addEventListener("offer-calculator:changed", this.handleOfferChange)
    this.syncAmount(this.amountTarget.dataset.amount ? Number.parseInt(this.amountTarget.dataset.amount, 10) : 0)
  }

  disconnect() {
    window.removeEventListener("offer-calculator:changed", this.handleOfferChange)
  }

  handleOfferChange(event) {
    const amount = event.detail?.amount ?? 0
    this.syncAmount(amount)
  }

  syncAmount(amountCents) {
    const safeAmount = Number.isFinite(amountCents) ? amountCents : 0
    const nextValue = new Intl.NumberFormat("en-GB", {
      style: "currency",
      currency: "GBP",
      minimumFractionDigits: 2
    }).format(safeAmount / 100)

    this.amountTarget.textContent = nextValue
    this.amountTarget.dataset.amount = String(safeAmount)
  }
}
