class Bookmark < ApplicationRecord
  belongs_to :bookmarkable, polymorphic: true

  validates :name, presence: true, length: { maximum: 50 }

  scope :ordered, -> { order(:position, created_at: :desc) }
end
