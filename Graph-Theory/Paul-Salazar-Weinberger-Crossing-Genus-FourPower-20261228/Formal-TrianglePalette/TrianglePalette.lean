import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic

namespace TrianglePalette
open scoped BigOperators
abbrev H (g : ℕ) := (Fin g → ZMod 2) × (Fin g → ZMod 2)

def omegaPair {g : ℕ} (a b : H g) : ZMod 2 :=
  ∑ i, (a.1 i*b.2 i + a.2 i*b.1 i)

theorem omega_symm {g : ℕ} (a b : H g) : omegaPair a b = omegaPair b a := by
  unfold omegaPair
  apply Finset.sum_congr rfl
  intro i hi
  ring

theorem omega_alt {g : ℕ} (a : H g) : omegaPair a a = 0 := by
  unfold omegaPair
  apply Finset.sum_eq_zero
  intro i hi
  calc
    _ = 2*(a.1 i*a.2 i) := by ring
    _ = 0 := by
      have h : (2:ZMod 2)=0 := by decide +kernel
      simp [h]

theorem palette_card (g : ℕ) : Fintype.card (H g) = 4^g := by
  simp [H, ← mul_pow]

/-- Source three local theta intersection equations, with the actual reversed
root rotation terms 0,1,0 and arbitrary independent-edge crossing parities. -/
def LocalTheta {g : ℕ} (a b c : H g) : Prop :=
  ∃ x y z : ZMod 2, omegaPair a b = x+y ∧
    omegaPair a c = 1+z+y ∧ omegaPair b c = z+x

theorem theta_sum {g : ℕ} (a b c : H g) (h : LocalTheta a b c) :
    omegaPair a b + omegaPair a c + omegaPair b c = 1 := by
  obtain ⟨x,y,z,h1,h2,h3⟩ := h
  rw [h1,h2,h3]
  calc
    _ = 1+2*x+2*y+2*z := by ring
    _ = 1 := by
      have h : (2:ZMod 2)=0 := by decide +kernel
      simp [h]

theorem triangle_distinct {g : ℕ} (a b c : H g)
    (h : omegaPair a b + omegaPair a c + omegaPair b c = 1) :
    a≠b ∧ a≠c ∧ b≠c := by
  have hzero : ∀ r : ZMod 2, r+r=0 := by decide +kernel
  refine ⟨?_,?_,?_⟩
  · intro he
    subst b
    rw [omega_alt,zero_add,hzero] at h
    exact zero_ne_one h
  · intro he
    subst c
    rw [omega_alt,omega_symm b a,add_zero,hzero] at h
    exact zero_ne_one h
  · intro he
    subst c
    rw [omega_alt,add_zero,hzero] at h
    exact zero_ne_one h

/-- A symmetric labeling of complete graph edges satisfying every rooted
triangle's mod-two condition. -/
def Valid {m g : ℕ} (v : Fin m → Fin m → H g) : Prop :=
  (∀ i j, v i j = v j i) ∧
  ∀ i j k, i<j → j<k → LocalTheta (v i j) (v i k) (v j k)

theorem incident_distinct {m g : ℕ} {v : Fin m → Fin m → H g}
    (h : Valid v) (i j k : Fin m) (hij : i≠j) (hik : i≠k) (hjk : j≠k) :
    v i j ≠ v i k := by
  obtain ⟨hs,ht⟩ := h
  rcases lt_or_gt_of_ne hij with hij' | hij'
  · rcases lt_or_gt_of_ne hik with hik' | hik'
    · rcases lt_or_gt_of_ne hjk with hjk' | hjk'
      · exact (triangle_distinct _ _ _ (theta_sum _ _ _ (ht i j k hij' hjk'))).1
      · exact ((triangle_distinct _ _ _ (theta_sum _ _ _ (ht i k j hik' hjk'))).1).symm
    · have hh := (triangle_distinct _ _ _ (theta_sum _ _ _ (ht k i j hik' hij'))).2.1
      rw [hs k i] at hh
      exact hh.symm
  · rcases lt_or_gt_of_ne hik with hik' | hik'
    · have hh := (triangle_distinct _ _ _ (theta_sum _ _ _ (ht j i k hij' hik'))).2.1
      rw [hs j i] at hh
      exact hh
    · rcases lt_or_gt_of_ne hjk with hjk' | hjk'
      · have hh := (triangle_distinct _ _ _ (theta_sum _ _ _ (ht j k i hjk' hik'))).2.2
        rw [hs j i,hs k i] at hh
        exact hh
      · have hh := (triangle_distinct _ _ _ (theta_sum _ _ _ (ht k j i hjk' hij'))).2.2
        rw [hs k i,hs j i] at hh
        exact hh.symm

