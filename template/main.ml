let parse input = input |> String.trim |> String.split_on_char '\n'

let part1 input =
  let lines = parse input in
  List.length lines

let part2 input =
  let _lines = parse input in
  0

let () =
  let input = In_channel.with_open_text Sys.argv.(1) In_channel.input_all in
  Printf.printf "Part 1: %d\nPart 2: %d\n" (part1 input) (part2 input)
