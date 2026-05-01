class ProcessChunkWorker
  include Sidekiq::Worker

  def perform(import_id, rows)
    import = Import.find(import_id)

    valid_records = []
    error_records = []

    rows.each do |row|
      if row["email"].present?
        valid_records << row
      else
        error_records << row.merge(error: "Missing email")
      end
    end

    # Bulk insert (fast)
    User.insert_all(valid_records) if valid_records.any?

    # Save errors
    error_records.each do |row|
      import.import_rows.create!(
        data: row,
        status: :failed,
        error: row["error"]
      )
    end

    import.increment!(:processed_rows, rows.count)
  end
end