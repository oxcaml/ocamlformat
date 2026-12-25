module type S = sig
  val bare : t @ ' m' -> t
  val bound : t @ [< ' m'] -> t
  val morph : t @ [< past(' m')] -> t

  val lower : t @ [> close('z) (* lower *) < 'a] -> u

  (* CR-someday: Consider prohibiting this kind of merging. It changes the AST, but both
     ASTs are currently type errors (though the join version could in principle at some
     point be meaningful, albeit strange). *)
  val same_axis : t @ [> 'm | nonportable | portable] -> u

  (** {[ type t = a @ [< 'z (* Z *) & 'a (* A *)] -> b ]} *)
  val sorted : t

  val many_args
    :  first:'a @ [< 'm & portable]
    -> second:'b @ [> 'n | contended]
    -> ?third:'c @ [< past('m) mod portable & 'k]
    -> ('a @ 'm -> 'b @ [> 'n] -> 'c @ [< 'k]) @ [< 'f & portable]
    -> 'c @ [< 'k & 'm > 'n | contended]

  val long_higher_order
    :  'a t @ [< 'm & portable]
    -> init:'acc @ [< 'a & 'm > 'b]
    -> f:(index:int
          -> acc:'acc @ [< 'a & 'm > 'b]
          -> elem:'a @ [< 'm & portable]
          -> 'acc @ [< 'a & 'm > 'b])
       @ [< 'f & portable contended]
    -> 'acc @ [< 'a & 'm > 'b]

  val many_bounds
    :  'a @ [< 'a & 'b & 'c & past('d) mod portable contended
             & close('e) mod global unique & local many stateless
             > 'f | 'g | 'h | contended nonportable]
    -> 'b @ [< 'a & 'b & portable > 'f | 'g | contended]
    -> 'a @ [> 'f | 'g | 'h]

  val multi_long_bounds
    :  first:'a
       @ [< 'a & 'b & 'c & past('d) mod portable contended
          & close('e) mod global unique
          > 'f | 'g | contended nonportable]
    -> second:'b
       @ [< 'b & 'c & past('e) mod contended stateless
          & close('a) mod global many
          > 'g | 'h | local uncontended]
    -> 'c
       @ [< 'a & 'b & 'c & past('d) mod portable global
          > 'f | 'g | 'h | contended stateless]

  val higher_order_long_bounds
    :  'a t @ [< 'm & portable]
    -> f:(acc:'acc
          @ [< 'a & 'b & past('m) mod portable contended
             & close('n) mod global unique
             > 'f | 'g | contended nonportable]
          -> elem:'a @ [< 'm & 'n & portable > 'f]
          -> 'acc
             @ [< 'a & 'b & past('m) mod portable contended
                > 'f | 'g | 'h | contended])
       @ [< 'f1 & 'f2 & past('m) mod portable contended
          & close('n) mod stateless immutable
          > 'g1 | 'g2 | contended nonportable]
    -> 'acc @ [< 'a & 'b > 'f | 'g]
end

let x @ [> 'n | contended < portable & 'm] = y
let x : t @ portable 'm = y
let f (x @ [< portable & 'm]) = x
let f ~(x : t @ [> 'n | 'm]) = x
let f ?(x @ [< 'm mod portable contended] = d) = x
let f (local_ x @ 'm) = x
let f = fun (x @ 'm) y @ [> 'm] -> x
let f (x @ 'm) = (x : t @ [> 'm])
let x = f (y : @ [> close('n) < past('m) mod portable])
let f : type a. a @ 'm -> a @ [> 'm] = fun x -> x

let x =
  let y @ [> 'n | 'm] = z in
  y

let f (x @ [< 'mmmmmmmmmmmm mod portable contended & past('nnnnnnnnnnnn) > 'oooooooooo | contended]) = x

type t = {f: 'a. 'a @ [< 'n & 'm] -> 'a}
type t = C : (a @ [> 'n | 'm] -> b) -> t
module M @ 'm = N

let many_args
  ~(first : 'a @ [< 'm & portable])
  ~(second : 'b @ [> 'n | contended])
  ?(third : 'c @ [< past('m) mod portable & 'k] = default)
  (fourth @ [> 'm | 'n])
  : 'd @ [< 'm & 'k > 'n | contended]
  =
  body

let long_higher_order
  (xs : 'a t @ [< 'm & portable])
  ~(init : 'acc @ [< 'a & 'm > 'b])
  ~(f :
      ('acc @ [< 'a & 'm > 'b] -> 'a @ 'm -> 'acc @ [< 'a & 'm > 'b])
      @ [< 'f & portable contended])
  : 'acc @ [< 'a & 'm > 'b]
  =
  fold xs ~init ~f

let long_fun_expr =
  apply
    ~init:(x : 'a @ [< 'm & portable > 'n])
    ~f:(fun
        (acc : 'acc @ [< 'a & 'm > 'b])
        (elem : 'a @ [< 'm & portable])
        @ [< 'a & 'm > 'b] ->
      (step acc elem : 'acc @ [< 'a & 'm > 'b]))

let many_bounds
  (x :
    'a @ [< 'a & 'b & 'c & past('d) mod portable contended
          & close('e) mod global unique & local many stateless
          > 'f | 'g | 'h | contended nonportable])
  =
  x

let multi_long_bounds
  ~(first :
     'a
     @ [< 'a & 'b & 'c & past('d) mod portable contended
        & close('e) mod global unique
        > 'f | 'g | contended nonportable])
  ~(second :
     'b
     @ [< 'b & 'c & past('e) mod contended stateless
        & close('a) mod global many
        > 'g | 'h | local uncontended])
  : 'c
    @ [< 'a & 'b & 'c & past('d) mod portable global
       > 'f | 'g | 'h | contended stateless]
  =
  combine first second

let higher_order_long_bounds
  (xs : 'a t @ [< 'm & portable])
  ~(f :
     (acc:'acc
      @ [< 'a & 'b & past('m) mod portable contended
         & close('n) mod global unique
         > 'f | 'g | contended nonportable]
      -> elem:'a @ [< 'm & 'n & portable > 'f]
      -> 'acc
         @ [< 'a & 'b & past('m) mod portable contended
            > 'f | 'g | 'h | contended])
     @ [< 'f1 & 'f2 & past('m) mod portable contended
        & close('n) mod stateless immutable
        > 'g1 | 'g2 | contended nonportable])
  : 'acc @ [< 'a & 'b > 'f | 'g]
  =
  fold xs ~f

type long_gadt =
  | Long_ctor :
      ('a @ [< 'm & portable]
       -> 'b @ [> 'n | contended]
       -> ('a @ 'm -> 'b @ [> 'n] -> 'c @ [< 'k & 'm]) @ [< 'f & portable]
       -> 'c @ [> 'm | 'n])
      -> 'c long_gadt

