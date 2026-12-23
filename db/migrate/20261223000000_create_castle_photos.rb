class CreateCastlePhotos < ActiveRecord::Migration[8.1]
  def change
    create_table :castle_photos do |t|
      t.references :castle, null: false, index: { unique: true }, foreign_key: { on_delete: :cascade }
      t.binary :data, null: false
      t.string :content_type, null: false
    end
  end
end
