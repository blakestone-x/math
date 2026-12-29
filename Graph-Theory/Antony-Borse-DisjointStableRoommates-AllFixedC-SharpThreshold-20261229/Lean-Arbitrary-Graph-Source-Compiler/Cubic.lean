import Criterion
namespace Roommates
open scoped BigOperators
variable {V : Type*}

def StablePair (G : Instance V 3) (m : Fin 2→V→Option (Fin 3)) : Prop :=
  (∀ h, Stable G (m h)) ∧ ∀ v r, m 0 v=some r → m 1 v=some r → False

def pairCol (m : Fin 2→V→Option (Fin 3)) (v : V) (r : Fin 3) : Fin 3 :=
  if m 0 v=some r then 1 else if m 1 v=some r then 2 else 0

theorem pairCol_selected (G : Instance V 3) (m : Fin 2→V→Option (Fin 3))
    (H : StablePair G m) (v : V) :
    ∃ a b : Fin 3,a≠b ∧ m 0 v=some a ∧ m 1 v=some b ∧ pairCol m v a=1 ∧ pairCol m v b=2 := by
  obtain ⟨a,ha⟩:=stable_perfect G _ (H.1 0) v
  obtain ⟨b,hb⟩:=stable_perfect G _ (H.1 1) v
  have hn : a≠b := fun he=>H.2 v a ha (he ▸ hb)
  refine ⟨a,b,hn,ha,hb,?_,?_⟩
  · simp [pairCol,ha]
  · simp [pairCol,ha,hb,hn]

theorem pairCol_injective (G : Instance V 3) (m : Fin 2→V→Option (Fin 3))
    (H : StablePair G m) (v : V) : Function.Injective (pairCol m v) := by
  obtain ⟨a,b,hn,ha,hb,_,_⟩ := pairCol_selected G m H v
  intro p q he
  fin_cases a <;> fin_cases b <;> fin_cases p <;> fin_cases q <;> simp_all [pairCol]

theorem pairCol_shared (G : Instance V 3) (m : Fin 2→V→Option (Fin 3))
    (H : StablePair G m) : ∀ v r, pairCol m v r=pairCol m (G.nbr v r) r.rev := by
  intro v r
  have E (h : Fin 2) : m h v=some r ↔ m h (G.nbr v r)=some r.rev := by
    constructor
    · exact (H.1 h).1 v r
    · intro hh
      have he:=(H.1 h).1 (G.nbr v r) r.rev hh
      rw [G.back,Fin.rev_rev] at he
      exact he
  unfold pairCol
  simp only [E 0,E 1]

noncomputable def pairColoring (G : Instance V 3) (m : Fin 2→V→Option (Fin 3))
    (H : StablePair G m) : Coloring G :=
  ⟨fun v=>Equiv.ofBijective (pairCol m v) ((Fintype.bijective_iff_injective_and_card _).mpr ⟨pairCol_injective G m H v,rfl⟩),
    pairCol_shared G m H⟩

theorem pairColoring_preserves (G : Instance V 3) (m : Fin 2→V→Option (Fin 3))
    (H : StablePair G m) (v : V) :
    colorMatching (pairColoring G m H) 1 v=m 0 v ∧
    colorMatching (pairColoring G m H) 2 v=m 1 v := by
  obtain ⟨a,b,_,ha,hb,ha',hb'⟩:=pairCol_selected G m H v
  constructor
  · rw [ha]
    change some (((pairColoring G m H).col v).symm 1)=some a
    congr 1
    apply ((pairColoring G m H).col v).injective
    simpa only [Equiv.apply_symm_apply] using ha'.symm
  · rw [hb]
    change some (((pairColoring G m H).col v).symm 2)=some b
    congr 1
    apply ((pairColoring G m H).col v).injective
    simpa only [Equiv.apply_symm_apply] using hb'.symm

def top (G : Instance V 3) (v : V) : V := G.nbr v 0
def middle (G : Instance V 3) (v : V) : V := G.nbr v 1
def bottom (G : Instance V 3) (v : V) : V := G.nbr v 2

def topEquiv (G : Instance V 3) : V≃V :=
  ⟨top G,bottom G,fun v=>by exact G.back v 0,fun v=>by exact G.back v 2⟩

