class Order < ApplicationRecord
  belongs_to :customer
  has_many :order_items
  has_many :products, through: :order_items

  validates :total, presence: true, numericality: true
  validates :gst, numericality: true
  validates :pst, numericality: true
  validates :hst, numericality: true
end
# test 
