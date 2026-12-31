import Kakeya.Balanced
import Mathlib.Data.Fin.Tuple.Basic
open scoped BigOperators
namespace Kakeya
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

def tupleEquiv : (n : ℕ)→Space F n ≃ (Fin n→F)
| 0 => ⟨fun _ i=>Fin.elim0 i,fun _=>PUnit.unit,fun _=>rfl,fun _=>funext (fun i=>Fin.elim0 i)⟩
| n+1 => (Equiv.prodCongr (tupleEquiv n) (Equiv.refl F)).trans
    ((Equiv.prodComm _ _).trans (Fin.snocEquiv (fun _ : Fin (n+1)=>F)))

omit [Field F] [Fintype F] [DecidableEq F] in
theorem tupleEquiv_apply_succ (n : ℕ) (x : Space F (n+1)) :
    tupleEquiv F (n+1) x=Fin.snoc (tupleEquiv F n x.1) x.2 := rfl

def CoordOffsets (n : ℕ) := ∀ i : Fin n, (Fin (i.val+1)→F)→F

def coordSlice (n : ℕ) (f : CoordOffsets F n) (s : F) (x : Fin n→F) : Fin n→F :=
  fun i=>s*x i+f i (fun j=>x ⟨j.val,lt_of_lt_of_le j.isLt (Nat.succ_le_of_lt i.isLt)⟩)

def fromCoords : (n : ℕ)→CoordOffsets F n→Offsets F n
| 0,_ => PUnit.unit
| n+1,f => (fromCoords n (fun i=>f i.castSucc),fun x u=>f (Fin.last n) (Fin.snoc (tupleEquiv F n x) u))

omit [Fintype F] [DecidableEq F] in
theorem fromCoords_slice (n : ℕ) (f : CoordOffsets F n) (s : F) (x : Space F n) :
    tupleEquiv F n (slice F n (fromCoords F n f) s x)=coordSlice F n f s (tupleEquiv F n x) := by
  induction n with
  | zero => funext i; exact Fin.elim0 i
  | succ n ih =>
    funext i
    refine Fin.lastCases ?_ (fun j=>?_) i
    · simp only [tupleEquiv_apply_succ,Fin.snoc_last,coordSlice,slice,fromCoords]
      congr 1
    · simp only [tupleEquiv_apply_succ,Fin.snoc_castSucc,coordSlice,slice,fromCoords]
      have h := congrFun (ih (fun j=>f j.castSucc) x.1) j
      rw [h]
      unfold coordSlice
      congr 1
      change f j.castSucc _ = f j.castSucc _
      congr 1
      funext k
      change tupleEquiv F n x.1 ⟨k.val,lt_of_lt_of_le k.isLt (Nat.succ_le_of_lt j.isLt)⟩ =
        Fin.snoc (α:=fun _ : Fin (n+1)=>F) (tupleEquiv F n x.1) x.2 (Fin.castSucc ⟨k.val,lt_of_lt_of_le k.isLt (Nat.succ_le_of_lt j.isLt)⟩)
      exact (Fin.snoc_castSucc (α:=fun _ : Fin (n+1)=>F) x.2 (tupleEquiv F n x.1) ⟨k.val,lt_of_lt_of_le k.isLt (Nat.succ_le_of_lt j.isLt)⟩).symm

def coordImage (n : ℕ) (f : CoordOffsets F n) : Finset (F×(Fin n→F)) :=
  Finset.univ.image (fun p : F×(Fin n→F)=>(p.1, coordSlice F n f p.1 p.2))

theorem coord_image_eq (n : ℕ) (f : CoordOffsets F n) :
    coordImage F n f=
      (Finset.univ.image (fun p : F×Space F n=>(p.1,slice F n (fromCoords F n f) p.1 p.2))).map
        (Equiv.prodCongr (Equiv.refl F) (tupleEquiv F n)).toEmbedding := by
  classical
  ext p
  constructor
  · intro hp
    obtain ⟨x,_,hx⟩ := Finset.mem_image.mp hp
    apply Finset.mem_map.mpr
    let y := (tupleEquiv F n).symm x.2
    refine ⟨(x.1,slice F n (fromCoords F n f) x.1 y),Finset.mem_image.mpr ⟨(x.1,y),Finset.mem_univ _,rfl⟩,?_⟩
    change (x.1,tupleEquiv F n (slice F n (fromCoords F n f) x.1 y))=p
    rw [fromCoords_slice,(tupleEquiv F n).apply_symm_apply]
    exact hx
  · intro hp
    obtain ⟨y,hy,he⟩ := Finset.mem_map.mp hp
    obtain ⟨x,_,rfl⟩ := Finset.mem_image.mp hy
    apply Finset.mem_image.mpr
    refine ⟨(x.1,tupleEquiv F n x.2),Finset.mem_univ _,?_⟩
    change (x.1,tupleEquiv F n (slice F n (fromCoords F n f) x.1 x.2))=p at he
    rw [fromCoords_slice] at he
    exact he