def directedColor {m g : ℕ} (v : Fin m → Fin m → H g) (c : H g) :
    Finset (Fin m × Fin m) := (Finset.univ : Finset (Fin m)).offDiag.filter fun p => v p.1 p.2 = c

theorem directed_mem {m g : ℕ} (v : Fin m → Fin m → H g) (c : H g)
    (p : Fin m × Fin m) : p ∈ directedColor v c ↔ p.1≠p.2 ∧ v p.1 p.2=c := by
  simp [directedColor,Finset.mem_offDiag]

theorem directed_card_le {m g : ℕ} (v : Fin m → Fin m → H g)
    (h : Valid v) (c : H g) : (directedColor v c).card ≤ m := by
  let S := directedColor v c
  have he : (S.image Prod.fst).card = S.card := by
    apply Finset.card_image_iff.mpr
    intro a ha b hb hab
    have h1 := (directed_mem v c a).mp ha
    have h2 := (directed_mem v c b).mp hb
    have hh : a.2=b.2 := by
      by_contra hc
      have hn := incident_distinct h a.1 a.2 b.2 h1.1 (hab.symm ▸ h2.1) hc
      exact hn (h1.2.trans ((hab.symm ▸ h2.2).symm))
    exact Prod.ext hab hh
  have hb : (S.image Prod.fst).card ≤ m := by
    simpa using Finset.card_le_univ (S.image Prod.fst)
  change S.card ≤ m
  omega

theorem directed_even {m g : ℕ} (v : Fin m → Fin m → H g)
    (h : Valid v) (c : H g) : Even (directedColor v c).card := by
  let S := directedColor v c
  let A := S.filter fun p => p.1 < p.2
  let B := S.filter fun p => p.2 < p.1
  have hsplit : S=A∪B := by
    ext p
    simp only [A,B,Finset.mem_union,Finset.mem_filter]
    constructor
    · intro hp
      have hne := ((directed_mem v c p).mp hp).1
      rcases lt_or_gt_of_ne hne with hl | hr
      · exact Or.inl ⟨hp,hl⟩
      · exact Or.inr ⟨hp,hr⟩
    · rintro (⟨hp,_⟩ | ⟨hp,_⟩) <;> exact hp
  have hdis : Disjoint A B := by
    apply Finset.disjoint_left.mpr
    intro p ha hb
    exact lt_asymm (Finset.mem_filter.mp ha).2 (Finset.mem_filter.mp hb).2
  have himage : A.image Prod.swap = B := by
    ext p
    constructor
    · intro hp
      obtain ⟨q,hq,rfl⟩ := Finset.mem_image.mp hp
      obtain ⟨hqS,hlt⟩ := Finset.mem_filter.mp hq
      have hmem := (directed_mem v c q).mp hqS
      exact Finset.mem_filter.mpr ⟨(directed_mem v c q.swap).mpr
        ⟨hmem.1.symm,(h.1 _ _).trans hmem.2⟩,hlt⟩
    · intro hp
      obtain ⟨hpS,hlt⟩ := Finset.mem_filter.mp hp
      have hmem := (directed_mem v c p).mp hpS
      refine Finset.mem_image.mpr ⟨p.swap,?_,by simp⟩
      exact Finset.mem_filter.mpr ⟨(directed_mem v c p.swap).mpr
        ⟨hmem.1.symm,(h.1 _ _).trans hmem.2⟩,hlt⟩
  have hcard : A.card=B.card := by
    rw [← himage]
    exact (Finset.card_image_of_injective _ Prod.swap_injective).symm
  refine ⟨A.card,?_⟩
  change S.card = _
  rw [hsplit,Finset.card_union_of_disjoint hdis,← hcard]

