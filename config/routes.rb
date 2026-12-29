Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root to: redirect("games/new")

  # Games and participants are addressed by their secret token, never by id.
  resources :games, only: %i[new create show], param: :token
  resources :participants, only: :show, param: :token
end
