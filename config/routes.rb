Rails.application.routes.draw do
  root "invoices#index"
  resources :invoices, only: %i[index show create update]
end
