import Mathlib.Tactic
namespace ReflectedKernel
open Finset
def triangular (D k : ℤ) : ℕ := (D+1-|k|).toNat
noncomputable def transitions (D g h : ℤ) : Finset ℤ :=
 (Icc 0 D).filter (fun x=>0≤x+h-g ∧ x+h-g≤D)
noncomputable def failures (D g h : ℤ) : Finset ℤ :=
 (transitions D g h).filter (fun x=> g≤x ∧ x+h-g≤D-g)
noncomputable def connected (D g h : ℤ) : Finset ℤ :=
 (transitions D g h).filter (fun x=> x<g ∨ D-g<x+h-g)
theorem transition_interval (D g h : ℤ) :
 transitions D g h=Icc (max 0 (g-h)) (min D (D+g-h)) := by
  ext x
  simp [transitions,Finset.mem_Icc]
  omega
theorem transition_count (D g h : ℤ) : (transitions D g h).card=triangular D (h-g) := by
  rw [transition_interval,Int.card_Icc]
  unfold triangular
  by_cases hgh : g≤h
  · rw [max_eq_left (by omega),min_eq_right (by omega),abs_of_nonneg (by omega)]
    congr 1
    omega
  · rw [max_eq_right (by omega),min_eq_left (by omega),abs_of_nonpos (by omega)]
    congr 1
    omega
theorem failure_interval (D g h : ℤ) (hg : 0<g) (hh : 0<h) :
 failures D g h=Icc g (D-h) := by
  ext x
  simp [failures,transitions,Finset.mem_Icc]
  omega
theorem failure_count (D g h : ℤ) (hg : 0<g) (hh : 0<h) :
 (failures D g h).card=triangular D (h+g) := by
  rw [failure_interval D g h hg hh,Int.card_Icc]
  unfold triangular
  rw [abs_of_nonneg (by omega)]
  congr 1
  omega
theorem connected_eq_sdiff (D g h : ℤ) :
 connected D g h=transitions D g h \ failures D g h := by
  ext x
  by_cases hx : x∈transitions D g h
  · simp [connected,failures,hx]; omega
  · simp [connected,failures,hx]
theorem reflected_count (D g h : ℤ) (hg : 0<g) (hh : 0<h) :
 (connected D g h).card=triangular D (h-g)-triangular D (h+g) := by
  rw [connected_eq_sdiff,Finset.card_sdiff_of_subset,transition_count,failure_count D g h hg hh]
  exact Finset.filter_subset _ _
noncomputable def pairs (D g h : ℤ) : Finset (ℤ×ℤ) :=
 ((Icc 0 D).product (Icc 0 D)).filter (fun p => p.2-p.1=h-g)
noncomputable def activePairs (D g h : ℤ) : Finset (ℤ×ℤ) :=
 (pairs D g h).filter (fun p => p.1<g ∨ D-g<p.2)
theorem pair_image (D g h : ℤ) :
 pairs D g h=(transitions D g h).image (fun x => (x,x+h-g)) := by
  ext p
  rcases p with ⟨x,y⟩
  simp [pairs,transitions,Finset.mem_Icc]
  omega
theorem active_pair_image (D g h : ℤ) :
 activePairs D g h=(connected D g h).image (fun x => (x,x+h-g)) := by
  ext p
  rcases p with ⟨x,y⟩
  simp [activePairs,connected,pair_image]
  constructor
  · rintro ⟨⟨ht,he⟩,hc⟩
    exact ⟨⟨ht,by omega⟩,he⟩
  · rintro ⟨⟨ht,hc⟩,he⟩
    exact ⟨⟨ht,he⟩,by omega⟩
theorem actual_reflected_count (D g h : ℤ) (hg : 0<g) (hh : 0<h) :
 (pairs D g h).card=triangular D (h-g) ∧
 (activePairs D g h).card=triangular D (h-g)-triangular D (h+g) := by
  have hi : Function.Injective (fun x : ℤ => (x,x+h-g)) := fun a b h=>congrArg Prod.fst h
  constructor
  · rw [pair_image,Finset.card_image_of_injective _ hi,transition_count]
  · rw [active_pair_image,Finset.card_image_of_injective _ hi,reflected_count D g h hg hh]
theorem cross_comparable (D E a b c d : ℤ) (hDE : D<E)
    (hab : a<b) (hcd : c<d) :
    (∃ x y : ℤ, a≤x ∧ x<b ∧ c≤y ∧ y<d ∧
      ((y≤x ∧ D-x≤E-y) ∨ (x≤y ∧ E-y≤D-x))) ↔
    (c<b ∨ E-d<D-a) := by
  constructor
  · rintro ⟨x,y,hx1,hx2,hy1,hy2,hcmp⟩
    omega
  · rintro (h|h)
    · exact ⟨b-1,c,by omega,by omega,by omega,by omega,Or.inl ⟨by omega,by omega⟩⟩
    · exact ⟨a,d-1,by omega,by omega,by omega,by omega,Or.inr ⟨by omega,by omega⟩⟩
theorem no_cross_empty (D E a b c d m : ℤ)
    (h1 : b≤m) (h2 : m≤c)
    (h3 : D-a≤E-d) :
    ¬(c<b ∨ E-d<D-a) := by omega
theorem cut_propagation (D E a b c d : ℤ)
    (h1 : b≤c) (h2 : D-a≤E-d)
    (D' E' a' b' c' d' : ℤ)
    (hp : b'≤b) (hq : c≤c') (hp' : D'-a'≤D-a) (hq' : E-d≤E'-d') :
    ¬(c'<b' ∨ E'-d'<D'-a') := by omega
end ReflectedKernel

#print axioms ReflectedKernel.transition_interval
#print axioms ReflectedKernel.transition_count
#print axioms ReflectedKernel.failure_interval
#print axioms ReflectedKernel.failure_count
#print axioms ReflectedKernel.connected_eq_sdiff
#print axioms ReflectedKernel.reflected_count
#print axioms ReflectedKernel.pair_image
#print axioms ReflectedKernel.active_pair_image
#print axioms ReflectedKernel.actual_reflected_count
#print axioms ReflectedKernel.cross_comparable
#print axioms ReflectedKernel.no_cross_empty
#print axioms ReflectedKernel.cut_propagation
