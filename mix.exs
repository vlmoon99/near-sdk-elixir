defmodule NearElixirExample.MixProject do
  use Mix.Project

  def project do
    [
      app: :near_elixir_example,
      version: "0.1.0",
      elixir: "~> 1.17",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:jason, "~> 1.0"},
      {:orb, "~> 0.0.48"},
      {:wasmex, "~> 0.8.3"}
    ]
  end
end
