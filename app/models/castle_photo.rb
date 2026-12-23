class CastlePhoto < ApplicationRecord
  MAX_BYTES = 2.megabytes
  CONTENT_TYPES = %w[image/jpeg image/png image/webp].freeze

  belongs_to :castle, inverse_of: :castle_photo
end
