class TareasController < ApplicationController
  before_action :set_tarea, only: %i[show update destroy]

  # GET /tareas
  def index
    @tareas = Tarea.all.order(created_at: :desc)
    render json: @tareas
  end

  # GET /tareas/:id
  def show
    render json: @tarea
  end

  # POST /tareas
  def create
    @tarea = Tarea.new(tarea_params)
    if @tarea.save
      render json: @tarea, status: :created
    else
      render json: { errors: @tarea.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /tareas/:id
  def update
    if @tarea.update(tarea_params)
      render json: @tarea
    else
      render json: { errors: @tarea.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /tareas/:id
  def destroy
    @tarea.destroy
    head :no_content
  end

  private

    def set_tarea
      @tarea = Tarea.find(params[:id])
    end

    def tarea_params
      params.require(:tarea).permit(:titulo, :completada)
    end
end
