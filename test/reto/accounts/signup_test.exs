defmodule Reto.Accounts.SignupTest do
  use ExUnit.Case, async: false
  use Plug.Test

  @opts Reto.Infrastructure.Web.Router.init([])

  test "signup scenarios" do
    conn = conn(:post, "/signup", Jason.encode!(%{"email"=>"test@ok.com","password"=>"12345678"}))
           |> put_req_header("content-type","application/json")
           |> Reto.Infrastructure.Web.Router.call(@opts)
    assert conn.status == 201

    conn2 = conn(:post, "/signup", Jason.encode!(%{"email"=>"test@ok.com","password"=>"12345678"}))
            |> put_req_header("content-type","application/json")
            |> Reto.Infrastructure.Web.Router.call(@opts)
    assert conn2.status == 409

    conn3 = conn(:post, "/signup", Jason.encode!(%{"email"=>"bad","password"=>"12345678"}))
            |> put_req_header("content-type","application/json")
            |> Reto.Infrastructure.Web.Router.call(@opts)
    assert conn3.status == 400

    conn4 = conn(:post, "/signup", Jason.encode!(%{"email"=>"ok2@ok.com","password"=>"123"}))
            |> put_req_header("content-type","application/json")
            |> Reto.Infrastructure.Web.Router.call(@opts)
    assert conn4.status == 400
  end
end
