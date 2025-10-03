defmodule Reto.Usecases.Queries.GetUser do
  alias Reto.Infrastructure.Gateway.UserRepository
  alias Reto.Domain.User

  @spec execute(integer()) :: {:ok, User.t()} | {:error, :not_found}
  def execute(id) do
    UserRepository.get_user(id)
  end
end
