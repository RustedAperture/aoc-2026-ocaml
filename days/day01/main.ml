(* 
creates a function called parse, with one arg called input 
input is sent to string trim, which removes the whitespace
trimmed input is then split on the newline character
output is a list of strings
*)
let parse input = input |> String.trim |> String.split_on_char '\n'

(* 
creates a function called part1, with one arg called input 
input is sent to parse, which returns a list of strings
output is the product of the three most common strings
*)
let part1 input =
  let lines = parse input in
  let count = Hashtbl.create (List.length lines) in
  let multiply = ref 1 in
  List.iter
    (fun line ->
      let num = Hashtbl.find_opt count line |> Option.value ~default:0 in
      Hashtbl.replace count line (num + 1))
    lines;
  count 
  |> Hashtbl.to_seq 
  |> List.of_seq 
  |> List.sort (fun (_, a) (_, b) -> compare b a) 
  |> List.take 3
  |> List.iter (fun (line, _) -> multiply := !multiply * int_of_string line);
  !multiply

(* 
creates a function called main, which takes no arguments
prints a formated line to the console, with the results of part1 and part2
*)
let () =
  let input = In_channel.with_open_text Sys.argv.(1) In_channel.input_all in
  Printf.printf "Product of Three Most Common Lines: %d\n" (part1 input)
