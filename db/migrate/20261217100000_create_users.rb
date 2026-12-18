class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :email_address, null: false
      t.string :unconfirmed_email
      t.boolean :newsletter_opt_in, null: false, default: false
      t.boolean :informational_opt_in, null: false, default: true

      t.timestamps
    end

    add_index :users, :email_address, unique: true
  end
end
