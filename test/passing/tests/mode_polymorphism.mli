val var : 'a @ 'm -> 'a @ 'm
val bounds : 'a @ [< 'm] -> 'b @ [> 'n] -> 'a @ [> 'n | 'm < portable & 'm]
val canonical : 'a @ [< portable & 'o & past('n) mod portable contended & many & 'm] -> unit
val mixed : 'a @ portable 'm [< 'n] -> unit
val long : 'a @ [< 'mmmmmmmmmmmmmmmm mod portable contended global unique many uncontended stateless immutable & past('nnnnnnnnnnnnnnnnnnnn) > 'oooooooooooooooo | dynamic] -> 'a
val cmts : 'a @ (* 1 *) [< (* 2 *) close('m (* 3 *)) mod (* 4 *) portable & (* 5 *) many (* 6 *)] (* 7 *) -> unit
val labelled : x:'a @ [< portable & 'm] -> ?y:'b @ [> 'n | 'm] -> 'a @ [> 'm]
val higher_order : ('a @ 'm -> 'b @ 'n) @ [> 'n | 'm] -> unit
external ext : 'a @ portable 'm -> 'a @ 'm = "ext"
type v = C of ('a @ 'm -> 'a) | D : ('a @ [< 'n & 'm] -> 'a) -> v
class type c = object method f : 'a @ [< portable & 'm] -> 'a end

val many_args
  :  first:'a @ [< 'm & portable]
  -> second:'b @ [> 'n | contended]
  -> ?third:'c @ [< past('m) mod portable & 'k]
  -> ('a @ 'm -> 'b @ [> 'n] -> 'c @ [< 'k]) @ [< 'f & portable]
  -> 'c @ [< 'k & 'm > 'n | contended]

val many_bounds
  :  'a @ [< 'a & 'b & 'c & past('d) mod portable contended
           & close('e) mod global unique & local many stateless
           > 'f | 'g | 'h | contended nonportable]
  -> 'b @ [< 'a & 'b & portable > 'f | 'g | contended]
  -> 'a @ [> 'f | 'g | 'h]

val long_higher_order
  :  'a t @ [< 'm & portable]
  -> init:'acc @ [< 'a & 'm > 'b]
  -> f:(index:int
        -> acc:'acc @ [< 'a & 'm > 'b]
        -> elem:'a @ [< 'm & portable]
        -> 'acc @ [< 'a & 'm > 'b])
     @ [< 'f & portable contended]
  -> 'acc @ [< 'a & 'm > 'b]

type long_record =
  { field_one : 'a. 'a @ [< 'm & portable] -> 'a @ [> 'm | contended]
  ; field_two :
      'a 'b.
      'a @ [< 'm & past('n) mod portable]
      -> 'b @ [> 'n | 'm]
      -> ('a * 'b) @ [> 'm | 'n]
  }

module type Long_sig = sig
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

