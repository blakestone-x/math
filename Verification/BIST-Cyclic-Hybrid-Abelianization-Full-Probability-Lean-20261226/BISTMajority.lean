import Mathlib.Tactic
namespace BISTMajority
noncomputable section
open Classical
set_option linter.unusedSectionVars false
variable {G H : Type*} [Group G] [Group H] [Fintype G] [Fintype H]

def violations (f : G→H) : Finset (G×G) :=
  Finset.univ.filter (fun p=>f (p.1*p.2)≠f p.1*f p.2)
def ratio (f : G→H) (a x : G) : H := f (a*x)*(f x)⁻¹
def fibre (g : G→H) (v : H) : Finset G := Finset.univ.filter (fun x=>g x=v)
def mode (f : G→H) (a : G) : H :=
  Classical.choose (Finset.exists_max_image (Finset.univ : Finset H)
    (fun v=>(fibre (ratio f a) v).card) Finset.univ_nonempty)
theorem mode_max (f : G→H) (a : G) (v : H) :
    (fibre (ratio f a) v).card≤(fibre (ratio f a) (mode f a)).card :=
  (Classical.choose_spec (Finset.exists_max_image (Finset.univ : Finset H)
    (fun v=>(fibre (ratio f a) v).card) Finset.univ_nonempty)).2 v (Finset.mem_univ _)
def modeBad (f : G→H) (a : G) : Finset G :=
  Finset.univ.filter (fun x=>ratio f a x≠mode f a)
def collisionBad (f : G→H) (a : G) : Finset (G×G) :=
  Finset.univ.filter (fun p=>ratio f a p.1≠ratio f a p.2)
def lift₁ (p : G×G) : G×G := (p.2,p.2⁻¹*p.1)
def lift₂ (a : G) (p : G×G) : G×G := (a*p.2,p.2⁻¹*p.1)
theorem lift₁_injective : Function.Injective (lift₁ (G:=G)) := by
  intro p q he
  have h2 : p.2=q.2 := congrArg Prod.fst he
  have h1 : p.2⁻¹*p.1=q.2⁻¹*q.1 := congrArg Prod.snd he
  rw [h2] at h1
  exact Prod.ext (mul_left_cancel h1) h2
theorem lift₂_injective (a : G) : Function.Injective (lift₂ a) := by
  intro p q he
  have h2 : p.2=q.2 := mul_left_cancel (congrArg Prod.fst he)
  have h1 : p.2⁻¹*p.1=q.2⁻¹*q.1 := congrArg Prod.snd he
  rw [h2] at h1
  exact Prod.ext (mul_left_cancel h1) h2

theorem ratio_equal_two_good (f : G→H) (a x y : G)
    (h1 : f (y*(y⁻¹*x))=f y*f (y⁻¹*x))
    (h2 : f ((a*y)*(y⁻¹*x))=f (a*y)*f (y⁻¹*x)) :
    ratio f a x=ratio f a y := by
  rw [show y*(y⁻¹*x)=x by group] at h1
  rw [show (a*y)*(y⁻¹*x)=a*x by group] at h2
  unfold ratio
  rw [h1,h2]
  group

