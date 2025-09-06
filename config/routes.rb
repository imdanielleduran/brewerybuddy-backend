Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      defaults format: :json do
        get :health, to: "health#index"

        resources :breweries, only: [:index, :show, :create, :update]
        resources :beers,     only: [:index, :show, :create, :update]
      end
    end
  end

  devise_for :users,
    defaults: { format: :json },
    controllers: {
      sessions: 'users/sessions',
      registrations: 'users/registrations'
    }
end
