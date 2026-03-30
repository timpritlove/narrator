defmodule Narrator.Bookmarks.Bookmark do
  use Ash.Resource,
    otp_app: :narrator,
    domain: Narrator.Bookmarks,
    data_layer: AshPostgres.DataLayer,
    authorizers: [Ash.Policy.Authorizer],
    extensions: [AshJsonApi.Resource, AshAdmin.Resource]

  json_api do
    type "bookmark"

    routes do
      index :read
      post :create
      get :by_id, route: "/:id"
    end
  end

  postgres do
    table "bookmarks"
    repo Narrator.Repo
  end

  actions do
    defaults [:read]

    read :by_id do
      get_by [:id]
    end

    create :create do
      accept [:url, :title, :description]
      change relate_actor(:user)
    end

    update :update do
      accept [:url, :title, :description, :user_id]
    end
  end

  policies do
    policy always() do
      authorize_if actor_present()
    end
  end

  attributes do
    uuid_primary_key :id

    attribute :url, :string do
      allow_nil? false
      public? true
    end

    attribute :title, :string do
      public? true
    end

    attribute :description, :string do
      public? true
    end

    attribute :submitted_at, :utc_datetime_usec do
      allow_nil? false
      default &DateTime.utc_now/0
      writable? false
    end

    create_timestamp :inserted_at
    update_timestamp :updated_at
  end

  relationships do
    belongs_to :user, Narrator.Accounts.User do
      allow_nil? false
      public? true
    end
  end
end