theorem collision_count_le_two_errors (f : G→H) (a : G) :
    (collisionBad f a).card≤2*(violations f).card := by
  let A := (Finset.univ : Finset (G×G)).filter (fun p=>lift₁ p∈violations f)
  let B := (Finset.univ : Finset (G×G)).filter (fun p=>lift₂ a p∈violations f)
  have hsub : collisionBad f a⊆A∪B := by
    intro p hp
    by_contra hn
    have hh : ratio f a p.1≠ratio f a p.2 := (Finset.mem_filter.mp hp).2
    have h1 : f (p.2*(p.2⁻¹*p.1))=f p.2*f (p.2⁻¹*p.1) := by
      by_contra h
      apply hn
      apply Finset.mem_union.mpr; left
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,Finset.mem_filter.mpr ⟨Finset.mem_univ _,h⟩⟩
    have h2 : f ((a*p.2)*(p.2⁻¹*p.1))=f (a*p.2)*f (p.2⁻¹*p.1) := by
      by_contra h
      apply hn
      apply Finset.mem_union.mpr; right
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,Finset.mem_filter.mpr ⟨Finset.mem_univ _,h⟩⟩
    exact hh (ratio_equal_two_good f a p.1 p.2 h1 h2)
  have hcA : A.card≤(violations f).card := by
    apply Finset.card_le_card_of_injOn lift₁
    · intro x hx; exact (Finset.mem_filter.mp hx).2
    · exact lift₁_injective.injOn
  have hcB : B.card≤(violations f).card := by
    apply Finset.card_le_card_of_injOn (lift₂ a)
    · intro x hx; exact (Finset.mem_filter.mp hx).2
    · exact (lift₂_injective a).injOn
  have hcard := Finset.card_le_card hsub
  have hu := Finset.card_union_le A B
  omega

theorem pair_card_rows (P : G→G→Prop) [DecidableRel P] :
    ((Finset.univ : Finset (G×G)).filter (fun p=>P p.1 p.2)).card =
      ∑ x : G,((Finset.univ : Finset G).filter (fun y=>P x y)).card := by
  let S := (Finset.univ : Finset (G×G)).filter (fun p=>P p.1 p.2)
  have h := Finset.card_eq_sum_card_fiberwise (f:=Prod.fst) (s:=S) (t:=Finset.univ)
    (fun _ _=>Finset.mem_univ _)
  rw [h]
  apply Finset.sum_congr rfl
  intro x _
  apply Finset.card_bij (fun p _=>p.2)
  · intro p hp
    simp [S] at hp
    simp [← hp.2,hp.1]
  · intro p hp q hq he
    have hp1 : p.1=x := (Finset.mem_filter.mp hp).2
    have hq1 : q.1=x := (Finset.mem_filter.mp hq).2
    exact Prod.ext (hp1.trans hq1.symm) he
  · intro y hy
    refine ⟨(x,y),?_,rfl⟩
    simpa [S] using hy

theorem mode_bad_count (f : G→H) (a : G) :
    Fintype.card G*(modeBad f a).card≤2*(violations f).card := by
  have hc := collision_count_le_two_errors f a
  have hc' : (∑ x : G,((Finset.univ : Finset G).filter (fun y=>ratio f a x≠ratio f a y)).card) ≤ 2*(violations f).card := by
    have he := pair_card_rows (G:=G) (fun x y=>ratio f a x≠ratio f a y)
    change (collisionBad f a).card = _ at he
    exact he.symm ▸ hc
  have hs (x : G) : (modeBad f a).card≤
      ((Finset.univ : Finset G).filter (fun y=>ratio f a x≠ratio f a y)).card := by
    have hm := mode_max f a (ratio f a x)
    have h1 := Finset.card_filter_add_card_filter_not (s:=Finset.univ) (fun y=>ratio f a y=mode f a)
    have h2 := Finset.card_filter_add_card_filter_not (s:=Finset.univ) (fun y=>ratio f a y=ratio f a x)
    change (fibre (ratio f a) (mode f a)).card+(modeBad f a).card=Fintype.card G at h1
    change (fibre (ratio f a) (ratio f a x)).card+
      ((Finset.univ : Finset G).filter (fun y=>ratio f a y≠ratio f a x)).card=Fintype.card G at h2
    have he : ((Finset.univ : Finset G).filter (fun y=>ratio f a y≠ratio f a x))=
      ((Finset.univ : Finset G).filter (fun y=>ratio f a x≠ratio f a y)) := by ext y; simp [eq_comm]
    rw [he] at h2
    omega
  have he := Finset.sum_le_sum (fun x _=>hs x : ∀ x∈(Finset.univ : Finset G),_)
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul] at he
  exact he.trans hc'

