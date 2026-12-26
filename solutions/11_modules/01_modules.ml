module Square = struct
  let area side = side * side
  let perimeter side = side * 4
end

let square_area = Square.area 3
let square_perimeter = Square.perimeter 3
let how_many = List.length [ square_area; square_perimeter ]

(* The inner module can use everything that is defined above it in the outer
   one. *)
module Temperature = struct
  let freezing = 0.
  let to_fahrenheit celsius = (celsius *. 9. /. 5.) +. 32.
  let of_fahrenheit fahrenheit = (fahrenheit -. 32.) *. 5. /. 9.

  module Format = struct
    let celsius degrees = Printf.sprintf "%.1f C" degrees
    let fahrenheit degrees = Printf.sprintf "%.1f F" (to_fahrenheit degrees)
  end
end

(* Tests *)
let () = assert (square_area = 9)
let () = assert (square_perimeter = 12)
let () = assert (how_many = 2)
let () = assert (Temperature.freezing = 0.)
let () = assert (Temperature.to_fahrenheit 100. = 212.)
let () = assert (Temperature.to_fahrenheit Temperature.freezing = 32.)
let () = assert (Temperature.of_fahrenheit 212. = 100.)
let () = assert (Temperature.Format.celsius 21.5 = "21.5 C")
let () = assert (Temperature.Format.fahrenheit 100. = "212.0 F")
