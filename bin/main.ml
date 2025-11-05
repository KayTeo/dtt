let () = print_endline "Hello, World!"

let eval (program_text : string) : evaluated_value =
  let ast = parse program_text in
  let term_type = type_check initial_context ast in (* Type check needs a context to start *)
  let result_value = execute initial_env ast in (* Execution happens on the *untyped* AST *)
  result_value (* The final result value is returned *)