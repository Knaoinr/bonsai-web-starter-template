open! Core
open Bonsai_web
module Url_var = Bonsai_web_ui_url_var
open Bonsai.Let_syntax
open Bonsai_starter_template_common

let component (graph @ local) =
  match%sub [%lazy] Url_var.value Routes.url_var with
  | Home_page ->
    let counter =
      Rpc_effect.Rpc.poll
        Protocol.Counter.rpc
        (Bonsai.return ())
        ~every:(Bonsai.return (Time_ns.Span.of_sec 0.1))
        ~output_type:Last_ok_response
        graph
    in
    let dec_counter =
      Rpc_effect.Rpc.dispatcher
        Protocol.Decrement_counter.rpc
        graph
    in
    let inc_counter =
      Rpc_effect.Rpc.dispatcher
        Protocol.Increment_counter.rpc
        graph
    in
    let%arr counter and dec_counter and inc_counter in
    {%html|
      <div style="display: flex; gap: 4px">
        <Skyline.Button.view ~on_click:%{dec_counter}>-</>
        Counter: %{counter#Int}
        <Skyline.Button.view ~on_click:%{inc_counter}>+</>
      </div>
    |}
  | Not_found ->
    Bonsai.return
      {%html|
        <Skyline.Placeholder.view
          ~title:%{"Not Found"}
          ~message:(<div>Go back home!</div>)>
        </>
      |}
;;
