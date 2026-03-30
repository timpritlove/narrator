defmodule NarratorWeb.AshJsonApiRouter do
  use AshJsonApi.Router,
    domains: [Narrator.Accounts, Narrator.Bookmarks],
    open_api: "/open_api",
    prefix: "/api/json"
end
