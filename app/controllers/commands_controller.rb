class CommandsController < ApplicationController
  before_action :require_login, only: [:new, :create, :edit, :update, :destroy]
  before_action :set_technology
  before_action :set_command, only: [:show, :edit, :update, :destroy]

  def show
  end

  def new
    @command = @technology.commands.build
  end

  def create
    @command = @technology.commands.build(command_params)

    if @command.save
      flash[:notice] = "Comando creado exitosamente"
      redirect_to technology_command_path(@technology, @command)
    else
      flash.now[:alert] = "Error al crear el comando"
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @command.update(command_params)
      flash[:notice] = "Comando actualizado exitosamente"
      redirect_to technology_command_path(@technology, @command)
    else
      flash.now[:alert] = "Error al actualizar el comando"
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @command.destroy
    flash[:notice] = "Comando eliminado exitosamente"
    redirect_to technology_path(@technology)
  end

  private

  def set_technology
    @technology = Technology.find(params[:technology_id])
  end

  def set_command
    @command = @technology.commands.find(params[:id])
  end

  def command_params
    params.require(:command).permit(:title, :description, :code, :category)
  end
end
