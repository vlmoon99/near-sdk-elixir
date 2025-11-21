defmodule NearElixirExampleTest do
  use ExUnit.Case
  doctest NearElixirExample

  test "greets the world" do
    assert NearElixirExample.hello() == :world
  end
end
