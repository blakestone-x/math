import Sharp.Direction
namespace Sharp
variable {b m : ℕ} {Q : Type*}
def suffixIndices (n : ℕ) (hn : n≤m) : List (Fin m) :=
  List.ofFn (fun i : Fin n => ⟨m-n+i.val,by have := i.isLt; omega⟩)
theorem suffixIndices_succ (n : ℕ) (hn : n+1≤m) :
    suffixIndices (m := m) (n+1) hn =
      ⟨m-(n+1),by omega⟩ :: suffixIndices n (by omega) := by
  unfold suffixIndices
  rw [List.ofFn_succ]
  congr 1
  apply congrArg List.ofFn
  funext i
  apply Fin.ext
  simp only [Fin.val_succ]
  omega
theorem finish_fold (δ : Fin m→Q→Mask→Q) (xs ps : Fin m → Fin b)
    (n : ℕ) (hn : n≤m) (q : Q) :
    finish δ xs ps n hn q = (suffixIndices n hn).foldl (fun s i => δ i s (category (xs i) (ps i))) q := by
  induction n generalizing q with
  | zero => rfl
  | succ n ih =>
    rw [suffixIndices_succ,List.foldl_cons,finish,ih]
theorem finish_all (δ : Fin m→Q→Mask→Q) (xs ps : Fin m → Fin b) (q : Q) :
    finish δ xs ps m le_rfl q =
      (List.ofFn (fun i : Fin m => i)).foldl (fun s i => δ i s (category (xs i) (ps i))) q := by
  rw [finish_fold]
  congr 1
  unfold suffixIndices
  congr 1
  funext i
  apply Fin.ext
  simp
theorem indexed_update (tags : Fin m→Tag) (D : Direction) (xs ps : Fin m→Fin b) (q : ScanState) :
    finish (fun i q β => update D q (tags i,β)) xs ps m le_rfl q =
      (List.ofFn (fun i : Fin m => (tags i,category (xs i) (ps i)))).foldl (update D) q := by
  rw [finish_all]
  rw [← List.foldl_map,List.map_ofFn]
  rfl
theorem indexed_validator (hm : 0<m) (heven : m%2=0) (qLess : ScanState→ScanState→Prop)
    (tags : Fin m→Tag) (D : Direction) (xs ps : Fin m→Fin b) (dummy : ScanState)
    (sel : Ctrl m ScanState→Prop)
    (h : validatorGreedy qLess (fun i q β => update D q (tags i,β)) xs ps (scanAccept D) dummy sel) :
    sel (coherent m (m+1) (true,.prefix)) ↔
      ¬scanAccept D ((List.ofFn (fun i : Fin m => (tags i,category (xs i) (ps i)))).foldl
        (update D) (true,.prefix)) := by
  rw [even_initial_invalid hm heven qLess _ xs ps _ dummy _ sel h,indexed_update]
end Sharp

#print axioms Sharp.suffixIndices
#print axioms Sharp.suffixIndices_succ
#print axioms Sharp.finish_fold
#print axioms Sharp.finish_all
#print axioms Sharp.indexed_update
#print axioms Sharp.indexed_validator