theorem literal_coordinate_lower (n : ℕ) (f : CoordOffsets F n) :
    boundValue F n≤((coordImage F n f).card:ℚ) := by
  rw [coord_image_eq,Finset.card_map,literal_image_size]
  exact triangular_integer_jensen F n (fromCoords F n f)

def toCoords : (n : ℕ)→Offsets F n→CoordOffsets F n
| 0,_,i => Fin.elim0 i
| n+1,f,i => Fin.lastCases (motive:=fun i=>(Fin (i.val+1)→F)→F)
    (fun v=>f.2 ((tupleEquiv F n).symm (fun j=>v j.castSucc)) (v (Fin.last n)))
    (fun j=>toCoords n f.1 j) i

omit [Field F] [Fintype F] [DecidableEq F] in
theorem from_to_coords (n : ℕ) (f : Offsets F n) : fromCoords F n (toCoords F n f)=f := by
  induction n with
  | zero => exact Subsingleton.elim (α:=PUnit) _ _
  | succ n ih =>
    apply Prod.ext
    · change fromCoords F n (fun j=>toCoords F (n+1) f j.castSucc)=f.1
      simp only [toCoords,Fin.lastCases_castSucc]
      exact ih f.1
    · funext x v
      change toCoords F (n+1) f (Fin.last n) (Fin.snoc (tupleEquiv F n x) v)=f.2 x v
      simp only [toCoords,Fin.lastCases_last]
      have h1 : (fun j : Fin n=>Fin.snoc (α:=fun _ : Fin (n+1)=>F) (tupleEquiv F n x) v j.castSucc)=tupleEquiv F n x := by
        funext j
        exact Fin.snoc_castSucc (α:=fun _ : Fin (n+1)=>F) v (tupleEquiv F n x) j
      have h2 : Fin.snoc (α:=fun _ : Fin (n+1)=>F) (tupleEquiv F n x) v (Fin.last n)=v :=
        Fin.snoc_last (α:=fun _ : Fin (n+1)=>F) _ _
      change f.2 ((tupleEquiv F n).symm (fun j : Fin n=>Fin.snoc (α:=fun _ : Fin (n+1)=>F) (tupleEquiv F n x) v j.castSucc)) (Fin.snoc (α:=fun _ : Fin (n+1)=>F) (tupleEquiv F n x) v (Fin.last n))=f.2 x v
      rw [h1,h2,(tupleEquiv F n).symm_apply_apply]

theorem literal_coordinate_even_exact (n : ℕ) (h2 : (2:F)=0) :
    (∀ f : CoordOffsets F n, boundValue F n≤((coordImage F n f).card:ℚ)) ∧
      ∃ f : CoordOffsets F n, ((coordImage F n f).card:ℚ)=boundValue F n := by
  refine ⟨literal_coordinate_lower F n,?_⟩
  obtain ⟨f,hf⟩ := (exact_char_two_minimum F n h2).2
  refine ⟨toCoords F n f,?_⟩
  rw [coord_image_eq,Finset.card_map,literal_image_size,from_to_coords,hf]

end Kakeya

#print axioms Kakeya.tupleEquiv
#print axioms Kakeya.tupleEquiv_apply_succ
#print axioms Kakeya.CoordOffsets
#print axioms Kakeya.coordSlice
#print axioms Kakeya.fromCoords
#print axioms Kakeya.fromCoords_slice
#print axioms Kakeya.coordImage
#print axioms Kakeya.coord_image_eq
#print axioms Kakeya.literal_coordinate_lower
#print axioms Kakeya.toCoords
#print axioms Kakeya.from_to_coords
#print axioms Kakeya.literal_coordinate_even_exact