def middleEquiv (G : Instance V 3) : V≃V :=
  ⟨middle G,middle G,fun v=>by exact G.back v 1,fun v=>by exact G.back v 1⟩

def arcSuccessor (G : Instance V 3) : V≃V := (topEquiv G).trans (middleEquiv G)

def indicator (a : Fin 3) : ℕ := if a=0 then 0 else 1

-- Local trichotomy at a literal middle edge: the two unselected bottom
-- colors may coincide only at zero, and then both top colors are nonzero.
theorem middle_local {G : Instance V 3} (C : Coloring G)
    (h1 : Stable G (colorMatching C 1)) (h2 : Stable G (colorMatching C 2)) (v : V) :
    C.col v 2=C.col (middle G v) 0 ∨
    (C.col v 2=0 ∧ C.col (middle G v) 2=0 ∧ C.col (middle G v) 0≠0) := by
  let u:=middle G v
  have hmid : C.col v 1=C.col u 1 := C.shared v 1
  have hv01 : C.col v 0≠C.col v 1 := fun h=>by have hh:=(C.col v).injective h; omega
  have hv02 : C.col v 0≠C.col v 2 := fun h=>by have hh:=(C.col v).injective h; omega
  have hv12 : C.col v 1≠C.col v 2 := fun h=>by have hh:=(C.col v).injective h; omega
  have hu01 : C.col u 0≠C.col u 1 := fun h=>by have hh:=(C.col u).injective h; omega
  have hu02 : C.col u 0≠C.col u 2 := fun h=>by have hh:=(C.col u).injective h; omega
  have hu12 : C.col u 1≠C.col u 2 := fun h=>by have hh:=(C.col u).injective h; omega
  have noSame (h : Fin 3) (hs : Stable G (colorMatching C h)) :
      ¬(C.col v 2=h ∧ C.col u 2=h) := by
    rintro ⟨he,hu⟩
    have hvp : (C.col v).symm h=2 := (Equiv.symm_apply_eq _).2 he.symm
    have hup : (C.col u).symm h=2 := (Equiv.symm_apply_eq _).2 hu.symm
    have hb : Prefers (colorMatching C h) v 1 ∧ Prefers (colorMatching C h) u 1 := by
      constructor
      · exact Or.inr ⟨2,by simp [colorMatching,hvp],by decide⟩
      · exact Or.inr ⟨2,by simp [colorMatching,hup],by decide⟩
    exact (hs.2 v 1) hb
  have hno1:=noSame 1 h1
  have hno2:=noSame 2 h2
  change C.col v 2=C.col u 0 ∨ (C.col v 2=0 ∧ C.col u 2=0 ∧ C.col u 0≠0)
  -- A finite exhaustive check of the five local color values.
  omega

theorem indicator_middle {G : Instance V 3} (C : Coloring G)
    (h1 : Stable G (colorMatching C 1)) (h2 : Stable G (colorMatching C 2)) (v : V) :
    indicator (C.col v 2) ≤ indicator (C.col (middle G v) 0) := by
  rcases middle_local C h1 h2 v with he|⟨h,_,hn⟩
  · rw [he]
  · simp [indicator,h,hn]

theorem indicator_arc {G : Instance V 3} (C : Coloring G)
    (h1 : Stable G (colorMatching C 1)) (h2 : Stable G (colorMatching C 2)) (v : V) :
    indicator (C.col v 0) ≤ indicator (C.col (arcSuccessor G v) 0) := by
  have h:=indicator_middle C h1 h2 (top G v)
  have he : C.col v 0=C.col (top G v) 2 := C.shared v 0
  rw [he]
  exact h

variable [Fintype V]
theorem indicator_arc_eq {G : Instance V 3} (C : Coloring G)
    (h1 : Stable G (colorMatching C 1)) (h2 : Stable G (colorMatching C 2)) (v : V) :
    indicator (C.col v 0)=indicator (C.col (arcSuccessor G v) 0) := by
  have hle := indicator_arc C h1 h2
  apply le_antisymm (hle v)
  by_contra! hn
  have hsum : (∑ x:V,indicator (C.col x 0)) < ∑ x:V,indicator (C.col (arcSuccessor G x) 0) :=
    Finset.sum_lt_sum (fun x _=>hle x) ⟨v,Finset.mem_univ _,hn⟩
  rw [Equiv.sum_comp (arcSuccessor G) (fun x=>indicator (C.col x 0))] at hsum
  omega

