class ApplicationController < ActionController::API
  include Devise::Controllers::Helpers
  before_action :authenticate_user!   # define the callback once for the API
    include ActionController::MimeResponds
  respond_to :json
end