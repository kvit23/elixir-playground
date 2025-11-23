defmodule Games do

  def get do
    %{name: "Diablo 4", in_stock: true, price: 40}
  end

  def get_all do
    [
      %{name: "Diablo 4", in_stock: true, price: 40},
      %{name: "World of Warcraft", in_stock: true, price: 100},
      %{name: "League of Legends", in_stock: true, price: 15},
      %{name: "Fortnite", in_stock: true, price: 10},
      %{name: "Minecraft", in_stock: true, price: 25},
      %{name: "Overwatch", in_stock: true, price: 30},
      %{name: "Call of Duty", in_stock: true, price: 50},
      %{name: "Halo Infinite", in_stock: true, price: 60},
      %{name: "GTA V", in_stock: true, price: 70},
      %{name: "FIFA 23", in_stock: true, price: 80},
      %{name: "Battlefield 2042", in_stock: true, price: 90},
      %{name: "Red Dead Redemption 2", in_stock: true, price: 100},
      %{name: "Assassin's Creed Valhalla", in_stock: true, price: 110},
      %{name: "Cyberpunk 2077", in_stock: true, price: 120},
      %{name: "The Witcher 3: Wild Hunt", in_stock: true, price: 130}
    ]
  end

  def filter_games(games_list) do
    Enum.filter(games_list, &(&1.in_stock && &1.price > 50 ))
  end

  def print_ls(games_list) do
    Enum.map(games_list,
      fn game -> "#{game.name} is #{if game.in_stock, do: "available", else: "out of stock"}, price: #{game.price}"
    end)
  end

  def print(game) do
    #Enum.each(game, fn %{name: name, in_stock: stock, price: price} -> IO.puts("#{name}: #{stock}, price: #{price}") end)
    Enum.each(game, fn %{name: name, in_stock: stock, price: price} -> IO.puts("#{name}: #{stock}, price: #{price}") end)
  end

  def count([]), do: 0

  def count([_head | tail]) do
    1 + count(tail)
  end


  def purchase  (game) do
    case validate_purchase(game) do
      {:error, reason} -> "Error: #{reason}"
      {:ok, _} -> "Successful purchase!"
    end
  end

  defp validate_purchase(game) do

    #unless(!game.in_stock) do
    #  {:error, "Game is not in stock"}
    #  else
    #    if(game.price > 50) do
    #      {:error , "Game Too expensive!"}

    #      else
    #        {:ok, "get the game!"}
    #    end
    #end

    cond do
      !game.in_stock -> {:error, "Game is not in stock"}
       game.price > 50 ->{:error, "Game Too expensive!"}
       true ->   {:ok, "get the game!"}
    end
  end


end
