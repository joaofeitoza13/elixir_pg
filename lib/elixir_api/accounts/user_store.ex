defmodule ElixirApi.Accounts.UserStore do
  use GenServer

  # Client API
  def start_link(_opts) do
    GenServer.start_link(__MODULE__, [], name: __MODULE__)
  end

  def insert(user) do
    GenServer.call(__MODULE__, {:insert, user})
  end

  def list do
    GenServer.call(__MODULE__, :list)
  end

  def get(id) do
    GenServer.call(__MODULE__, {:get, id})
  end

  # Server Callbacks
  @impl true
  def init(_initial_arg) do
    {:ok, []}
  end

  @impl true
  def handle_call({:insert, user}, _from, state) do
    id = length(state) + 1

    user_with_id =
      user
      |> Map.new(fn {k, v} -> {to_atom(k), v} end)
      |> Map.put(:id, id)

    new_state = [user_with_id | state]

    {:reply, user_with_id, new_state}
  end

  @impl true
  def handle_call(:list, _from, state) do
    {:reply, state, state}
  end

  # @impl true
  # def handle_call({:get, user_id}, _from, state) do
  #   user = Enum.find(state, fn %{id: id} -> id == user_id end)
  #   {:reply, user, state}
  # end

  @impl true
  def handle_call({:get, id}, _from, state) do
    user = Enum.find(state, fn map -> Map.get(map, :id) == id end)
    {:reply, user, state}
  end

  # Helpers
  @allowed_keys ~w(name email id)a

  defp to_atom(key) when is_atom(key), do: key

  defp to_atom(key) when is_binary(key), do: String.to_existing_atom(key)

end