def shiftedModeBad (f : G→H) (a b : G) : Finset G :=
  Finset.univ.filter (fun x=>ratio f a (b*x)≠mode f a)
theorem shifted_mode_bad_card (f : G→H) (a b : G) :
    (shiftedModeBad f a b).card=(modeBad f a).card := by
  unfold shiftedModeBad modeBad
  apply Finset.card_bij (fun x _=>b*x)
  · intro x hx
    simpa using hx
  · intro x hx y hy he
    exact mul_left_cancel he
  · intro y hy
    refine ⟨b⁻¹*y,?_,by group⟩
    simpa using hy

theorem three_modes_good (f : G→H) (a b : G)
    (hf : 6*(violations f).card < Fintype.card G*Fintype.card G) :
    ∃ x, ratio f (a*b) x=mode f (a*b) ∧
         ratio f a (b*x)=mode f a ∧ ratio f b x=mode f b := by
  let U := modeBad f (a*b) ∪ shiftedModeBad f a b ∪ modeBad f b
  have h1 := mode_bad_count f (a*b)
  have h2 := mode_bad_count f a
  have h3 := mode_bad_count f b
  have hU : U.card≤(modeBad f (a*b)).card+(modeBad f a).card+(modeBad f b).card := by
    have hh := Finset.card_union_le (modeBad f (a*b) ∪ shiftedModeBad f a b) (modeBad f b)
    have hi := Finset.card_union_le (modeBad f (a*b)) (shiftedModeBad f a b)
    rw [shifted_mode_bad_card f a b] at hi
    dsimp [U]
    omega
  have hmul := Nat.mul_le_mul_left (Fintype.card G) hU
  rw [Nat.mul_add,Nat.mul_add] at hmul
  have hsmall : U.card < Fintype.card G := by
    by_contra h
    have hh := Nat.mul_le_mul_left (Fintype.card G) (by omega : Fintype.card G≤U.card)
    omega
  obtain ⟨x,hx⟩ : ∃ x,x∉U := by
    by_contra hn
    push Not at hn
    have hh := Finset.card_le_card (fun x _=>hn x : (Finset.univ : Finset G)⊆U)
    simp at hh
    omega
  have hxa : x∉modeBad f (a*b) := fun he=>hx (Finset.mem_union.mpr (Or.inl (Finset.mem_union.mpr (Or.inl he))))
  have hxb : x∉shiftedModeBad f a b := fun he=>hx (Finset.mem_union.mpr (Or.inl (Finset.mem_union.mpr (Or.inr he))))
  have hxc : x∉modeBad f b := fun he=>hx (Finset.mem_union.mpr (Or.inr he))
  exact ⟨x,by simpa [modeBad] using hxa,by simpa [shiftedModeBad] using hxb,by simpa [modeBad] using hxc⟩

theorem ratio_telescoping (f : G→H) (a b x : G) :
    ratio f (a*b) x=ratio f a (b*x)*ratio f b x := by
  unfold ratio
  rw [mul_assoc a b x]
  group

theorem mode_mul (f : G→H)
    (hf : 6*(violations f).card < Fintype.card G*Fintype.card G) (a b : G) :
    mode f (a*b)=mode f a*mode f b := by
  obtain ⟨x,h1,h2,h3⟩ := three_modes_good f a b hf
  rw [← h1,← h2,← h3]
  exact ratio_telescoping f a b x

def correctedHom (f : G→H)
    (hf : 6*(violations f).card < Fintype.card G*Fintype.card G) : G→*H where
  toFun := mode f
  map_one' := by
    have h := mode_mul f hf 1 1
    have he : mode f 1*1=mode f 1*mode f 1 := by simpa using h
    exact (mul_left_cancel he).symm
  map_mul' := mode_mul f hf

