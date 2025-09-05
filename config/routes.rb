Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      get :health, to: "health#index"

      resources :breweries, only: [:index, :show, :create]
      resources :beers,     only: [:index, :show, :create]
    end
  end

  devise_for :users,
    defaults: { format: :json },
    controllers: {
      sessions: 'users/sessions',
      registrations: 'users/registrations'
    }
end
