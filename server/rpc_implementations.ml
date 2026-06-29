open! Core
open! Async
open Bonsai_starter_template_common

let counter s = Rpc.Rpc.implement' Protocol.Counter.rpc (fun () () -> !s)

let inc_counter s =
  Rpc.Rpc.implement' Protocol.Increment_counter.rpc (fun () () -> s := !s + 1)
;;

let dec_counter s =
  Rpc.Rpc.implement' Protocol.Decrement_counter.rpc (fun () () -> s := !s - 1)
;;

let implementations s =
  Rpc.Implementations.create_exn
    ~implementations:[ counter s; inc_counter s; dec_counter s ]
    ~on_unknown_rpc:`Continue
    ~on_exception:Log_on_background_exn
;;
