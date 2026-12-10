let gen_pass seed start length =
  let rec aux step acc =
    if String.length acc >= start + length then
      String.sub acc (start - 1) length
    else
      let copy =
        String.sub acc (step - 1) step
        |> String.fold_left (fun acc c -> String.make 1 c ^ acc) ""
      in
      Printf.printf "%s\n" copy;
      aux (step + 1) (acc ^ copy)
  in

  aux 1 seed

let () =
  let seed = "abcde" in
  let start = 60 + 100 in
  let length = 8 in

  let pass = gen_pass seed start length in
  Printf.printf "Part1: %s\n" pass;
