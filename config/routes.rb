Rails.application.routes.draw do
  root 'calls#index'
  
  resources :calls do
    collection do
      post :bulk_upload
      post :ai_command
      post :start_campaign
    end
    member do
      post :make_call
    end
  end
  
   resources :articles do
    collection do
      post :generate_bulk
    end
  end

  get '/blog', to: 'articles#index'
  get '/blog/:id', to: 'articles#show'
  resources :articles
  post '/twilio/voice', to: 'twilio#voice'
  post '/twilio/status', to: 'twilio#status'
end