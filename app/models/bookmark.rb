class Bookmark < ApplicationRecord
  belongs_to :bookmarkable, polymorphic: true

  scope :ordered, -> { order(:position, created_at: :desc) }
end
