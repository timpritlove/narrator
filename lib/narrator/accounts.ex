defmodule Narrator.Accounts do
  use Ash.Domain, otp_app: :narrator, extensions: [AshJsonApi.Domain, AshAdmin.Domain]

  admin do
    show? true
  end

  resources do
    resource Narrator.Accounts.Token
    resource Narrator.Accounts.User
  end
end
