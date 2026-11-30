defmodule ChatGPTCommanderEliteBackend.Application do
  use Application

  @impl true
  def start(_type, _args) do
    port =
      case System.get_env("KAUA_SILBERSHLACH_PARODES_BACKEND_PORT") do
        nil -> 45_900
        value -> String.to_integer(value)
      end

    children = [
      {ChatGPTCommanderEliteBackend.HealthServer, port}
    ]

    opts = [strategy: :one_for_one, name: ChatGPTCommanderEliteBackend.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
