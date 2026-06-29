open! Core
open Uri_parsing
module Url_var = Bonsai_web_ui_url_var

(* knaoinr: Use ppx_uri_parsing when it gets publically released. *)
module T = struct
  type t =
    | Home_page
    | Not_found
  [@@deriving sexp, equal, typed_variants]

  let parser_for_variant : type a. a Typed_variant.t -> a Parser.t = function
    | Home_page -> Parser.end_of_path Parser.unit
    | Not_found -> Parser.with_prefix [ "not_found" ] Parser.unit
  ;;
end

include T

let parser = Parser.Variant.make (module T)
let parser = Versioned_parser.first_parser parser

let%expect_test _ =
  Versioned_parser.check_ok_and_print_urls_or_errors parser;
  [%expect
    {|
    URL parser looks good!
    ┌───────────────────────────────────────────────────────────────┐
    │ All urls                                                      │
    ├───────────────────────────────────────────────────────────────┤
    │ /                                                             │
    │ /not_found                                                    │
    └───────────────────────────────────────────────────────────────┘
    |}]
;;

let url_var =
  Url_var.Typed.make ~navigation:`Intercept (module T) parser ~fallback:(fun _ _ ->
    Not_found)
;;
