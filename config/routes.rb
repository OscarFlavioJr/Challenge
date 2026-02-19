Rails.application.routes.draw do
  resources :users do
    post :play, on: :collection
  end
end
