class Invoice < ApplicationRecord
  enum :status, { draft: 0, sent: 1, paid: 2 }
  validates :number, presence: true, uniqueness: true
  validates :amount_cents, numericality: { greater_than: 0 }
end
