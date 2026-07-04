defmodule ElixirApi.Accounts do
  alias ElixirApi.Accounts.UserStore

  defp validate(attrs) do
    cond do
      is_nil(attrs["name"]) or attrs["name"] == "" ->
        {:error, "Name is required."}

      is_nil(attrs["email"]) or attrs["email"] == "" ->
        {:error, "Email is required."}

      true ->
        :ok
    end
  end

  def create_user(attrs) do
    with :ok <- validate(attrs) do
      user = UserStore.insert(attrs)
      {:ok, user}
    end
  end

  def get_user(id) do
    case UserStore.get(id) do
      nil -> {:error, "User not found."}
      user -> {:ok, user}
    end
  end

  def list_users do
    UserStore.list()
  end
end
