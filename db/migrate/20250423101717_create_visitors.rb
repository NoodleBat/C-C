class CreateVisitors < ActiveRecord::Migration[8.0]
  def change
    create_table :visitors do |t|
      t.string :lastname
      t.string :firstname
      t.string :post
      t.string :company
      t.string :email
      t.string :password

      t.timestamps
    end
  end
end
