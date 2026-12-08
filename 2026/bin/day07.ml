module StringMap = Map.Make (String)

let find_obj instructions obj =
  let rec aux curr =
    match StringMap.find curr instructions with
    | s when String.starts_with ~prefix:"is at" s ->
        Utils.split_on ' ' s
        |> List.filter_map (fun x ->
            String.split_first ~sep:"," x
            |> Option.map (fun (x, y) -> (int_of_string x, int_of_string y)))
        |> List.hd
    | s when String.starts_with ~prefix:"is between" s ->
        let inst = Utils.split_on ' ' s in
        let id1 = List.nth inst 2 in
        let id2 = List.nth inst 4 in
        let x1, y1 = aux id1 in
        let x2, y2 = aux id2 in
        ((x1 + x2) / 2, (y1 + y2) / 2)
    | s ->
        let coord_diff, id = String.split_first ~sep:" from " s |> Option.get in
        let xdiff, ydiff =
          String.drop_first_while (fun c -> c <> '+' && c <> '-') coord_diff
          |> String.split_first ~sep:","
          |> Option.map (fun (x, y) -> (int_of_string x, int_of_string y))
          |> Option.get
        in
        let x, y = aux id in
        (x + xdiff, y + ydiff)
  in

  aux obj

let () =
  let input =
    Utils.read_lines "inputs/day07.txt"
    |> List.fold_left
         (fun acc line ->
           let id, location = String.split_first ~sep:" " line |> Option.get in
           StringMap.add id location acc)
         StringMap.empty
  in

  let x, y = find_obj input "SHOVEL" in
  Printf.printf "%d,%d\n" x y;
  let x, y = find_obj input "X" in
  Printf.printf "%d,%d\n" x y
