

type name  = string

type term = 
  | TmVar of name
  | TmAbs of name * term
  | TmApp of term * term
  | TmAnn of term * type_

and type_ =
  | TyBase of name
  |TyArrow of type_ * type_
;;