# app/models/client.rb
class Client < ApplicationRecord
  has_many :engagements, dependent: :destroy

  validates :name, presence: true
  # You can add more validations later
end
