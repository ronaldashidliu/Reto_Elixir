defmodule Reto.Infrastructure.Gateway.UserRepository do
  use Agent
  alias Reto.Domain.User

  def start_link(_), do: Agent.start_link(fn -> %{users: %{}, sessions: %{}} end, name: __MODULE__)

  def create_user(email, password) do
    Agent.get_and_update(__MODULE__, fn state ->
      email_l = String.downcase(email)
      if Map.has_key?(state.users, email_l) do
        {:exists, state}
      else
        id = UUID.uuid4()
        user = %User{id: id, email: email_l, password: password}
        new_state = put_in(state.users[email_l], user)
        {{:ok, user}, new_state}
      end
    end)
  end

  def find_user(email) do
    Agent.get(__MODULE__, fn state -> Map.get(state.users, String.downcase(email)) end)
  end

  def save_session(session_id, email) do
    Agent.update(__MODULE__, fn s -> put_in(s.sessions[session_id], String.downcase(email)) end)
  end
end
