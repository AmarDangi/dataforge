class ImportsController < ApplicationController
  # def create
  #   # import = Import.create!(file: params[:file].path)
  #   file = params[:file]
  #   path = Rails.root.join("tmp", file.original_filename)

  #   File.open(path, "wb") { |f| f.write(file.read) }

  #   import = Import.create!(file: path.to_s)

  #   ImportWorker.perform_async(import.id)

  #   render json: { id: import.id, status: import.status }
  # end


  def create 
    file = params[:file]
  
    if file.nil?
      return render json: { error: "File is missing" }, status: :unprocessable_entity
    end
  
    path = Rails.root.join("tmp", file.original_filename)
  
    File.open(path, "wb") { |f| f.write(file.read) }
  
    import = Import.create!(file: path.to_s)
  
    ImportWorker.perform_async(import.id)
  
    render json: { id: import.id, status: import.status }
  end

  def show
    import = Import.find(params[:id])

    render json: {
      status: import.status,
      total: import.total_rows,
      processed: import.processed_rows
    }
  end
end