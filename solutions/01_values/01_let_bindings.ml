let width = 4
let depth = 2
let height = 3

let area = width * height
let perimeter = 2 * (width + height)
let volume = area * depth

(* Tests *)
let () = assert (width = 4)
let () = assert (depth = 2)
let () = assert (area = 12)
let () = assert (perimeter = 14)
let () = assert (volume = 24)