theorem directed_odd_bound {m g : ℕ} (v : Fin m → Fin m → H g)
    (h : Valid v) (hm : Odd m) (c : H g) : (directedColor v c).card ≤ m-1 := by
  have hle := directed_card_le v h c
  obtain ⟨a,ha⟩ := directed_even v h c
  obtain ⟨b,hb⟩ := hm
  omega

theorem total_directed {m g : ℕ} (v : Fin m → Fin m → H g) :
    ∑ c, (directedColor v c).card = m*m-m := by
  have he := Finset.card_eq_sum_card_fiberwise
      (f := fun p : Fin m × Fin m => v p.1 p.2)
      (s := (Finset.univ : Finset (Fin m)).offDiag)
      (t := Finset.univ) (fun p hp => Finset.mem_univ _)
  rw [Finset.offDiag_card,Finset.card_univ,Fintype.card_fin] at he
  exact he.symm

theorem odd_palette_bound {m g : ℕ} (v : Fin m → Fin m → H g)
    (h : Valid v) (hm : Odd m) :
    m*m-m ≤ 4^g*(m-1) := by
  rw [← total_directed v]
  calc
    _ ≤ ∑ _c : H g, (m-1) := Finset.sum_le_sum (fun c _ => directed_odd_bound v h hm c)
    _ = _ := by rw [Finset.sum_const,Finset.card_univ,palette_card]; simp

theorem odd_palette_impossible (g : ℕ) (hg : 0 < g) :
    ¬ ∃ v : Fin (4^g+1) → Fin (4^g+1) → H g, Valid v := by
  rintro ⟨v,hv⟩
  have he : Even (4^g) := by
    obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hg)
    rw [pow_succ]
    exact ⟨2*4^k,by omega⟩
  have ho : Odd (4^g+1) := by
    obtain ⟨a,ha⟩ := he
    exact ⟨a,by omega⟩
  have h := odd_palette_bound v hv ho
  have hp : 0 < 4^g := by positivity
  have hm : (4^g+1)*(4^g+1)-(4^g+1)=4^g*(4^g+1) := by
    rw [Nat.add_mul,one_mul,Nat.add_sub_cancel]
  rw [hm] at h
  simp at h

theorem vertex_palette_bound {m g : ℕ} (v : Fin m → Fin m → H g)
    (h : Valid v) (i : Fin m) : m-1 ≤ 4^g := by
  let S := (Finset.univ : Finset (Fin m)).erase i
  have he : (S.image (v i)).card = S.card := by
    apply Finset.card_image_iff.mpr
    intro j hj k hk he
    by_contra hn
    exact incident_distinct h i j k
      (Finset.ne_of_mem_erase hj).symm (Finset.ne_of_mem_erase hk).symm hn he
  have hb : (S.image (v i)).card ≤ Fintype.card (H g) := Finset.card_le_univ _
  have hc : S.card=m-1 := by simp [S,Finset.card_erase_of_mem]
  rw [he,hc,palette_card] at hb
  exact hb

theorem genus_zero_impossible : ¬ ∃ v : Fin 3 → Fin 3 → H 0, Valid v := by
  rintro ⟨v,h⟩
  have := vertex_palette_bound v h 0
  omega

/-- Actual face permutations on the six halfedges of a theta ribbon.
Halfedges 0,1,2 at one endpoint correspond to 3,4,5 at the other. -/
abbrev Halfedge := Fin 6

def reverseEdge (i : Halfedge) : Halfedge :=
  if h : i.val<3 then ⟨i.val+3,by omega⟩ else ⟨i.val-3,by omega⟩

def rotateAgree (i : Halfedge) : Halfedge :=
  if h : i.val<3 then ⟨(i.val+1)%3,by omega⟩
  else ⟨3+(i.val-3+1)%3,by omega⟩

def rotateOpposite (i : Halfedge) : Halfedge :=
  if h : i.val<3 then ⟨(i.val+1)%3,by omega⟩
  else ⟨3+(i.val-3+2)%3,by omega⟩

def faceAgree := rotateAgree ∘ reverseEdge
def faceOpposite := rotateOpposite ∘ reverseEdge

