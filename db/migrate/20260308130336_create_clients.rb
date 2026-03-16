class CreateClients < ActiveRecord::Migration[8.1]
  def change
    create_table :clients do |t|
      t.string :name
      t.text :address
      t.string :contact_email
      t.string :contact_person
      t.string :phone

      t.timestamps
    end
  end
end
