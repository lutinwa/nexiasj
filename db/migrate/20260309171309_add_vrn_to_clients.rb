class AddVrnToClients < ActiveRecord::Migration[8.1]
  def change
    add_column :clients, :vrn, :string
  end
end
