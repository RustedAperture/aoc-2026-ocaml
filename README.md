# Advent of Code in OCaml

- [ ] `cd` in once and `direnv` loads the toolchain (OCaml, dune, ocaml-lsp, utop, ocamlformat)
- [ ] Optional: `cp .env.example .env` and add your session cookie so inputs download themselves
- [ ] Each day: `./new-day 3`, paste the example, `./run 3 example`, then `./run 3`
- [ ] One part only: `./run 3 example 1` or `./run 3 input 2`

## Layout

- `days/dayNN/main.ml`: your solution (`part1`, `part2`)
- `data/dayNN/example.txt`: the example from the puzzle text (committed)
- `data/dayNN/input.txt`: your personal input (git-ignored, AoC asks not to share inputs)
- `template/`: what `./new-day` copies

## Learning

- OCaml Programming (Cornell CS3110), free book and videos: https://cs3110.github.io/textbook/
- Standard library docs: https://ocaml.org/api/
- `utop` is the live prompt for trying out a line of code
