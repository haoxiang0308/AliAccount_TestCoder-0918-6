(* OCaml模块：封装常用数学函数 *)
module MathFunctions = struct
  (* 基础运算函数 *)
  
  (* 计算平方 *)
  let square x = x *. x
  
  (* 计算立方 *)
  let cube x = x *. x *. x
  
  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else -.x
  
  (* 计算两数的最大值 *)
  let max a b = if a >= b then a else b
  
  (* 计算两数的最小值 *)
  let min a b = if a <= b then a else b
  
  (* 计算次方 *)
  let power base exponent = base ** exponent
  
  (* 计算平方根 *)
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x
  
  (* 计算阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n
  
  (* 三角函数 *)
  let sin = sin
  let cos = cos
  let tan = tan
  let asin = asin
  let acos = acos
  let atan = atan
  let atan2 y x = atan2 y x
  
  (* 对数函数 *)
  let log = log  (* 自然对数 *)
  let log10 = log10  (* 以10为底的对数 *)
  let log_base base x = log x /. log base  (* 以任意数为底的对数 *)
  
  (* 指数函数 *)
  let exp = exp
  
  (* 取整函数 *)
  let floor = floor
  let ceil = ceil
  let round x = floor (x +. 0.5)
  
  (* 常数 *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536
  
  (* 计算两点间距离 *)
  let distance x1 y1 x2 y2 = 
    sqrt (((x2 -. x1) ** 2.0) +. ((y2 -. y1) ** 2.0))
  
  (* 角度转换 *)
  let rad_to_deg rad = rad *. 180.0 /. pi
  let deg_to_rad deg = deg *. pi /. 180.0
end

(* 使用示例 *)
let () =
  (* 示例用法 *)
  Printf.printf "Square of 5: %f\n" (MathFunctions.square 5.0);
  Printf.printf "Cube of 3: %f\n" (MathFunctions.cube 3.0);
  Printf.printf "Max of 10 and 20: %d\n" (MathFunctions.max 10 20);
  Printf.printf "Pi constant: %f\n" (MathFunctions.pi);
  Printf.printf "Factorial of 5: %d\n" (MathFunctions.factorial 5);
  Printf.printf "Sin of 30 degrees: %f\n" (MathFunctions.sin (MathFunctions.deg_to_rad 30.0));
  Printf.printf "Distance between (0,0) and (3,4): %f\n" (MathFunctions.distance 0.0 0.0 3.0 4.0)