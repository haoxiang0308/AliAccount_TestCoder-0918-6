defmodule GreetingModule do
  @moduledoc """
  A simple greeting module.
  """

  @doc """
  Returns a greeting message.
  """
  def greet(name) do
    "Hello, #{name}! Welcome to Elixir."
  end
end