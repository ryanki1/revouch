import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["dialog", "message"]
  static values = { offer: Number }

  open() {
    this.validateEmail()

    if (!this.element.checkValidity()) {
      this.element.reportValidity()
      return
    }

    const formattedOffer = new Intl.NumberFormat("en-GB", {
      style: "currency",
      currency: "GBP",
      minimumFractionDigits: 2
    }).format(this.offerValue / 100)
    this.messageTarget.textContent = `Are you sure you want to sell this gift card for ${formattedOffer}?`
    this.dialogTarget.hidden = false
  }

  validateEmail() {
    const emailField = this.element.querySelector("input[type='email']")

    if (!emailField || emailField.value.trim() === "") {
      emailField?.setCustomValidity("")
      return
    }

    const validEmail = /^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/.test(emailField.value)
    emailField.setCustomValidity(validEmail ? "" : "Please enter a valid email address with a domain suffix.")
  }

  close() {
    this.dialogTarget.hidden = true
  }

}
