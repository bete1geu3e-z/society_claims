class CreateOrganizations < ActiveRecord::Migration[7.1]
  def change
    create_table :organizations do |t|
      t.string :name, null: false
      t.integer :balance, null: false, default: 0

      t.timestamps
    end

    add_index :organizations, :name, unique: true
  end
end
