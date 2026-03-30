defmodule Mix.Tasks.Narrator.Gen.Openapi do
  @shortdoc "Generate the OpenAPI spec as a static JSON file"
  @moduledoc """
  Generates the OpenAPI specification for the JSON:API
  and writes it to `priv/static/open_api.json`.

      mix narrator.gen.openapi

  The generated file can be committed to the repository
  so that API clients can consume it without running the server.
  """
  use Mix.Task

  @output_path "priv/static/open_api.json"

  @impl true
  def run(_args) do
    Mix.Task.run("compile")

    spec = NarratorWeb.AshJsonApiRouter.spec()
    json = Jason.encode!(spec, pretty: true)

    File.write!(@output_path, json)
    Mix.shell().info("OpenAPI spec written to #{@output_path}")
  end
end