def wrong (f : G→H) : Finset G := Finset.univ.filter (fun a=>f a≠mode f a)
def rowBad (f : G→H) (a : G) : Finset G := Finset.univ.filter (fun x=>f (a*x)≠f a*f x)

theorem good_mode_wrong_row (f : G→H) (a : G) (ha : a∈wrong f)
    (x : G) (hx : ratio f a x=mode f a) : x∈rowBad f a := by
  have he : f a≠mode f a := (Finset.mem_filter.mp ha).2
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_univ _,?_⟩
  intro h
  apply he
  rw [← hx,ratio,h]
  group

theorem wrong_row_lower (f : G→H) (a : G) (ha : a∈wrong f) :
    Fintype.card G*Fintype.card G-2*(violations f).card≤
      Fintype.card G*(rowBad f a).card := by
  have hsub : fibre (ratio f a) (mode f a) ⊆ rowBad f a := by
    intro x hx
    exact good_mode_wrong_row f a ha x (Finset.mem_filter.mp hx).2
  have hc := Finset.card_le_card hsub
  have hpart := Finset.card_filter_add_card_filter_not (s:=Finset.univ) (fun x=>ratio f a x=mode f a)
  change (fibre (ratio f a) (mode f a)).card+(modeBad f a).card=Fintype.card G at hpart
  have hn : Fintype.card G ≤ (rowBad f a).card+(modeBad f a).card := by omega
  have hm := Nat.mul_le_mul_left (Fintype.card G) hn
  rw [Nat.mul_add] at hm
  have hbad := mode_bad_count f a
  omega

theorem row_error_sum (f : G→H) : (∑ a : G,(rowBad f a).card)=(violations f).card := by
  symm
  exact pair_card_rows (G:=G) (fun x y=>f (x*y)≠f x*f y)

theorem discrepancy_precise (f : G→H) :
    (wrong f).card*(Fintype.card G*Fintype.card G-2*(violations f).card)≤
      Fintype.card G*(violations f).card := by
  have hsum := Finset.sum_le_sum (fun a ha=>wrong_row_lower f a ha : ∀ a∈wrong f,_)
  simp only [Finset.sum_const,nsmul_eq_mul,← Finset.mul_sum] at hsum
  have hle : (∑ a∈wrong f,(rowBad f a).card) ≤ ∑ a : G,(rowBad f a).card :=
    Finset.sum_le_sum_of_subset (Finset.subset_univ _)
  rw [row_error_sum] at hle
  exact hsum.trans (Nat.mul_le_mul_left _ hle)

theorem discrepancy_small (f : G→H)
    (hf : 40*(violations f).card < Fintype.card G*Fintype.card G) :
    10*(wrong f).card < Fintype.card G := by
  by_contra hn
  have hN : 0<Fintype.card G := Fintype.card_pos
  have hn' : Fintype.card G≤10*(wrong f).card := by omega
  have hp := discrepancy_precise f
  have h10 := Nat.mul_le_mul_left 10 hp
  -- h10: ten times wrong*gap ≤ ten times N*errors
  have hm : Fintype.card G*(Fintype.card G*Fintype.card G-2*(violations f).card) ≤
      Fintype.card G*(10*(violations f).card) := by
    calc
      _ ≤ (10*(wrong f).card)*(Fintype.card G*Fintype.card G-2*(violations f).card) :=
        Nat.mul_le_mul_right _ hn'
      _ ≤ 10*(Fintype.card G*(violations f).card) := by simpa [Nat.mul_assoc] using h10
      _ = _ := by ring
  have hc := Nat.le_of_mul_le_mul_left hm hN
  omega

