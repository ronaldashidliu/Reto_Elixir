defmodule Reto.Infrastructure.Web.Router do
  use Plug.Router

  plug :match
  plug :dispatch

  post "/signup" do
    Reto.Infrastructure.Web.Controllers.SignupController.handle(conn)
  end

  post "/signin" do
    Reto.Infrastructure.Web.Controllers.SigninController.handle(conn)
  end

  match _ do
    send_resp(conn, 404, "Not found")
  end
end
