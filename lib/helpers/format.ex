defmodule Helpers.Format do
  @moduledoc """
  Documentation for Helpers.Format.
  """
  @doc """
  Trim Text.
  """

  def trim_text(text) do
    String.trim(text)
  end

  def generate_slug(text) do
    # String.replace(String.trim(String.downcase(text)))

    # trimmed_text = String.trim(text)
    # lowercased_text = String.downcase(trimmed_text)
    # final_text = String.replace(lowercased_text, " ", "-")

    # final_text

    text
    |> String.trim()
    |> IO.inspect(label: "Trimmed Text")
    |> String.downcase()
    |> IO.inspect(label: "Lowercased Text")
    |> String.replace(" ", "-")
    |> IO.inspect(label: "Slug Generated")
    |> dbg()
  end
end
