let parse input = input |> String.trim |> String.split_on_char '\n' |> Array.of_list

let get_trees grid =
  let trees = Dynarray.create () in
  for r = 0 to (Array.length grid) - 1 do
    for c = 0 to (String.length grid.(r)) - 1 do
      if grid.(r).[c] = '#' then begin
        Dynarray.add_last trees (r,c);
      end
    done
  done;
  trees

let is_tree grid r c = 
  r >= 0 && r < Array.length grid && c >= 0 && c < String.length grid.(r) && grid.(r).[c] = '#'

let is_sqr grid t1 t2 is_aligned=
  let (r1, c1) = t1 in
  let (r2, c2) = t2 in
  let rspace = (r2 - r1) in
  let cspace = (c2 - c1) in
  let is_allowed = not is_aligned || rspace = 0 || cspace = 0 in
  if is_allowed && is_tree grid (r1 - cspace) (c1 + rspace) && is_tree grid (r2 - cspace) (c2 + rspace) then 1 else 0

let find_squares grid align = 
  let count = ref 0 in
  let trees = get_trees grid in
  for i = 0 to (Dynarray.length trees) - 1 do
    for j = i + 1 to (Dynarray.length trees) - 1 do
      count := !count + (is_sqr grid (Dynarray.get trees i) (Dynarray.get trees j) align)
    done
  done;
  !count / 2
    
let part1 input =
  let grid = parse input in
  find_squares grid true

let part2 input =
  let grid = parse input in
  find_squares grid false

let () =
  let input = In_channel.with_open_text Sys.argv.(1) In_channel.input_all in
  let part = if Array.length Sys.argv > 2 then Sys.argv.(2) else "both" in
  match part with
  | "1" -> Printf.printf "Part 1: %d\n" (part1 input)
  | "2" -> Printf.printf "Part 2: %d\n" (part2 input)
  | _ -> Printf.printf "Part 1: %d\nPart 2: %d\n" (part1 input) (part2 input)
