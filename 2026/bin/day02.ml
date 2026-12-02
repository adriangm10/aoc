module CharMap = Map.Make (Char)

let count_chars program =
  List.fold_left
    (fun acc c ->
      match CharMap.find_opt c acc with
      | Some n -> CharMap.add c (n + 1) acc
      | None -> CharMap.add c 1 acc)
    CharMap.empty program

let calc_distance program =
  let map = function
    | 'r' -> 0
    | 'o' -> 1
    | 'y' -> 2
    | 'g' -> 3
    | 'b' -> 4
    | 'v' -> 5
    | _ -> assert false
  in

  let distances =
    [|
      [| 6; 1; 2; 3; 4; 5 |];
      [| 5; 6; 1; 2; 3; 4 |];
      [| 4; 5; 6; 1; 2; 3 |];
      [| 3; 4; 5; 6; 1; 2 |];
      [| 2; 3; 4; 5; 6; 1 |];
      [| 1; 2; 3; 4; 5; 6 |];
    |]
  in

  let rec aux curr dist program =
    match program () with
    | Seq.Cons (l, rest) -> aux l (dist + distances.(map curr).(map l)) rest
    | Seq.Nil -> dist
  in

  aux 'r' 0 (String.to_seq program)

(* supposing all characters appear in the program at least once *)
let max_distance program =
  let frequencies = count_chars program in
  25 + (6 * (CharMap.fold (fun _ count acc -> acc + count) frequencies 0 - 5))

let () =
  let program = Utils.read_all "inputs/day02.txt" in

  Printf.printf "Part1: %d\n" (calc_distance program);
  Printf.printf "Part2: %d\n"
    (max_distance (String.to_seq program |> List.of_seq))
