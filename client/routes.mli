open! Core
module Url_var = Bonsai_web_ui_url_var

type t =
  | Home_page
  | Not_found
[@@deriving sexp, equal, to_string]

val parser : t Uri_parsing.Versioned_parser.t
val url_var : t Url_var.t
