class ImportWorker
  include Sidekiq::Worker

  def perform(import_id)
    import = Import.find(import_id)
    import.update!(status: :processing)

    CSV.foreach(import.file, headers: true).each_slice(5000) do |rows|
      ProcessChunkWorker.perform_async(import.id, rows.map(&:to_h))
    end
  end
end