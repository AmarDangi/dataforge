class ImportRow < ApplicationRecord
  belongs_to :import

  enum status: { pending: 0, success: 1, failed: 2 }
end