open! Core
open! Async
open Cohttp_static_handler

let assets =
  let open Asset in
  [ local Kind.javascript (What_to_serve.file ~relative_to:`Cwd ~path:"main.bc.js")
  ; local Kind.css (What_to_serve.file ~relative_to:`Cwd ~path:"stylesheet.css")
  ]
;;

let start_https_server () =
  let http_handler () =
    Cohttp_static_handler.Single_page_handler.create_handler
      (Cohttp_static_handler.Single_page_handler.default_with_body_div ~div_id:"app")
      ~title:"Example App"
      ~metadata:[ "robots", "noindex"; "viewport", "width=device-width, initial-scale=1" ]
      ~assets
      ~on_unknown_url:`Index
  in
  let global_state = Global_state.create () in
  let%bind server =
    Rpc_websocket.Rpc.serve
      ~where_to_listen:(Tcp.Where_to_listen.of_port 443)
      ~implementations:(Rpc_implementations.implementations global_state)
      ~initial_connection_state:(fun _ _ _ _ -> ())
      ~http_handler
      ~max_connections:100
      ()
  in
  let port = Cohttp_async.Server.listening_on server in
  print_endline [%string "serving at https://localhost:%{port#Int}"];
  Cohttp_async.Server.close_finished server
;;

let () =
  Command.async ~summary:"Run the web server" (Command.Param.return start_https_server)
  |> Command_unix.run
;;
