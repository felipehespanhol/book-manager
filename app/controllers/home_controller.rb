class HomeController < ApplicationController
  before_action :redirect_authenticated

  def index
  end

  private

  def current_user
    return unless session[:email].present?

    @current_user ||= User.find_by_email(session[:email])
  end

  def redirect_authenticated
    return unless current_user

    redirect_to books_path
  end
end
