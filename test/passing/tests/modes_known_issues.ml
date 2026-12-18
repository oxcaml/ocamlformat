(* The attribute on a function body constraint is dropped when the
   constraint is moved to the binding. The constraint should stay in the
   body instead, e.g. [let f x = ((x : @ local) [@keep 1])]. *)
let f x = (x : @ local) [@keep 1]

let g x = (x : t) [@keep 2]

let h x = k (fun y -> (y : @ local) [@keep 3])

(* With both a type and modes, formatting fails with "ast changed", so this
   example is commented out:

   let g x = (x : t @ local) [@keep 2] *)

(* A doc comment with a code block containing the following fails with
   "comment changed", so this example is commented out:

   let local_ x @ contended = y

   The [local] mode added for [local_] is not sorted with the other modes,
   so the formatted code reads back differently. The code block should be
   formatted as:

   let x @ contended local = y *)
