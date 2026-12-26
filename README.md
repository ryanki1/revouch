# Revouch

A design prototype showing how the selling journey and account pages could look and feel. The buyer side is not included and some account features are placeholders.

## Screenshots

### See what you're selling and what you'll get
<table>
  <tr>
    <th>Sell a gift card</th>
    <th>Enter the balance</th>
    <th>Check and confirm</th>
  </tr>
  <tr>
    <td valign="top"><img src="docs/images/sell-gift-card.png" alt="Sell a gift card: merchant search and selection with buy rates" width="240"></td>
    <td valign="top"><img src="docs/images/sell-your-gift-card-step-2.png" alt="Gift card ticket with balance field and offer" width="240"></td>
    <td valign="top"><img src="docs/images/sell-your-gift-card-step-3.png" alt="Gift card ticket with balance, offer and contact details" width="240"></td>
  </tr>
</table>

### My Account

<table>
  <tr>
    <th>My Account</th>
    <th>Messaging</th>
  </tr>
  <tr>
    <td valign="top"><img src="docs/images/my-account.png" alt="My Account: links to personal, messaging and payment settings" width="240"></td>
    <td valign="top"><img src="docs/images/messaging.png" alt="Messaging: email address, gift card notifications and communication preferences" width="240"></td>
  </tr>
</table>

### Colours and components

Each colour has one job, so the main action always stands out.

<img src="docs/images/colour-palette.png" alt="Colour roles with contrast ratios, plus buttons, inputs and badges" width="800">

## Tech Stack

- **Ruby** 3.3.14
- **Rails** 8.1
- **Database** SQLite3 (via solid_cache, solid_queue, solid_cable)
- **Frontend** Hotwire (Turbo + Stimulus), Propshaft, Import Maps
- **Deployment** Docker

## Requirements

- Ruby 3.3.14
- Bundler
- SQLite3

## Local Setup

```bash
# Install dependencies
bundle install

# Create and seed the database
bin/rails db:create db:migrate db:seed

# Start the development server
bin/rails server
```

The app will be available at `http://localhost:3000`.

## Running Tests

```bash
bin/rails test
```

## Docker / Production

```bash
# Build the image
docker build -t revouch .

# Run the container
docker run -d -p 80:80 -e RAILS_MASTER_KEY=<value from config/master.key> --name revouch revouch
```
