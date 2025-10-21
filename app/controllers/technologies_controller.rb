class TechnologiesController < ApplicationController
  before_action :require_login, only: [:new, :create, :edit, :update, :destroy]
  before_action :set_technology, only: [:show, :edit, :update, :destroy]

  def index
    @technologies = Technology.includes(:commands).order(:name)
  end

  def show
    @commands = @technology.commands.order(:category, :title)
    @commands = @commands.search(params[:query]) if params[:query].present?
  end

  def new
    @technology = Technology.new
  end

  def create
    @technology = Technology.new(technology_params)

    if @technology.save
      flash[:notice] = "Tecnología creada exitosamente"
      redirect_to @technology
    else
      flash.now[:alert] = "Error al crear la tecnología"
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @technology.update(technology_params)
      flash[:notice] = "Tecnología actualizada exitosamente"
      redirect_to @technology
    else
      flash.now[:alert] = "Error al actualizar la tecnología"
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @technology.destroy
    flash[:notice] = "Tecnología eliminada exitosamente"
    redirect_to technologies_path
  end

  def search
    @technologies = Technology.includes(:commands)

    if params[:query].present?
      @commands = Command.includes(:technology).search(params[:query]).order(:title)
    else
      @commands = []
    end

    render :index
  end

  private

  def set_technology
    @technology = Technology.find(params[:id])
  end

  def technology_params
    params.require(:technology).permit(:name, :description, :icon)
  end
end