theorem majority_correction_counts (f : G→H)
    (hf : 6*(violations f).card < Fintype.card G*Fintype.card G) :
    ∃ h : G→*H,
      ((Finset.univ.filter (fun a=>f a≠h a)).card)*
        (Fintype.card G*Fintype.card G-2*(violations f).card)≤
          Fintype.card G*(violations f).card ∧
      ∀ a, Fintype.card G*(Finset.univ.filter (fun x=>ratio f a x≠h a)).card≤2*(violations f).card := by
  refine ⟨correctedHom f hf,?_ ,?_⟩
  · exact discrepancy_precise f
  · exact mode_bad_count f

theorem majority_correction_source (f : G→H)
    (hf : 40*(violations f).card < Fintype.card G*Fintype.card G) :
    ∃ h : G→*H,10*(Finset.univ.filter (fun a=>f a≠h a)).card < Fintype.card G := by
  refine ⟨correctedHom f (by omega),?_⟩
  exact discrepancy_small f hf

theorem mode_frequency (f : G→H) (a : G) :
    Fintype.card G*Fintype.card G ≤
      Fintype.card G*(fibre (ratio f a) (mode f a)).card+2*(violations f).card := by
  have hpart := Finset.card_filter_add_card_filter_not (s:=Finset.univ) (fun x=>ratio f a x=mode f a)
  change (fibre (ratio f a) (mode f a)).card+(modeBad f a).card=Fintype.card G at hpart
  have hm := congrArg (fun n : ℕ=>Fintype.card G*n) hpart
  change Fintype.card G*((fibre (ratio f a) (mode f a)).card+(modeBad f a).card)=Fintype.card G*Fintype.card G at hm
  rw [Nat.mul_add] at hm
  have hbad := mode_bad_count f a
  omega

theorem unique_mode (f : G→H) (a : G)
    (hf : 6*(violations f).card < Fintype.card G*Fintype.card G) (v : H)
    (hv : (fibre (ratio f a) (mode f a)).card≤(fibre (ratio f a) v).card) :
    v=mode f a := by
  by_contra hn
  have hd : Disjoint (fibre (ratio f a) (mode f a)) (fibre (ratio f a) v) := by
    apply Finset.disjoint_left.mpr
    intro x hx hy
    exact hn ((Finset.mem_filter.mp hy).2.symm.trans (Finset.mem_filter.mp hx).2)
  have hu : ((fibre (ratio f a) (mode f a))∪fibre (ratio f a) v).card≤Fintype.card G :=
    Finset.card_le_univ _
  rw [Finset.card_union_of_disjoint hd] at hu
  have htwo : 2*(fibre (ratio f a) (mode f a)).card≤Fintype.card G := by omega
  have hm := Nat.mul_le_mul_left (Fintype.card G) htwo
  have hfreq := mode_frequency f a
  have he : Fintype.card G*(2*(fibre (ratio f a) (mode f a)).card)=
      2*(Fintype.card G*(fibre (ratio f a) (mode f a)).card) := by ring
  rw [he] at hm
  omega

end
end BISTMajority
#print axioms BISTMajority.mode_max
#print axioms BISTMajority.lift₁_injective
#print axioms BISTMajority.lift₂_injective
#print axioms BISTMajority.ratio_equal_two_good
#print axioms BISTMajority.collision_count_le_two_errors
#print axioms BISTMajority.pair_card_rows
#print axioms BISTMajority.mode_bad_count
#print axioms BISTMajority.shifted_mode_bad_card
#print axioms BISTMajority.three_modes_good
#print axioms BISTMajority.ratio_telescoping
#print axioms BISTMajority.mode_mul
#print axioms BISTMajority.correctedHom
#print axioms BISTMajority.good_mode_wrong_row
#print axioms BISTMajority.wrong_row_lower
#print axioms BISTMajority.row_error_sum
#print axioms BISTMajority.discrepancy_precise
#print axioms BISTMajority.discrepancy_small
#print axioms BISTMajority.majority_correction_counts
#print axioms BISTMajority.majority_correction_source
#print axioms BISTMajority.mode_frequency
#print axioms BISTMajority.unique_mode
