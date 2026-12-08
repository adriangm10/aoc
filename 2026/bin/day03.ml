module CoordSet = Set.Make (struct
  type t = int * int

  let compare = compare
end)

let count_squares_line map trees (i, j) =
  let length = Array.length map in

  let rec aux acc = function
    | (ti, tj) :: tl ->
        let dist = j - tj in
        if
          i + dist < length
          && '#' = map.(i + dist).(j)
          && '#' = map.(i + dist).(j - dist)
        then aux (acc + 1) tl
        else aux acc tl
    | [] -> acc
  in

  aux 0 trees

let count_aligned_squares map =
  let count = ref 0 in
  for i = 0 to Array.length map - 1 do
    let line_trees = ref [] in
    for j = 0 to Array.length map.(i) - 1 do
      if '#' = map.(i).(j) then (
        count := !count + count_squares_line map !line_trees (i, j);
        line_trees := (i, j) :: !line_trees)
    done
  done;
  !count

let count_all_squares tree_coords =
  let rec aux acc = function
    | (i, j) :: tl ->
        let count =
          tl
          |> List.find_all (fun (i1, j1) ->
              let disti = i1 - i in
              let distj = j1 - j in
              Option.is_some
                (CoordSet.find_opt (i + distj, j - disti) tree_coords)
              && Option.is_some
                   (CoordSet.find_opt (i1 + distj, j1 - disti) tree_coords))
          |> List.length
        in
        aux (acc + count) tl
    | [] -> acc / 2
  in

  aux 0 (CoordSet.to_list tree_coords)

let () =
  let input =
    Utils.read_lines "inputs/day03.txt"
    |> List.map (fun s -> String.to_seq s |> List.of_seq |> Array.of_list)
    |> Array.of_list
  in

  let tree_coords, _ =
    input
    |> Array.fold_left
         (fun (set, i) l ->
           let row_set, _ =
             l
             |> Array.fold_left
                  (fun (set, j) c ->
                    if '#' = c then (CoordSet.add (i, j) set, j + 1)
                    else (set, j + 1))
                  (CoordSet.empty, 0)
           in
           (CoordSet.union row_set set, i + 1))
         (CoordSet.empty, 0)
  in

  Printf.printf "Part1: %d\n" (count_aligned_squares input);
  Printf.printf "Part2: %d\n" (count_all_squares tree_coords)
