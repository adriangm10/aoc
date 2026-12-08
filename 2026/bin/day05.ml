module IntSet = Set.Make (Int)

let octal n = Printf.sprintf "%o" n |> int_of_string
let bksp n = n / 10
let mult x n = x * n
let div x n = n / x
let append x n = string_of_int n ^ x |> int_of_string

let replace x y n =
  String.replace_all ~sub:x ~by:y (string_of_int n) |> int_of_string

let pos_numbers buttons depth =
  let visited = ref IntSet.empty in
  let rec aux = function
    | (n, depth) :: tl when depth < 0 || String.length (string_of_int n) > 4 ->
        aux tl
    | (n, depth) :: tl ->
        visited := IntSet.add n !visited;
        let new_ns =
          List.filter_map
            (fun button_f ->
              let new_n = button_f n in
              if IntSet.mem new_n !visited then None else Some (new_n, depth - 1))
            buttons
        in
        aux (tl @ new_ns)
    | [] -> visited
  in
  aux [ (0, depth) ]

let () =
  let buttons =
    Utils.read_all "inputs/day05.txt"
    |> Utils.split_on ' '
    |> List.map (fun b ->
        match String.drop_first 1 b |> String.drop_last 1 with
        | "oct" -> octal
        | "bksp" -> bksp
        | s when String.starts_with ~prefix:"*" s ->
            mult (int_of_string (String.drop_first 1 s))
        | s when String.starts_with ~prefix:"/" s ->
            div (int_of_string (String.drop_first 1 s))
        | s when String.contains s '>' ->
            replace (String.of_char s.[0]) (String.of_char s.[3])
        | s -> append s)
  in

  let nums = !(pos_numbers buttons 3) in
  Printf.printf "Part1: %d\n" (IntSet.fold ( + ) nums 0);
  let nums = !(pos_numbers buttons 100000) in
  Printf.printf "Part2: %d\n" (IntSet.fold ( + ) nums 0)