theorem middle_transfer {G : Instance V 3} (C : Coloring G)
    (h1 : Stable G (colorMatching C 1)) (h2 : Stable G (colorMatching C 2)) (v : V) :
    C.col v 2=C.col (middle G v) 0 := by
  rcases middle_local C h1 h2 v with he|⟨h,_,hn⟩
  · exact he
  · have he:=indicator_arc_eq C h1 h2 (bottom G v)
    have hb : top G (bottom G v)=v := G.back v 2
    have hcol : C.col (bottom G v) 0=C.col v 2 := (C.shared v 2).symm
    change indicator (C.col (bottom G v) 0)=indicator (C.col (middle G (top G (bottom G v))) 0) at he
    rw [hb,hcol] at he
    simp [indicator,h,hn] at he

theorem cubic_complete_coloring {G : Instance V 3} (C : Coloring G)
    (h1 : Stable G (colorMatching C 1)) (h2 : Stable G (colorMatching C 2)) :
    ∀ h,Stable G (colorMatching C h) := by
  intro h
  refine ⟨color_matching C h,?_⟩
  intro v r hb
  have hh := (blocking_iff C v r h).1 hb
  rw [mem_worse,mem_worse] at hh
  rcases (show r=0 ∨ r=1 ∨ r=2 by omega) with h0|h1r|h2r
  · subst r
    have hn : ((0:Fin 3).rev:Fin 3)=2 := rfl
    rw [hn] at hh
    omega
  · subst r
    have hn : ((1:Fin 3).rev:Fin 3)=1 := rfl
    rw [hn] at hh
    change (1:Fin 3)<(C.col v).symm h ∧ (1:Fin 3)<(C.col (middle G v)).symm h at hh
    have hv : (C.col v).symm h=2 := by omega
    have hu : (C.col (middle G v)).symm h=2 := by omega
    have hv' : C.col v 2=h := (Equiv.symm_apply_eq _).1 hv |>.symm
    have hu' : C.col (middle G v) 2=h := (Equiv.symm_apply_eq _).1 hu |>.symm
    have he := middle_transfer C h1 h2 v
    have hh' : C.col (middle G v) 0=C.col (middle G v) 2 := he.symm.trans (hv'.trans hu'.symm)
    have hf:=(C.col (middle G v)).injective hh'
    omega
  · subst r
    omega

theorem cubic_pair_completion (G : Instance V 3) (m : Fin 2→V→Option (Fin 3))
    (H : StablePair G m) :
    ∃ M : Fin 3→V→Option (Fin 3), DisjointFamily G M ∧ M 1=m 0 ∧ M 2=m 1 := by
  let C:=pairColoring G m H
  have h1 : colorMatching C 1=m 0 := funext (fun v=>(pairColoring_preserves G m H v).1)
  have h2 : colorMatching C 2=m 1 := funext (fun v=>(pairColoring_preserves G m H v).2)
  refine ⟨colorMatching C,⟨cubic_complete_coloring C ?_ ?_,color_disjoint C⟩,h1,h2⟩
  · rw [h1]; exact H.1 0
  · rw [h2]; exact H.1 1

end Roommates
#print axioms Roommates.StablePair
#print axioms Roommates.pairCol
#print axioms Roommates.pairCol_selected
#print axioms Roommates.pairCol_injective
#print axioms Roommates.pairCol_shared
#print axioms Roommates.pairColoring
#print axioms Roommates.pairColoring_preserves
#print axioms Roommates.top
#print axioms Roommates.middle
#print axioms Roommates.bottom
#print axioms Roommates.topEquiv
#print axioms Roommates.middleEquiv
#print axioms Roommates.arcSuccessor
#print axioms Roommates.indicator
#print axioms Roommates.middle_local
#print axioms Roommates.indicator_middle
#print axioms Roommates.indicator_arc
#print axioms Roommates.indicator_arc_eq
#print axioms Roommates.middle_transfer
#print axioms Roommates.cubic_complete_coloring
#print axioms Roommates.cubic_pair_completion
