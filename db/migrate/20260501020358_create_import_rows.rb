class CreateImportRows < ActiveRecord::Migration[8.0]
  def change
    create_table :import_rows do |t|
      t.references :import, null: false, foreign_key: true
      t.jsonb :data
      t.integer :status, default: 0
      t.text :error

      t.timestamps
    end
  end
end
