defmodule Reto.Usecases.Commands.CreateUser do
  alias Reto.Domain.User
  alias Reto.Infrastructure.Gateway.UserRepository

  @spec execute(map()) :: {:ok, User.t()} | {:error, term()}
  def execute(attrs) do
    UserRepository.create_user(attrs)
  end
end
