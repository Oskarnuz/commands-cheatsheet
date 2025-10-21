class SessionsController < ApplicationController
  def new
    # Formulario de login
  end

  def create
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      flash[:notice] = "Inicio de sesión exitoso"
      redirect_to root_path
    else
      flash.now[:alert] = "Email o contraseña incorrectos"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:user_id] = nil
    flash[:notice] = "Sesión cerrada exitosamente"
    redirect_to root_path
  end
end
