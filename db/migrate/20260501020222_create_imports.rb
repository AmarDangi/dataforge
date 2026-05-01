class CreateImports < ActiveRecord::Migration[8.0]
  def change
    create_table :imports do |t|
      t.string :file
      t.integer :status, default: 0
      t.integer :total_rows, default: 0
      t.integer :processed_rows, default: 0

      t.timestamps
    end
  end
end