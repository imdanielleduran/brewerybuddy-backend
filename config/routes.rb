# config/routes.rb
Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      defaults format: :json do
        get :health, to: "health#index"

        resources :breweries, only: [:index, :show, :create, :update] do
          # /api/v1/breweries/:id/*
          member do
            get    :beers       # list beers for this brewery
            get    :ratings     # list ratings for this brewery
            get    :comments    # list comments for this brewery
            post   :favorite    # mark as favorite
            delete :favorite    # un-favorite
          end
        end

        resources :beers, only: [:index, :show, :create, :update]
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
