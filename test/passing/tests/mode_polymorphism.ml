module type S = sig
  (* regression test: keep the space that prevents 'm' lexing as a char. *)
  val bare : t @ ' m' -> t
  val bound : t @ [< ' m'] -> t
  val morph : t @ [< past(' m')] -> t

  (* regression test: keep the comment with the lower bound when sorting. *)
  val lower : t @ [> close('z) (* lower *) < 'a] -> u

  (* regression test: keep alternatives on the same axis separate. *)
  val same_axis : t @ [> 'm | nonportable | portable] -> u

  (* regression test: move comments with their variables in docstrings. *)
  (** {[ type t = a @ [< 'z (* Z *) & 'a (* A *)] -> b ]} *)
  val sorted : t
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
