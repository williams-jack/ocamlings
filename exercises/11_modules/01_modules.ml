(* A module groups definitions under one name, which starts with a capital letter:

     module Circle = struct
       let pi = 3.14
       let area radius = pi *. radius *. radius
     end

     let a = Circle.area 2.

   Inside the module you write [pi], and outside it [Circle.pi]. A module can
   contain other modules. List and String are modules too. *)

module Square = struct
  let area side = side * side
  let perimeter side = side * 4
end

(* TODO: Make these compile. Only add module names. *)
let square_area = area 3
let square_perimeter = perimeter 3
let how_many = length [ square_area; square_perimeter ]

(* TODO: Fill this module, so that the tests pass. It needs:
   - [freezing], the temperature at which water freezes, in degrees Celsius
   - [to_fahrenheit], which multiplies by 9, divides by 5 and adds 32
   - [of_fahrenheit], which goes the other way
   - a module [Format] inside this one, with two functions that take degrees Celsius
     and return a text: [celsius] turns 21.5 into "21.5 C", and [fahrenheit] turns
     100. into "212.0 F" *)
module Temperature = struct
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
