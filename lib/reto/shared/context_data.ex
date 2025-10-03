defmodule Reto.Shared.ContextData do
  @enforce_keys [:message_id, :x_request_id]
  defstruct [:message_id, :x_request_id]

  def new(headers) do
    message_id = Map.get(headers, "message-id") || UUID.uuid4()
    x_request_id = Map.get(headers, "x-request-id") || message_id
    %__MODULE__{message_id: message_id, x_request_id: x_request_id}
  end
end
