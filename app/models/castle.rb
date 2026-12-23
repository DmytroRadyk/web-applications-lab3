require "marcel"

class Castle < ApplicationRecord
  before_validation :set_search_text
  belongs_to :user
  has_one :castle_photo, dependent: :destroy, autosave: true
  has_one :photo_reference, -> { select(:id, :castle_id) }, class_name: "CastlePhoto"

  attr_accessor :photo_upload
  validate :prepare_photo_upload
  validates :name, :region, :location, :description, presence: true
  validates :name, :region, :location, length: { maximum: 150 }
  validates :description, length: { maximum: 10_000 }
  validates :built_year, numericality: { only_integer: true, greater_than: 0,
                                       less_than_or_equal_to: ->(_) { Date.current.year } }, allow_nil: true

  private

  def prepare_photo_upload
    return if photo_upload.blank?

    unless photo_upload.is_a?(ActionDispatch::Http::UploadedFile)
      errors.add(:base, "Вибери файл із фото.")
      return
    end

    if photo_upload.size > CastlePhoto::MAX_BYTES
      errors.add(:base, "Фото має бути не більше 2 МБ.")
      return
    end

    photo_upload.rewind
    content_type = Marcel::MimeType.for(photo_upload.tempfile)
    unless CastlePhoto::CONTENT_TYPES.include?(content_type)
      errors.add(:base, "Завантаж фото у форматі JPEG, PNG або WebP.")
      return
    end

    photo_upload.rewind
    photo = castle_photo || build_castle_photo
    photo.assign_attributes(data: photo_upload.read, content_type: content_type)
  end

  def set_search_text
    self.search_text = "#{name} #{location}".downcase
  end
end
