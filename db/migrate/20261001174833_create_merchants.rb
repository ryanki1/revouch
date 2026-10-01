class CreateMerchants < ActiveRecord::Migration[8.1]
  def change
    create_table :merchants do |t|
      t.string :name
      t.text :description
      t.decimal :offer_rate, precision: 4, scale: 2
      t.boolean :active, default: true, null: false

      t.timestamps
    end
  end
end
