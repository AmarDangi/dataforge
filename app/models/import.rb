class Import < ApplicationRecord
  has_many :import_rows, dependent: :destroy

  enum :status, {
    pending: 0,
    processing: 1,
    completed: 2,
    failed: 3
  }
end