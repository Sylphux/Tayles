class ApplicationController < ActionController::Base
  before_action :redirect_home, except: [
    :home,
    :about,
    :ui_kit,
    :create,
    :premium,
    :legal_notice,
    :privacy_policy,
    :terms_of_service,
    :cookie_policy
    ], unless: :devise_controller?

  include SessionsHelper

  private

  def redirect_home
    if !user_signed_in?
      redirect_to :home
    end
  end
end
