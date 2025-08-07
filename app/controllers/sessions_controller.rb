class SessionsController < ApplicationController
  def new
  end

  def create
    session[:email] = params[:email]

    flash[:notice] = 'Signed in successfully!'

    redirect_to books_path
  end
end
