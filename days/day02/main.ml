let parse input = input |> String.trim |> String.to_seq |> List.of_seq 

let colours = [ 'r'; 'o'; 'y'; 'g'; 'b'; 'v' ]
let furthest = [ 'r'; 'v'; 'b'; 'g'; 'y'; 'o' ]

let get_index colour list =
  List.find_index (fun c -> c = colour) list |> Option.get

let moves next current =
  (((next) - (current) - 1 + (List.length colours)) mod (List.length colours)) + 1

let total_moves list =
  let next = ref 0 in
  let current = ref 0 in
  let total = ref 0 in
  List.iter (
    fun line -> 
      next := get_index line colours;
      total := !total + (moves !next !current);
      current := !next
  ) list;
  !total

let part1 input =
  let lines = parse input in
  total_moves lines

let part2 input =
  let lines = parse input in
  let sorted = List.sort (fun a b -> compare (get_index a furthest) (get_index b furthest)) lines in
  total_moves sorted

let () =
  let input = In_channel.with_open_text Sys.argv.(1) In_channel.input_all in
  let part = if Array.length Sys.argv > 2 then Sys.argv.(2) else "both" in
  match part with
  | "1" -> Printf.printf "Part 1: %d\n" (part1 input)
  | "2" -> Printf.printf "Part 2: %d\n" (part2 input)
  | _ -> Printf.printf "Part 1: %d\nPart 2: %d\n" (part1 input) (part2 input)
