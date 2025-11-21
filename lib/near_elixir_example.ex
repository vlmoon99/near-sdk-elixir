defmodule Env do
  use Orb.Import, name: :env

  defw input(register_id: I64)
  defw log_utf8(ptr: I64, len: I64)
end

defmodule NearElixirExample do
  use Orb

  Memory.pages(1)

  Orb.Import.register(Env)

  defw log_hello_world(), slice: I64, offset: I64, length: I64 do
    Env.input(18446744073709551614)

    slice = Orb.Str.to_slice("Hello World")

    offset = Orb.Memory.Slice.get_byte_offset(slice) |> I64.extend_i32_u()
    length = Orb.Memory.Slice.get_byte_length(slice) |> I64.extend_i32_u()

    Env.log_utf8(offset, length)
  end

end
