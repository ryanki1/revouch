Merchant.destroy_all

Merchant.create!([
  {
    name: "Bramblewood Books",
    description: "A beloved independent bookseller with a curated selection of fiction, non-fiction and children's titles.",
    offer_rate: 0.85,
    active: true
  },
  {
    name: "Kettleford Kitchen",
    description: "Cookware, gadgets and artisan food gifts from a specialist kitchen shop.",
    offer_rate: 0.80,
    active: true
  },
  {
    name: "Thorngate Sports",
    description: "Outdoor and sportswear for walkers, climbers and cyclists across the UK.",
    offer_rate: 0.75,
    active: true
  },
  {
    name: "Merryfield Garden Centre",
    description: "Plants, seeds and garden accessories for enthusiasts of all levels.",
    offer_rate: 0.82,
    active: true
  },
  {
    name: "Copperhill Stationery",
    description: "Quality pens, notebooks and desk accessories for the discerning writer.",
    offer_rate: 0.78,
    active: true
  },
  {
    name: "Halcyon Homewares",
    description: "Stylish and practical home goods, from linen to lighting.",
    offer_rate: 0.70,
    active: false
  }
])

puts "Seeded #{Merchant.count} merchants (#{Merchant.active.count} active)"
