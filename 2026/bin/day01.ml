module IntMap = Map.Make (Int)

let frequencies list =
  List.fold_left
    (fun acc x ->
      match IntMap.find_opt x acc with
      | Some n -> IntMap.add x (n + 1) acc
      | None -> IntMap.add x 1 acc)
    IntMap.empty list

let () =
  let input = Utils.read_lines "inputs/day01.txt" |> List.map int_of_string in
  let freqs_most_least =
    frequencies input |> IntMap.to_list
    |> List.sort (fun (_, v1) (_, v2) -> v2 - v1)
  in

  let freqs_least_most =
    frequencies input |> IntMap.to_list
    |> List.sort (fun (_, v1) (_, v2) -> v1 - v2)
  in

  (match freqs_most_least with
  | (i1, _) :: (i2, _) :: (i3, _) :: _ ->
      Printf.printf "Part1: %d\n" (i1 * i2 * i3)
  | _ -> ());

  match freqs_least_most with
  | (i1, _) :: (i2, _) :: (i3, _) :: _ ->
      Printf.printf "Part2: %d\n" (i1 * i2 * i3)
  | _ -> ()
