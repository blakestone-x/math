import Sharp.Indexed
namespace Sharp
variable {b : ℕ}
def tagList (d : ℕ) : List Tag := List.replicate (d-1) .row ++ [.rowEnd] ++ List.replicate d .col
theorem tagList_length (d : ℕ) (hd : 0<d) : (tagList d).length=2*d := by
  simp [tagList]; omega
theorem tagged_fst (row col : List Mask) (hr : row≠[]) (d : ℕ)
    (h1 : row.length=d) (h2 : col.length=d) :
    (taggedScan row col).map Prod.fst = tagList d := by
  have hlast := List.getLast?_eq_some_getLast hr
  simp [taggedScan,hlast,List.map_append,List.map_map,Function.comp_def,List.map_const',h1,h2,tagList]
theorem tagged_snd (row col : List Mask) (hr : row≠[]) :
    (taggedScan row col).map Prod.snd = row++col := by
  have hlast := List.getLast?_eq_some_getLast hr
  simp [taggedScan,hlast,List.map_append,List.map_map,Function.comp_def]
  simpa only [List.append_assoc,List.singleton_append] using congrArg (fun l => l ++ col) (List.dropLast_append_getLast hr)
def actualArray (d : ℕ) (r c : List (Fin b)) (hr : r.length=d) (hc : c.length=d) : Fin (2*d)→Fin b :=
  fun i => (r++c).get ⟨i.val, by have := i.isLt; simp [hr,hc]; omega⟩
def actualTags (d : ℕ) (hd : 0<d) : Fin (2*d)→Tag :=
  fun i => (tagList d).get ⟨i.val,by rw [tagList_length d hd]; exact i.isLt⟩
theorem actualArray_list (d : ℕ) (r c : List (Fin b)) (hr : r.length=d) (hc : c.length=d) :
    List.ofFn (actualArray d r c hr hc) = r++c := by
  apply List.ext_get
  · simp [hr,hc]; omega
  · intro i h1 h2
    rw [List.get_ofFn]
    rfl
theorem actualTags_list (d : ℕ) (hd : 0<d) :
    List.ofFn (actualTags d hd) = tagList d := by
  apply List.ext_get
  · simp [tagList_length d hd]
  · intro i h1 h2
    rw [List.get_ofFn]
    rfl
theorem zip_ofFn {m : ℕ} {A B C : Type*} (f : A→B→C) (xs : Fin m→A) (ys : Fin m→B) :
    List.zipWith f (List.ofFn xs) (List.ofFn ys) = List.ofFn (fun i => f (xs i) (ys i)) := by
  induction m with
  | zero => rfl
  | succ m ih => simp [List.ofFn_succ,ih]
theorem zip_projections {A B : Type*} (l : List (A×B)) :
    List.zipWith Prod.mk (l.map Prod.fst) (l.map Prod.snd) = l := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp [ih]
theorem concrete_scan_word (d : ℕ) (hd : 0<d) (r c r' c' : List (Fin b))
    (hr : r.length=d) (hc : c.length=d) (hr' : r'.length=d) (hc' : c'.length=d) :
    List.ofFn (fun i : Fin (2*d) => (actualTags d hd i,
      category (actualArray d r c hr hc i) (actualArray d r' c' hr' hc' i))) =
      taggedScan (List.zipWith category r r') (List.zipWith category c c') := by
  rw [← zip_ofFn Prod.mk,← zip_ofFn category,actualTags_list,
    actualArray_list,actualArray_list,List.zipWith_append (hr.trans hr'.symm)]
  have hrow : (List.zipWith category r r').length=d := by simp [List.length_zipWith,hr,hr']
  have hcol : (List.zipWith category c c').length=d := by simp [List.length_zipWith,hc,hc']
  have hne : List.zipWith category r r' ≠ [] := by intro he; rw [he] at hrow; simp at hrow; omega
  rw [← tagged_fst _ _ hne d hrow hcol,← tagged_snd _ _ hne,zip_projections]
theorem exact_concrete_validator (hb : 2≤b) (d : ℕ) (hd : 0<d) (qLess : ScanState→ScanState→Prop)
    (D : Direction) (r c r' c' : List (Fin b))
    (hr : r.length=d) (hc : c.length=d) (hr' : r'.length=d) (hc' : c'.length=d)
    (dummy : ScanState) (sel : Ctrl (2*d) ScanState→Prop)
    (h : validatorGreedy qLess (fun i q β => update D q (actualTags d hd i,β))
      (actualArray d r c hr hc) (actualArray d r' c' hr' hc') (scanAccept D) dummy sel) :
    sel (coherent (2*d) (2*d+1) (true,.prefix)) ↔ ¬(match D with
      | .V => LFMIS.rank r=LFMIS.rank r'+1 ∧ c=c'
      | .H => r=r' ∧ LFMIS.rank c=LFMIS.rank c'+1
      | .R => LFMIS.rank r=LFMIS.rank r'+1 ∧ LFMIS.rank c=LFMIS.rank c'+1
      | .L => LFMIS.rank r=LFMIS.rank r'+1 ∧ LFMIS.rank c'=LFMIS.rank c+1) := by
  rw [indexed_validator (by omega : 0<2*d) (by omega : 2*d%2=0) qLess (actualTags d hd)
      D _ _ dummy sel h,concrete_scan_word d hd r c r' c' hr hc hr' hc']
  have hne : r≠[] := by intro he; rw [he] at hr; simp at hr; omega
  rw [predecessor_scan_exact hb D r r' c c' hne (hr.trans hr'.symm) (hc.trans hc'.symm)]
  cases D <;> rfl
end Sharp

#print axioms Sharp.tagList
#print axioms Sharp.tagList_length
#print axioms Sharp.tagged_fst
#print axioms Sharp.tagged_snd
#print axioms Sharp.actualArray
#print axioms Sharp.actualTags
#print axioms Sharp.actualArray_list
#print axioms Sharp.actualTags_list
#print axioms Sharp.zip_ofFn
#print axioms Sharp.zip_projections
#print axioms Sharp.concrete_scan_word
#print axioms Sharp.exact_concrete_validator
