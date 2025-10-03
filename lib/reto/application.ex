defmodule Reto.Application do
  use Application

  def start(_type, _args) do
    children = [
      {Reto.Infrastructure.Gateway.UserRepository, []},
      {Plug.Cowboy, scheme: :http, plug: Reto.Infrastructure.Web.Router, options: [port: 4000]}
    ]

    opts = [strategy: :one_for_one, name: Reto.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
