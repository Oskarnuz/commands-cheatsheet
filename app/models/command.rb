class Command < ApplicationRecord
  belongs_to :technology

  validates :title, presence: true
  validates :code, presence: true

  # Scope para búsqueda
  scope :search, ->(query) {
    where("title ILIKE ? OR description ILIKE ? OR code ILIKE ?", "%#{query}%", "%#{query}%", "%#{query}%") if query.present?
  }
end
