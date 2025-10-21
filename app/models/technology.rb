class Technology < ApplicationRecord
  has_many :commands, dependent: :destroy

  validates :name, presence: true, uniqueness: true
  validates :description, presence: true
end
