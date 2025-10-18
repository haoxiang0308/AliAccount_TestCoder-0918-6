(* OCaml module encapsulating mathematical functions *)
module MathLib = struct
  (* Basic arithmetic operations *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then failwith "Division by zero"
    else x / y

  (* Power function *)
  let power base exp =
    let rec aux acc n =
      if n <= 0 then acc
      else aux (acc * base) (n - 1)
    in
    aux 1 exp

  (* Square root using Newton's method *)
  let sqrt x =
    if x < 0.0 then failwith "Square root of negative number"
    else
      let rec aux guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 0.000001 then new_guess
        else aux new_guess
      in
      aux 1.0

  (* Factorial *)
  let factorial n =
    let rec aux acc i =
      if i <= 1 then acc
      else aux (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else aux 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec aux x y =
      if y = 0 then x
      else aux y (x mod y)
    in
    aux (abs a) (abs b)

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)

  (* Check if a number is prime *)
  let is_prime n =
    let rec aux d =
      if d * d > n then true
      else if n mod d = 0 then false
      else aux (d + 1)
    in
    n > 1 && aux 2

  (* Absolute value *)
  let abs_val x = if x < 0 then -x else x

  (* Maximum of two values *)
  let max x y = if x > y then x else y

  (* Minimum of two values *)
  let min x y = if x < y then x else y
end

(* Example usage *)
let () =
  Printf.printf "5 + 3 = %d\n" (MathLib.add 5 3);
  Printf.printf "5 - 3 = %d\n" (MathLib.subtract 5 3);
  Printf.printf "5 * 3 = %d\n" (MathLib.multiply 5 3);
  Printf.printf "6 / 2 = %d\n" (MathLib.divide 6 2);
  Printf.printf "2^8 = %d\n" (MathLib.power 2 8);
  Printf.printf "sqrt(16.0) = %f\n" (MathLib.sqrt 16.0);
  Printf.printf "5! = %d\n" (MathLib.factorial 5);
  Printf.printf "gcd(48, 18) = %d\n" (MathLib.gcd 48 18);
  Printf.printf "lcm(4, 6) = %d\n" (MathLib.lcm 4 6);
  Printf.printf "Is 17 prime? %b\n" (MathLib.is_prime 17);
  Printf.printf "max(10, 20) = %d\n" (MathLib.max 10 20)