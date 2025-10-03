defmodule Reto.Accounts.SigninTest do
  use ExUnit.Case, async: false
  use Plug.Test

  @opts Reto.Infrastructure.Web.Router.init([])

  test "signin scenarios" do
    conn(:post, "/signup", Jason.encode!(%{"email"=>"login@ok.com","password"=>"12345678"}))
    |> put_req_header("content-type","application/json")
    |> Reto.Infrastructure.Web.Router.call(@opts)

    conn1 = conn(:post, "/signin", Jason.encode!(%{"email"=>"login@ok.com","password"=>"12345678"}))
            |> put_req_header("content-type","application/json")
            |> Reto.Infrastructure.Web.Router.call(@opts)
    assert conn1.status == 200
    body = Jason.decode!(conn1.resp_body)
    assert Map.has_key?(body, "session_id")

    conn2 = conn(:post, "/signin", Jason.encode!(%{"email"=>"noone@ok.com","password"=>"xxx"}))
            |> put_req_header("content-type","application/json")
            |> Reto.Infrastructure.Web.Router.call(@opts)
    assert conn2.status == 404

    conn3 = conn(:post, "/signin", Jason.encode!(%{"email"=>"login@ok.com","password"=>"wrong"}))
            |> put_req_header("content-type","application/json")
            |> Reto.Infrastructure.Web.Router.call(@opts)
    assert conn3.status == 401
  end
end
