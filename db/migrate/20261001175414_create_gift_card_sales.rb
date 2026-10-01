class CreateGiftCardSales < ActiveRecord::Migration[8.1]
  def change
    create_table :gift_card_sales do |t|
      t.references :merchant, null: false, foreign_key: true
      t.integer :balance_cents
      t.integer :offer_cents
      t.string :seller_name
      t.string :seller_email
      t.string :status, default: "draft", null: false

      t.timestamps
    end
  end
end
