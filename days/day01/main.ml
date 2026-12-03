let parse input = input |> String.trim |> String.split_on_char '\n'

let get_counts lines =
  let count = Hashtbl.create (List.length lines) in
  List.iter
    (fun line ->
      let num = Hashtbl.find_opt count line |> Option.value ~default:0 in
      Hashtbl.replace count line (num + 1))
    lines;
  count 
  |> Hashtbl.to_seq 
  |> List.of_seq 

let part1 input =
  get_counts (parse input)
  |> List.sort (fun (_, a) (_, b) -> compare b a) 
  |> List.take 3
  |> List.fold_left (fun acc (line, _) -> acc * int_of_string line) 1

let part2 input =
  get_counts (parse input)
  |> List.sort (fun (_, a) (_, b) -> compare a b) 
  |> List.take 3
  |> List.fold_left (fun acc (line, _) -> acc * int_of_string line) 1

let () =
  let input = In_channel.with_open_text Sys.argv.(1) In_channel.input_all in
  let part = if Array.length Sys.argv > 2 then Sys.argv.(2) else "both" in
  match part with
  | "1" -> Printf.printf "Part 1: %d\n" (part1 input)
  | "2" -> Printf.printf "Part 2: %d\n" (part2 input)
  | _ -> Printf.printf "Part 1: %d\nPart 2: %d\n" (part1 input) (part2 input)