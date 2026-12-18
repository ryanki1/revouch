class CreateGiftCardNotifications < ActiveRecord::Migration[8.1]
  def change
    create_table :gift_card_notifications do |t|
      t.references :user, null: false, foreign_key: true
      t.references :merchant, null: false, foreign_key: true
      t.string :value_mode, null: false, default: "any"
      t.integer :exact_cents
      t.integer :min_cents
      t.integer :max_cents
      t.boolean :once_only, null: false, default: false

      t.timestamps
    end

    add_index :gift_card_notifications, %i[user_id merchant_id], unique: true
  end
end
