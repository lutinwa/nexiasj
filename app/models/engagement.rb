# app/models/engagement.rb
class Engagement < ApplicationRecord
  belongs_to :client

  before_validation :generate_code, on: :create

  validates :code, uniqueness: true, presence: true
  validates :fees_charged, :reimbursement_billed, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :start_year, presence: true, numericality: { only_integer: true }

  private

  def generate_code
    return if code.present?  # in case someone tries to set it manually

    self.start_year ||= Date.today.year
    year_suffix = start_year.to_s[-2..]  # "2026" → "26"

    # Find the highest sequence number already used by this client
    last_seq = client.engagements
                     .where(start_year: start_year)  # optional: reset per year?
                     .maximum(:sequence_number) || 0

    self.sequence_number = last_seq + 1
    seq_padded = sequence_number.to_s.rjust(2, '0')  # 1 → "01", 10 → "10", etc.

    initials = generate_initials(client.name)
    self.code = "#{initials}#{seq_padded}#{year_suffix}"
  end

  def generate_initials(name)
    return "CLI" if name.blank?  # fallback

    # Simple acronym: first letters of each word, uppercase, remove non-letters
    name.scan(/\b[A-Za-z]/).join.upcase.first(4)  # limit to 4-5 chars max?
    # Alternative: more sophisticated version below if needed
  end
end
