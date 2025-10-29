defmodule GreetingModule do
  @moduledoc """
  A module that provides greeting functionality.
  """

  @doc """
  Returns a greeting message.
  """
  def greet(name) do
    "Hello, #{name}! Welcome to Elixir!"
  end

  @doc """
  Returns a simple hello world message.
  """
  def hello do
    "Hello, World!"
  end
end