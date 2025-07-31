class Customer < ApplicationRecord
  has_many :orders

  validates :name, presence: true
  validates :province, presence: true
  # Address is optional but if present should be a string
  validates :address, length: { maximum: 255 }, allow_blank: true
end
