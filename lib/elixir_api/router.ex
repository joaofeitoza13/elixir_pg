defmodule ElixirApi.Router do
  use Plug.Router
  alias ElixirApi.Accounts, as: Accounts

  plug Plug.Parsers,
    parsers: [:json],
    pass: ["application/json"],
    json_decoder: Jason

  plug :match
  plug :dispatch

  get "/" do
    conn
    |> put_resp_content_type("text/plain")
    |> send_resp(200, "Hello, World! From Bandit!")
  end

  # It works bc conn is implicit in this macro
  get "/health", do: send_resp(conn, 200, "ok")

  get "/users" do
    users = Accounts.list_users()

    conn
    |> put_resp_content_type("application/json")
    |> send_resp(200, Jason.encode!(users))
  end

  get "/users/:id" do
    case Accounts.get_user(String.to_integer(id)) do
      {:ok, user} ->
        conn
        |> put_resp_content_type("application/json")
        |> send_resp(200, Jason.encode!(user))
      {:error, message} ->
        conn
        |> put_resp_content_type("application/json")
        |> send_resp(422, Jason.encode!(%{error: message}))
    end
  end

  post "/users" do
    case Accounts.create_user(conn.body_params) do
      {:ok, user} ->
        conn
        |> put_resp_content_type("application/json")
        |> send_resp(201, Jason.encode!(user))

      {:error, message} ->
        conn
        |> put_resp_content_type("application/json")
        |> send_resp(422, Jason.encode!(%{error: message}))
    end
  end

  match _, do: send_resp(conn, 404, "Oops, page not found!")

end
