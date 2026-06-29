open! Core
open Async_rpc_kernel

module Counter = struct
  let rpc =
    Rpc.Rpc.create
      ~name:"counter"
      ~version:1
      ~bin_query:Unit.bin_t
      ~bin_response:Int.bin_t
      ~include_in_error_count:Only_on_exn
  ;;
end

module Increment_counter = struct
  let rpc =
    Rpc.Rpc.create
      ~name:"inc_counter"
      ~version:1
      ~bin_query:Unit.bin_t
      ~bin_response:Unit.bin_t
      ~include_in_error_count:Only_on_exn
  ;;
end

module Decrement_counter = struct
  let rpc =
    Rpc.Rpc.create
      ~name:"dec_counter"
      ~version:1
      ~bin_query:Unit.bin_t
      ~bin_response:Unit.bin_t
      ~include_in_error_count:Only_on_exn
  ;;
end
