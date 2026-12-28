Rails.application.routes.draw do
  root "pages#home"
  # Addresses from the pre-rebuild static site. Permanent redirects keep their search ranking and bookmarks.
  # They sit above the page routes so /about.html and /blog.html redirect instead of rendering a duplicate page.
  get "index.html", to: redirect("/", status: 301)
  get "about.html", to: redirect("/about", status: 301)
  get "blog.html", to: redirect("/blog", status: 301)
  get "contact.html", to: redirect("/introduction/new", status: 301)
  get "how-i-work", to: "pages#how", as: :how
  get "technical-diligence", to: "pages#diligence", as: :diligence
  get "private-ai", to: "pages#private_ai", as: :private_ai
  get "about", to: "pages#about"
  get "privacy", to: "pages#privacy"
  get "terms", to: "pages#terms"
  get "sitemap.xml", to: "posts#sitemap", defaults: { format: "xml" }
  get "feed.xml", to: "posts#feed", defaults: { format: "xml" }
  resources :posts, only: %i[index show], path: "blog"
  get "writing", to: redirect("/blog")
  get "writing/:id", to: redirect("/blog/%{id}")
  resource :introduction, only: %i[new create], path: "introduction" do
    get :thanks
  end
  namespace :admin do
    root to: "leads#index"
    resources :leads, only: %i[index show update]
    resources :posts, only: :show
  end
  get "up" => "rails/health#show", as: :rails_health_check
end
