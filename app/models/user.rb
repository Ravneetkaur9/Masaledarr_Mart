class User < ApplicationRecord
  # Devise modules for authentication
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Optional: extra validations
  validates :email, presence: true, uniqueness: true
  validates :encrypted_password, presence: true
end
