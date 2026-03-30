defmodule Narrator.Secrets do
  use AshAuthentication.Secret

  def secret_for(
        [:authentication, :tokens, :signing_secret],
        Narrator.Accounts.User,
        _opts,
        _context
      ) do
    Application.fetch_env(:narrator, :token_signing_secret)
  end
end
