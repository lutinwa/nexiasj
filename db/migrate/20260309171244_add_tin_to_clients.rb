class AddTinToClients < ActiveRecord::Migration[8.1]
  def change
    add_column :clients, :tin, :string
  end
end
