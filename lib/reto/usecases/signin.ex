defmodule Reto.Usecases.Signin do
  alias Reto.Infrastructure.Gateway.UserRepository
  alias Reto.Shared.Error

  def execute(email, password) do
    user = UserRepository.find_user(email)

    cond do
      is_nil(email) or is_nil(password) -> {:error, Error.malformed()}
      user == nil -> {:error, Error.not_found()}
      user.password != password -> {:error, Error.bad_credentials()}
      true ->
        session_id = UUID.uuid4()
        UserRepository.save_session(session_id, email)
        {:ok, session_id}
    end
  end
end
