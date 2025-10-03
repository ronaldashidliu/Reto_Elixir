defmodule Reto.Infrastructure.Web.Controllers.SigninController do
  import Plug.Conn
  alias Reto.Usecases.Signin
  alias Reto.Shared.ContextData

  def handle(conn) do
    {:ok, body, conn} = Plug.Conn.read_body(conn)
    ctx = ContextData.new(Map.new(conn.req_headers))

    case Jason.decode(body) do
      {:ok, %{"email" => email, "password" => password}} ->
        case Signin.execute(email, password) do
          {:ok, session_id} ->
            conn
            |> put_resp_header("x-request-id", ctx.x_request_id)
            |> put_resp_content_type("application/json")
            |> send_resp(201, Jason.encode!(%{session_id: session_id}))
          {:error, err} ->
            conn
            |> put_resp_content_type("application/json")
            |> send_resp(err.status, Jason.encode!(%{error_code: err.error_code, message: err.message}))
        end
      _ ->
        err = Reto.Shared.Error.malformed()
        send_resp(conn, err.status, Jason.encode!(%{error_code: err.error_code, message: err.message}))
    end
  end
end