theorem reverse_involution : ∀ i, reverseEdge (reverseEdge i) = i := by decide +kernel

theorem agreeing_one_cycle :
    ∀ i : Halfedge, (faceAgree^[6]) i=i ∧
      ∀ k : Fin 5, (faceAgree^[k.val+1]) i≠i := by decide +kernel

theorem opposite_three_cycles :
    ∀ i : Halfedge, (faceOpposite^[2]) i=i ∧ faceOpposite i≠i := by decide +kernel

/-- Root triple routes ordered by their common route first. A cyclic order is
encoded by the two following routes; root reversal changes every agreement. -/
def rootNext (i : Fin 3) : Fin 3 := ⟨(i.val+1)%3,by omega⟩
def rootPrev (i : Fin 3) : Fin 3 := ⟨(i.val+2)%3,by omega⟩
def endpointNext (i : Fin 3) : Fin 3 := if i=0 then 1 else 0
def rootAgreementIncreasing (i : Fin 3) : ZMod 2 :=
  if rootNext i=endpointNext i then 1 else 0
def rootAgreementReversed (i : Fin 3) : ZMod 2 :=
  if rootPrev i=endpointNext i then 1 else 0

theorem root_reversal_toggles : ∀ i, rootAgreementReversed i = 1-rootAgreementIncreasing i := by decide +kernel

theorem root_reversal_parity : ∑ i, rootAgreementReversed i = 1 := by decide +kernel

theorem root_reversal_vector : rootAgreementReversed 0=0 ∧
    rootAgreementReversed 1=1 ∧ rootAgreementReversed 2=0 := by decide +kernel

theorem ribbon_equations_imply_local {g : ℕ} (a b c : H g) (x y z : ZMod 2)
    (h1 : omegaPair a b = rootAgreementReversed 0 + x+y)
    (h2 : omegaPair a c = rootAgreementReversed 1 + z+y)
    (h3 : omegaPair b c = rootAgreementReversed 2 + z+x) :
    LocalTheta a b c := by
  obtain ⟨e0,e1,e2⟩ := root_reversal_vector
  refine ⟨x,y,z,?_,?_,?_⟩
  · simpa [e0] using h1
  · simpa [e1] using h2
  · simpa [e2] using h3

end TrianglePalette
#print axioms TrianglePalette.H
#print axioms TrianglePalette.omegaPair
#print axioms TrianglePalette.omega_symm
#print axioms TrianglePalette.omega_alt
#print axioms TrianglePalette.palette_card
#print axioms TrianglePalette.LocalTheta
#print axioms TrianglePalette.theta_sum
#print axioms TrianglePalette.triangle_distinct
#print axioms TrianglePalette.Valid
#print axioms TrianglePalette.incident_distinct
#print axioms TrianglePalette.directedColor
#print axioms TrianglePalette.directed_mem
#print axioms TrianglePalette.directed_card_le
#print axioms TrianglePalette.directed_even
#print axioms TrianglePalette.directed_odd_bound
#print axioms TrianglePalette.total_directed
#print axioms TrianglePalette.odd_palette_bound
#print axioms TrianglePalette.odd_palette_impossible
#print axioms TrianglePalette.vertex_palette_bound
#print axioms TrianglePalette.genus_zero_impossible
#print axioms TrianglePalette.Halfedge
#print axioms TrianglePalette.reverseEdge
#print axioms TrianglePalette.rotateAgree
#print axioms TrianglePalette.rotateOpposite
#print axioms TrianglePalette.faceAgree
#print axioms TrianglePalette.faceOpposite
#print axioms TrianglePalette.reverse_involution
#print axioms TrianglePalette.agreeing_one_cycle
#print axioms TrianglePalette.opposite_three_cycles
#print axioms TrianglePalette.rootNext
#print axioms TrianglePalette.rootPrev
#print axioms TrianglePalette.endpointNext
#print axioms TrianglePalette.rootAgreementIncreasing
#print axioms TrianglePalette.rootAgreementReversed
#print axioms TrianglePalette.root_reversal_toggles
#print axioms TrianglePalette.root_reversal_parity
#print axioms TrianglePalette.root_reversal_vector
#print axioms TrianglePalette.ribbon_equations_imply_local
