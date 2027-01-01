import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Tactic
namespace ChainExt
noncomputable section
open Classical
variable {I : Type*} [Fintype I] {B : ℕ}
abbrev Grid (I : Type*) (B : ℕ) := I→Fin (B+1)
def embed (z : Grid I B) (i : I) : ℝ := (z i).val
def Box (B : ℕ) (x : I→ℝ) : Prop := ∀ i,0≤x i∧x i≤B
def radius (x : I→ℝ) (z : Grid I B) : ℝ :=
  (insert 0 (Finset.univ.image fun i=>x i-embed z i)).sup' ⟨0,Finset.mem_insert_self _ _⟩ id
omit [Fintype I] in theorem embed_box (z : Grid I B) : Box B (embed z) :=
  fun i=>⟨Nat.cast_nonneg _,by unfold embed; exact_mod_cast (show (z i).val≤B from Nat.le_of_lt_succ (z i).isLt)⟩
theorem radius_nonneg (x : I→ℝ) (z : Grid I B) : 0≤radius x z :=
  Finset.le_sup' id (Finset.mem_insert_self 0 _)
theorem radius_ge (x : I→ℝ) (z : Grid I B) (i : I) : x i-embed z i≤radius x z := by
  have hm : x i-embed z i ∈ insert 0 (Finset.univ.image fun j=>x j-embed z j) :=
    Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨i,Finset.mem_univ i,rfl⟩)
  exact Finset.le_sup' id hm
theorem radius_le_iff {x : I→ℝ} {z : Grid I B} {t : ℝ} (ht : 0≤t) :
    radius x z≤t ↔ ∀ i,x i-embed z i≤t := by
  constructor
  · exact fun h i=>(radius_ge x z i).trans h
  · intro h
    apply Finset.sup'_le
    intro a ha
    rcases Finset.mem_insert.mp ha with rfl|ha
    · exact ht
    · obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp ha
      exact h i
theorem radius_compare {x y : I→ℝ} {z : Grid I B} {e : ℝ} (he : 0≤e) (h : ∀ i,x i≤y i+e) :
    radius x z≤radius y z+e := by
  apply (radius_le_iff (add_nonneg (radius_nonneg y z) he)).2
  intro i
  linarith [h i,radius_ge y z i]
def closest (B : ℕ) (x : I→ℝ) (t : ℝ) (i : I) : Fin (B+1) :=
  ⟨min B ⌈x i-t⌉₊,Nat.lt_succ_of_le (min_le_left _ _)⟩
omit [Fintype I] in theorem closest_val {x : I→ℝ} (hx : Box B x) {t : ℝ} (ht : 0≤t) (i : I) :
    (closest B x t i).val=⌈x i-t⌉₊ := by
  change min B ⌈x i-t⌉₊=⌈x i-t⌉₊
  apply min_eq_right
  apply Nat.ceil_le.mpr
  linarith [(hx i).2]
/-- The coordinatewise least grid point feasible at radius t. -/
theorem closest_iff {x : I→ℝ} (hx : Box B x) {t : ℝ} (ht : 0≤t) (z : Grid I B) :
    (∀ i,closest B x t i≤z i) ↔ radius x z≤t := by
  rw [radius_le_iff ht]
  constructor
  · intro h i
    have hh : ⌈x i-t⌉₊≤(z i).val := by rw [← closest_val hx ht]; exact h i
    have hh' := Nat.ceil_le.mp hh
    unfold embed
    linarith
  · intro h i
    change (closest B x t i).val≤(z i).val
    rw [closest_val hx ht]
    apply Nat.ceil_le.mpr
    have hi := h i
    unfold embed at hi
    linarith
theorem closest_feasible {x : I→ℝ} (hx : Box B x) {t : ℝ} (ht : 0≤t) :
    radius x (closest B x t)≤t := (closest_iff hx ht _).mp (fun _=>le_rfl)
/-- One-sided discrete Lipschitz property (follows from monotonicity and symmetric sup 1-Lipschitz). -/
def Discrete (f : Grid I B→ℝ) : Prop := ∀ z w (e : ℕ),
  (∀ i,(w i).val≤(z i).val+e)→f w≤f z+e
omit [Fintype I] in theorem discrete_mono {f : Grid I B→ℝ} (hf : Discrete f) {z w : Grid I B}
    (h : ∀ i,z i≤w i) : f z≤f w := by
  simpa using hf w z 0 (fun i=>by simpa using h i)
omit [Fintype I] in theorem discrete_from_mono_lipschitz {f : Grid I B→ℝ}
    (hm : ∀ z w,(∀ i,z i≤w i)→f z≤f w)
    (hl : ∀ z w (e : ℕ),(∀ i, |embed z i-embed w i|≤e)→|f z-f w|≤e) : Discrete f := by
  intro z w e h
  let u : Grid I B := fun i=>⟨min B ((z i).val+e),Nat.lt_succ_of_le (min_le_left _ _)⟩
  have hw : ∀ i,w i≤u i := fun i=>le_min (Nat.le_of_lt_succ (w i).isLt) (h i)
  have hu : ∀ i, |embed u i-embed z i|≤e := by
    intro i
    have h1 : (z i).val≤(u i).val := le_min (Nat.le_of_lt_succ (z i).isLt) (Nat.le_add_right _ _)
    have h2 : (u i).val≤(z i).val+e := min_le_right _ _
    change |((u i).val:ℝ)-(z i).val|≤(e:ℝ)
    have a : ((z i).val:ℝ)≤(u i).val := by exact_mod_cast h1
    have b : ((u i).val:ℝ)≤(z i).val+e := by exact_mod_cast h2
    exact abs_le.mpr ⟨by linarith,by linarith⟩
  have he := (abs_le.mp (hl u z e hu)).2
  linarith [hm w u hw]
end
end ChainExt

#print axioms ChainExt.Grid
#print axioms ChainExt.embed
#print axioms ChainExt.Box
#print axioms ChainExt.radius
#print axioms ChainExt.embed_box
#print axioms ChainExt.radius_nonneg
#print axioms ChainExt.radius_ge
#print axioms ChainExt.radius_le_iff
#print axioms ChainExt.radius_compare
#print axioms ChainExt.closest
#print axioms ChainExt.closest_val
#print axioms ChainExt.closest_iff
#print axioms ChainExt.closest_feasible
#print axioms ChainExt.Discrete
#print axioms ChainExt.discrete_mono
#print axioms ChainExt.discrete_from_mono_lipschitz
