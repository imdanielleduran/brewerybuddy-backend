module Api
  module V1
    class HealthController < ApplicationController
      def index
        render json: { ok: true, time: Time.current }
      end
    end
  end
end
