open! Core
open Async_rpc_kernel

module Counter : sig
  val rpc : (unit, int) Rpc.Rpc.t
end

module Increment_counter : sig
  val rpc : (unit, unit) Rpc.Rpc.t
end

module Decrement_counter : sig
  val rpc : (unit, unit) Rpc.Rpc.t
end
