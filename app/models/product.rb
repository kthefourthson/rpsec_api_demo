class Product < ApplicationRecord
  validates :name, presence: true 


  scope :available, -> { where(available: true) }
  scope :not_available, -> { where(available: false) }
end
