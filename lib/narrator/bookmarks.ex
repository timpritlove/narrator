defmodule Narrator.Bookmarks do
  use Ash.Domain,
    otp_app: :narrator,
    extensions: [AshJsonApi.Domain, AshAdmin.Domain]

  admin do
    show? true
  end

  resources do
    resource Narrator.Bookmarks.Bookmark
  end
end
