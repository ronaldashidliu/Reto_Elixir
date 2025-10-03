defmodule Reto.Shared.Error do
  defstruct [:error_code, :message, :status]

  def invalid_email, do: %__MODULE__{error_code: "INVALID_EMAIL_FORMAT", message: "Invalid email", status: 400}
  def weak_password, do: %__MODULE__{error_code: "WEAK_PASSWORD", message: "Weak password", status: 400}
  def malformed, do: %__MODULE__{error_code: "MALFORMED_REQUEST", message: "Malformed request", status: 400}
  def exists, do: %__MODULE__{error_code: "EMAIL_ALREADY_EXISTS", message: "Email already exists", status: 409}
  def not_found, do: %__MODULE__{error_code: "USER_NOT_FOUND", message: "User not found", status: 404}
  def bad_credentials, do: %__MODULE__{error_code: "INVALID_CREDENTIALS", message: "Invalid credentials", status: 401}
  def unexpected, do: %__MODULE__{error_code: "UNEXPECTED_ERROR", message: "Unexpected error", status: 500}
end
