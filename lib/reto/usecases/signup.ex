defmodule Reto.Usecases.Signup do
  alias Reto.Infrastructure.Gateway.UserRepository
  alias Reto.Shared.Error

  def execute(email, password) do
    cond do
      is_nil(email) or !Regex.match?(~r/^\S+@\S+\.\S+$/, email) -> {:error, Error.invalid_email()}
      is_nil(password) or String.length(password) < 8 -> {:error, Error.weak_password()}
      true ->
        case UserRepository.create_user(email, password) do
          :exists -> {:error, Error.exists()}
          {:ok, _user} -> :ok
        end
    end
  end
end
