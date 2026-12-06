class CreateInvoices < ActiveRecord::Migration[8.0]
  def change
    create_table :invoices do |t|
      t.string :number, null: false
      t.string :customer, null: false
      t.integer :amount_cents, null: false
      t.string :status, null: false, default: "draft"
      t.timestamps
    end
    add_index :invoices, :number, unique: true
  end
end
