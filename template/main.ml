let parse input = input |> String.trim |> String.split_on_char '\n'

let part1 input =
  let lines = parse input in
  List.length lines

let part2 input =
  let _lines = parse input in
  0

let () =
  let input = In_channel.with_open_text Sys.argv.(1) In_channel.input_all in
  let part = if Array.length Sys.argv > 2 then Sys.argv.(2) else "both" in
  match part with
  | "1" -> Printf.printf "Part 1: %d\n" (part1 input)
  | "2" -> Printf.printf "Part 2: %d\n" (part2 input)
  | _ -> Printf.printf "Part 1: %d\nPart 2: %d\n" (part1 input) (part2 input)
