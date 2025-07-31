class Product < ApplicationRecord
  belongs_to :category
  has_one_attached :image

  has_many :order_items
  has_many :orders, through: :order_items

  validates :name, presence: true
  validates :description, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }

  def self.ransackable_attributes(auth_object = nil)
    %w[name description price created_at updated_at]
  end

  def self.ransackable_associations(auth_object = nil)
    %w[category]
  end
end
