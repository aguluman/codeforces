(* Codeforces [[CONTEST]] — Problem [[LETTER]]: [[TITLE]] *)

(* Buffered stdin reader. Faster than Scanf on large inputs and safe for the
   OCaml 4.02.1 compiler Codeforces uses. Unused readers are fine: warning 32
   is disabled in this directory's dune file. *)
module In = struct
  let size = 65536
  let buf = Bytes.create size
  let len = ref 0
  let pos = ref 0

  (* Next byte without consuming it; '\000' at end of input. *)
  let peek () =
    if !pos >= !len then begin
      len := input stdin buf 0 size;
      pos := 0
    end;
    if !len = 0 then '\000' else Bytes.get buf !pos

  let rec skip_blanks () =
    match peek () with
    | ' ' | '\n' | '\r' | '\t' ->
        incr pos;
        skip_blanks ()
    | _ -> ()

  let rec digits acc =
    match peek () with
    | '0' .. '9' as c ->
        incr pos;
        digits ((acc * 10) + Char.code c - 48)
    | _ -> acc

  let int () =
    skip_blanks ();
    if peek () = '-' then begin
      incr pos;
      -digits 0
    end
    else digits 0

  (* Use when values can exceed 2^30 (see README: Integer size). *)
  let int64 () =
    skip_blanks ();
    let neg = peek () = '-' in
    if neg then incr pos;
    let rec go acc =
      match peek () with
      | '0' .. '9' as c ->
          incr pos;
          go Int64.(add (mul acc 10L) (of_int (Char.code c - 48)))
      | _ -> acc
    in
    let v = go 0L in
    if neg then Int64.neg v else v

  (* A whitespace-delimited token, e.g. a string or a grid row. *)
  let word () =
    skip_blanks ();
    let b = Buffer.create 16 in
    let rec go () =
      let c = peek () in
      if c > ' ' then begin
        Buffer.add_char b c;
        incr pos;
        go ()
      end
    in
    go ();
    Buffer.contents b

  (* Array.init calls its function for index 0, 1, ... in order. *)
  let ints n = Array.init n (fun _ -> int ())
end

(* Output: Printf.printf and print_string are buffered and flushed at exit.
   Avoid print_endline / print_newline inside loops: each call flushes. *)

let solve () =
  let n = In.int () in
  let a = In.ints n in
  Printf.printf "%d\n" (Array.fold_left ( + ) 0 a)

let () =
  (* Single test case? Replace the loop with: solve () *)
  let t = In.int () in
  for _ = 1 to t do
    solve ()
  done
