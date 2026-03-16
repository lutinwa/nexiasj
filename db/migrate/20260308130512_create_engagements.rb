class CreateEngagements < ActiveRecord::Migration[8.1]
  def change
    create_table :engagements do |t|
      t.references :client, null: false, foreign_key: true
      t.string :engagement_type
      t.integer :start_year
      t.integer :sequence_number
      t.string :code
      t.decimal :fees_charged
      t.decimal :reimbursement_billed
      t.text :description
      t.string :status

      t.timestamps
    end
  end
end
