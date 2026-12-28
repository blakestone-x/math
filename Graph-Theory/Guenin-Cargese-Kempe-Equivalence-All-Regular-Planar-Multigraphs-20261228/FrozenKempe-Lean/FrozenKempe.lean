import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.BigOperators
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Logic.Relation
import Mathlib.Tactic

open Finset
namespace FrozenKempe
set_option linter.unusedSectionVars false

variable {V C : Type*} [DecidableEq V] [DecidableEq C]

/-- A perfect matching projected to a simple underlying vertex graph. -/
structure Matching (V : Type*) where
  mate : V → V
  involutive : Function.Involutive mate
  noFixed : ∀ v, mate v ≠ v

def ClosedPair (f g : Matching V) (S : Set V) : Prop :=
  (∀ v, v ∈ S ↔ f.mate v ∈ S) ∧ (∀ v, v ∈ S ↔ g.mate v ∈ S)

/-- Every alternating component away from common projected edges is the same component. -/
def FrozenPair (f g : Matching V) : Prop :=
  ∀ S : Set V, ClosedPair f g S →
    (∀ v, f.mate v ≠ g.mate v → v ∈ S) ∨
    (∀ v, f.mate v ≠ g.mate v → v ∉ S)

theorem frozen_self (f : Matching V) : FrozenPair f f := by
  intro S hS
  exact Or.inl (fun v h => (h rfl).elim)

theorem frozen_symm {f g : Matching V} (h : FrozenPair f g) : FrozenPair g f := by
  intro S hS
  rcases h S ⟨hS.2,hS.1⟩ with h|h
  · exact Or.inl (fun v hne => h v (Ne.symm hne))
  · exact Or.inr (fun v hne => h v (Ne.symm hne))

theorem matching_ext {f g : Matching V} (h : ∀ v, f.mate v = g.mate v) : f = g := by
  cases f; cases g; congr; exact funext h

/-- Switch two projected colors at vertices of an alternating component.
The closure condition is necessary for a physical Kempe component. -/
noncomputable def Switch (c c' : C → Matching V) : Prop := by
  classical
  exact   ∃ a b : C, a ≠ b ∧ ∃ S : Set V, ClosedPair (c a) (c b) S ∧
    (∀ v, (c' a).mate v = if v∈S then (c b).mate v else (c a).mate v) ∧
    (∀ v, (c' b).mate v = if v∈S then (c a).mate v else (c b).mate v) ∧
    (∀ x, x≠a → x≠b → c' x = c x)

theorem switch_perm {c c' : C → Matching V} (hs : Switch c c')
    (h : ∀ a b, FrozenPair (c a) (c b)) :
    ∃ p : Equiv.Perm C, c' = c ∘ p := by
  classical
  obtain ⟨a,b,hab,S,hS,ha,hb,hrest⟩ := hs
  rcases h a b S hS with hin|hout
  · have ha' : c' a = c b := by
      apply matching_ext
      intro v
      rw [ha]
      by_cases he : (c a).mate v = (c b).mate v
      · simp [he]
      · simp [hin v he]
    have hb' : c' b = c a := by
      apply matching_ext
      intro v
      rw [hb]
      by_cases he : (c a).mate v = (c b).mate v
      · simp [he]
      · simp [hin v he]
    refine ⟨Equiv.swap a b,funext ?_⟩
    intro x
    by_cases hx : x=a
    · subst x; simpa using ha'
    by_cases hx' : x=b
    · subst x; simpa using hb'
    simpa [Equiv.swap_apply_of_ne_of_ne hx hx'] using hrest x hx hx'
  · have ha' : c' a = c a := by
      apply matching_ext
      intro v
      rw [ha]
      by_cases he : (c a).mate v = (c b).mate v
      · simp [he]
      · simp [hout v he]
    have hb' : c' b = c b := by
      apply matching_ext
      intro v
      rw [hb]
      by_cases he : (c a).mate v = (c b).mate v
      · simp [he]
      · simp [hout v he]
    refine ⟨Equiv.refl C,funext ?_⟩
    intro x
    by_cases hx : x=a
    · subst x; simpa using ha'
    by_cases hx' : x=b
    · subst x; simpa using hb'
    exact hrest x hx hx'

/-- Kempe reachability preserves the exact color list modulo global permutation,
provided all initial projected matching pairs are frozen. -/
theorem reachable_perm {c c' : C → Matching V}
    (h : ∀ a b, FrozenPair (c a) (c b)) (hr : Relation.ReflTransGen Switch c c') :
    ∃ p : Equiv.Perm C, c' = c ∘ p := by
  induction hr with
  | refl => exact ⟨Equiv.refl C,rfl⟩
  | @tail x y hr hs ih =>
    obtain ⟨p,hp⟩ := ih
    have hx : ∀ a b, FrozenPair (x a) (x b) := by
      intro a b
      rw [hp]
      exact h (p a) (p b)
    obtain ⟨q,hq⟩ := switch_perm hs hx
    exact ⟨q.trans p,by rw [hq,hp]; rfl⟩

/-- A finite alternating walk from a root spans both matchings;
this is stronger than the one-nontrivial-component condition. -/
def rootIter (f g : Matching V) (v : V) (k : ℕ) : V :=
  ((g.mate ∘ f.mate)^[k]) v

theorem rootIter_mem (f g : Matching V) {S : Set V} (h : ClosedPair f g S)
    (v : V) (k : ℕ) : rootIter f g v k ∈ S ↔ v ∈ S := by
  induction k with
  | zero => rfl
  | succ k ih =>
    unfold rootIter at *
    rw [Function.iterate_succ_apply']
    exact (h.2 _).symm.trans ((h.1 _).symm.trans ih)

theorem spanning_pair_frozen (f g : Matching V) (root : V)
    (hspan : ∀ v, ∃ k : ℕ, v = rootIter f g root k ∨ v = f.mate (rootIter f g root k)) :
    FrozenPair f g := by
  intro S hS
  have hc : ∀ v, v∈S ↔ root∈S := by
    intro v
    obtain ⟨k,h|h⟩ := hspan v
    · rw [h]; exact rootIter_mem f g hS root k
    · rw [h]; exact (hS.1 _).symm.trans (rootIter_mem f g hS root k)
  by_cases h : root∈S
  · exact Or.inl (fun v _ => (hc v).2 h)
  · exact Or.inr (fun v _ hv => h ((hc v).1 hv))

end FrozenKempe

namespace FrozenKempe
open Finset
abbrev Dodec := Fin 20
def F1mate : Dodec → Dodec := ![1,0,3,2,5,4,7,6,18,19,12,13,10,11,16,17,14,15,8,9]
def F1 : Matching Dodec := ⟨F1mate,by change ∀ v : Dodec, F1mate (F1mate v) = v; decide,by decide⟩
def F2mate : Dodec → Dodec := ![9,11,12,13,14,15,16,8,7,0,18,1,2,3,4,5,6,19,10,17]
def F2 : Matching Dodec := ⟨F2mate,by change ∀ v : Dodec, F2mate (F2mate v) = v; decide,by decide⟩
def F3mate : Dodec → Dodec := ![10,2,1,4,3,6,5,17,9,8,0,19,14,15,12,13,18,7,16,11]
def F3 : Matching Dodec := ⟨F3mate,by change ∀ v : Dodec, F3mate (F3mate v) = v; decide,by decide⟩
def H1mate : Dodec → Dodec := ![1,0,3,2,5,4,16,8,7,19,18,13,14,11,12,17,6,15,10,9]
def H1 : Matching Dodec := ⟨H1mate,by change ∀ v : Dodec, H1mate (H1mate v) = v; decide,by decide⟩
def H2mate : Dodec → Dodec := ![10,11,12,13,14,15,7,6,9,8,0,1,2,3,4,5,18,19,16,17]
def H2 : Matching Dodec := ⟨H2mate,by change ∀ v : Dodec, H2mate (H2mate v) = v; decide,by decide⟩
def H3mate : Dodec → Dodec := ![9,2,1,4,3,6,5,17,18,0,12,19,10,15,16,13,14,7,8,11]
def H3 : Matching Dodec := ⟨H3mate,by change ∀ v : Dodec, H3mate (H3mate v) = v; decide,by decide⟩
def baseF : Fin 3 → Matching Dodec := ![F1,F2,F3]
def baseH : Fin 3 → Matching Dodec := ![H1,H2,H3]

theorem F12_span : ∀ v : Dodec, ∃ k : Fin 10,
    v = rootIter F1 F2 0 k.val ∨ v = F1.mate (rootIter F1 F2 0 k.val) := by decide
theorem F13_span : ∀ v : Dodec, ∃ k : Fin 10,
    v = rootIter F1 F3 0 k.val ∨ v = F1.mate (rootIter F1 F3 0 k.val) := by decide
theorem F23_span : ∀ v : Dodec, ∃ k : Fin 10,
    v = rootIter F2 F3 0 k.val ∨ v = F2.mate (rootIter F2 F3 0 k.val) := by decide

theorem F12_frozen : FrozenPair F1 F2 := spanning_pair_frozen _ _ 0
  (fun v => let ⟨k,h⟩ := F12_span v; ⟨k.val,h⟩)
theorem F13_frozen : FrozenPair F1 F3 := spanning_pair_frozen _ _ 0
  (fun v => let ⟨k,h⟩ := F13_span v; ⟨k.val,h⟩)
theorem F23_frozen : FrozenPair F2 F3 := spanning_pair_frozen _ _ 0
  (fun v => let ⟨k,h⟩ := F23_span v; ⟨k.val,h⟩)

theorem baseF_frozen : ∀ a b, FrozenPair (baseF a) (baseF b) := by
  intro a b
  fin_cases a <;> fin_cases b
  · exact frozen_self _
  · exact F12_frozen
  · exact F13_frozen
  · exact frozen_symm F12_frozen
  · exact frozen_self _
  · exact F23_frozen
  · exact frozen_symm F13_frozen
  · exact frozen_symm F23_frozen
  · exact frozen_self _

theorem H1_not_F (i : Fin 3) : H1 ≠ baseF i := by
  fin_cases i
  · intro h; have h' := congrArg (fun x : Matching Dodec => x.mate 12) h; exact (by decide : (14: Dodec) ≠ 10) h'
  · intro h; have h' := congrArg (fun x : Matching Dodec => x.mate 0) h; exact (by decide : (1: Dodec) ≠ 9) h'
  · intro h; have h' := congrArg (fun x : Matching Dodec => x.mate 0) h; exact (by decide : (1: Dodec) ≠ 10) h'

/-- Incident edge multiplicity after forgetting color labels. -/
def multiplicity {C V : Type*} [Fintype C] [DecidableEq V]
    (c : C → Matching V) (v w : V) : ℕ :=
  (Finset.univ.filter (fun i => (c i).mate v = w)).card

theorem base_multiplicity : ∀ v w : Dodec, multiplicity baseF v w = multiplicity baseH v w := by
  decide

/-- Each base triple realizes the same simple cubic graph. -/
def dodecAdj (v w : Dodec) : Bool :=
  if v.val < 10 then
    decide (w.val = (v.val+1)%10 ∨ v.val = (w.val+1)%10 ∧ w.val<10 ∨ w.val = v.val+10)
  else
    decide (w.val = v.val-10 ∨ (w.val≥10 ∧ ((w.val-10) = (v.val-10+2)%10 ∨
      (v.val-10) = (w.val-10+2)%10)))

theorem dodec_exact : ∀ v w, multiplicity baseF v w = if dodecAdj v w then 1 else 0 := by
  decide

abbrev Labels (m s : ℕ) := (Fin m × Fin 3) ⊕ Fin s
def liftF (m s : ℕ) : Labels m s → Matching Dodec
  | Sum.inl (_,i) => baseF i
  | Sum.inr _ => F1
def liftH (m s : ℕ) : Labels m s → Matching Dodec
  | Sum.inl (_,i) => baseH i
  | Sum.inr _ => F1

theorem label_count (m s : ℕ) : Fintype.card (Labels m s) = 3*m+s := by
  simp [Labels,Nat.mul_comm]

theorem liftF_frozen (m s : ℕ) : ∀ a b, FrozenPair (liftF m s a) (liftF m s b) := by
  intro a b
  rcases a with ⟨_,i⟩|j <;> rcases b with ⟨_,k⟩|l
  · exact baseF_frozen i k
  · exact baseF_frozen i 0
  · exact baseF_frozen 0 k
  · exact frozen_self _

theorem lift_inequivalent (m s : ℕ) (hm : 0<m) :
    ¬ Relation.ReflTransGen Switch (liftF m s) (liftH m s) := by
  classical
  intro h
  obtain ⟨p,hp⟩ := reachable_perm (liftF_frozen m s) h
  let x : Labels m s := Sum.inl (⟨0,hm⟩,0)
  have hx := congrFun hp x
  change H1 = liftF m s (p x) at hx
  cases he : p x with
  | inl y => exact H1_not_F y.2 (by simpa [he,liftF] using hx)
  | inr y => exact H1_not_F 0 (by simpa [he,liftF] using hx)

end FrozenKempe

namespace FrozenKempe

theorem multiplicity_lift (m s : ℕ) (F : Fin 3 → Matching Dodec) (v w : Dodec) :
    multiplicity (fun x : Labels m s => match x with
      | Sum.inl (_,i) => F i
      | Sum.inr _ => F1) v w =
      m * multiplicity F v w + (if F1.mate v = w then s else 0) := by
  classical
  unfold multiplicity
  let A : Finset (Fin m × Fin 3) :=
    Finset.univ ×ˢ (Finset.univ.filter (fun i : Fin 3 => (F i).mate v = w))
  let B : Finset (Fin s) :=
    if F1.mate v = w then Finset.univ else ∅
  have h : (Finset.univ.filter (fun x : Labels m s =>
      (match x with | Sum.inl (_,i) => F i | Sum.inr _ => F1).mate v = w)) =
      A.disjSum B := by
    ext x
    cases x <;> by_cases he : F1.mate v = w <;> simp [A,B,he]
  rw [h,Finset.card_disjSum]
  by_cases he : F1.mate v = w <;> simp [A,B,Finset.card_product,he]

theorem same_lift_multigraph (m s : ℕ) (v w : Dodec) :
    multiplicity (liftF m s) v w = multiplicity (liftH m s) v w := by
  rw [show liftF m s = (fun x : Labels m s => match x with
      | Sum.inl (_,i) => baseF i | Sum.inr _ => F1) from rfl,
    show liftH m s = (fun x : Labels m s => match x with
      | Sum.inl (_,i) => baseH i | Sum.inr _ => F1) from rfl,
    multiplicity_lift,multiplicity_lift,base_multiplicity]

theorem exact_lift_multiplicity (m s : ℕ) (v w : Dodec) :
    multiplicity (liftF m s) v w =
      m * (if dodecAdj v w then 1 else 0) + (if F1.mate v = w then s else 0) := by
  rw [show liftF m s = (fun x : Labels m s => match x with
      | Sum.inl (_,i) => baseF i | Sum.inr _ => F1) from rfl,
    multiplicity_lift,dodec_exact]

theorem all_degrees (r : ℕ) (hr : 3≤r) :
    ∃ m s : ℕ, 0<m ∧ s<3 ∧ Fintype.card (Labels m s)=r ∧
      (∀ v w, multiplicity (liftF m s) v w = multiplicity (liftH m s) v w) ∧
      ¬ Relation.ReflTransGen Switch (liftF m s) (liftH m s) := by
  let m := r/3
  let s := r%3
  have hm : 0<m := by dsimp [m]; omega
  refine ⟨m,s,hm,Nat.mod_lt _ (by decide),?_,same_lift_multigraph m s,lift_inequivalent m s hm⟩
  rw [label_count]
  dsimp [m,s]
  omega

end FrozenKempe


namespace FrozenKempe
section Physical
set_option linter.unusedSectionVars false
variable {V E C : Type*} [DecidableEq V] [DecidableEq C]

/-- Physical edge endpoints, not quotiented by parallelism. -/
abbrev Incident (ends : E → V × V) (v : V) (e : E) : Prop :=
  (ends e).1 = v ∨ (ends e).2 = v

def Other (ends : E → V × V) (v : V) (e : E) : V :=
  if (ends e).1 = v then (ends e).2 else (ends e).1

/-- A physical coloring is proper with one incident edge of every color at every vertex. -/
def ProperRegular (ends : E → V×V) (color : E→C) : Prop :=
  ∀ v a, ∃! e, Incident ends v e ∧ color e = a

noncomputable def edgeAt (ends : E → V×V) (color : E→C)
    (h : ProperRegular ends color) (v : V) (a : C) : E := Classical.choose (h v a).exists

theorem edgeAt_spec {ends : E → V×V} {color : E→C}
    (h : ProperRegular ends color) (v : V) (a : C) :
    Incident ends v (edgeAt ends color h v a) ∧ color (edgeAt ends color h v a)=a :=
  Classical.choose_spec (h v a).exists

theorem edgeAt_unique {ends : E → V×V} {color : E→C}
    (h : ProperRegular ends color) {v : V} {a : C} {e : E}
    (he : Incident ends v e) (ha : color e=a) : edgeAt ends color h v a=e := by
  obtain ⟨x,hx,huniq⟩ := h v a
  exact (huniq _ (edgeAt_spec h v a)).trans (huniq _ ⟨he,ha⟩).symm

theorem other_incident (ends : E → V×V) {v : V} {e : E}
    (he : Incident ends v e) : Incident ends (Other ends v e) e := by
  unfold Other Incident at *
  split <;> simp_all

theorem other_involution (ends : E → V×V) {v : V} {e : E}
    (he : Incident ends v e) : Other ends (Other ends v e) e = v := by
  unfold Other Incident at *
  split <;> split <;> simp_all

theorem other_ne (ends : E → V×V) (hloop : ∀ e, (ends e).1 ≠ (ends e).2)
    {v : V} {e : E} (_he : Incident ends v e) : Other ends v e ≠ v := by
  unfold Other Incident at *
  split <;> simp_all
  exact fun h => hloop e (by aesop)

noncomputable def projected (ends : E→V×V) (color : E→C)
    (hloop : ∀ e, (ends e).1 ≠ (ends e).2) (h : ProperRegular ends color) (a : C) :
    Matching V where
  mate v := Other ends v (edgeAt ends color h v a)
  involutive := by
    intro v
    let e := edgeAt ends color h v a
    have he := edgeAt_spec h v a
    have he' : edgeAt ends color h (Other ends v e) a=e :=
      edgeAt_unique h (other_incident ends he.1) he.2
    change Other ends (Other ends v e) (edgeAt ends color h (Other ends v e) a)=v
    rw [he']
    exact other_involution ends he.1
  noFixed v := other_ne ends hloop (edgeAt_spec h v a).1

/-- Physical Kempe component: both selected colors at each included vertex,
and neither elsewhere. Any alternating cycle, including a parallel two-cycle,
satisfies this condition. We allow arbitrary unions of such components,
which strengthens the frozen conclusion. -/
def PhysicalSwitch (ends : E→V×V) (color color' : E→C)
    (h : ProperRegular ends color) : Prop := by
  classical
  exact ∃ a b : C, a≠b ∧ ∃ U : Set E,
    (∀ v, edgeAt ends color h v a∈U ↔ edgeAt ends color h v b∈U) ∧
    (∀ e∈U,color e=a ∨ color e=b) ∧
    (∀ e, color' e = if e∈U then Equiv.swap a b (color e) else color e)

theorem physical_switch_projects {ends : E→V×V} {color color' : E→C}
    (hloop : ∀ e, (ends e).1 ≠ (ends e).2)
    (h : ProperRegular ends color) (h' : ProperRegular ends color')
    (hs : PhysicalSwitch ends color color' h) :
    Switch (projected ends color hloop h) (projected ends color' hloop h') := by
  classical
  obtain ⟨a,b,hab,U,hpair,hU,hswap⟩ := hs
  let S : Set V := {v | edgeAt ends color h v a∈U}
  have hstay (v : V) (x : C) :
      edgeAt ends color h ((projected ends color hloop h x).mate v) x =
      edgeAt ends color h v x := by
    exact edgeAt_unique h (other_incident ends (edgeAt_spec h v x).1) (edgeAt_spec h v x).2
  refine ⟨a,b,hab,S,⟨?_,?_⟩,?_,?_,?_⟩
  · intro v
    change edgeAt ends color h v a∈U ↔
      edgeAt ends color h ((projected ends color hloop h a).mate v) a∈U
    rw [hstay]
  · intro v
    change edgeAt ends color h v a∈U ↔
      edgeAt ends color h ((projected ends color hloop h b).mate v) a∈U
    rw [hpair v,hpair ((projected ends color hloop h b).mate v),hstay]
  · intro v
    by_cases hv : v∈S
    · have he : edgeAt ends color h v b∈U := (hpair v).1 hv
      have he' : edgeAt ends color' h' v a = edgeAt ends color h v b := by
        apply edgeAt_unique h' (edgeAt_spec h v b).1
        rw [hswap,if_pos he,(edgeAt_spec h v b).2]
        simp
      simp only [if_pos hv,projected,he']
    · have he : edgeAt ends color h v a∉U := hv
      have he' : edgeAt ends color' h' v a = edgeAt ends color h v a := by
        apply edgeAt_unique h' (edgeAt_spec h v a).1
        rw [hswap,if_neg he,(edgeAt_spec h v a).2]
      simp only [if_neg hv,projected,he']
  · intro v
    by_cases hv : v∈S
    · have he : edgeAt ends color h v a∈U := hv
      have he' : edgeAt ends color' h' v b = edgeAt ends color h v a := by
        apply edgeAt_unique h' (edgeAt_spec h v a).1
        rw [hswap,if_pos he,(edgeAt_spec h v a).2]
        simp
      simp only [if_pos hv,projected,he']
    · have he : edgeAt ends color h v b∉U := fun hh => hv ((hpair v).2 hh)
      have he' : edgeAt ends color' h' v b = edgeAt ends color h v b := by
        apply edgeAt_unique h' (edgeAt_spec h v b).1
        rw [hswap,if_neg he,(edgeAt_spec h v b).2]
      simp only [if_neg hv,projected,he']
  · intro x hxa hxb
    apply matching_ext
    intro v
    have he : edgeAt ends color h v x∉U := by
      intro hh
      rcases hU _ hh with hh|hh
      · exact hxa ((edgeAt_spec h v x).2.symm.trans hh)
      · exact hxb ((edgeAt_spec h v x).2.symm.trans hh)
    have he' : edgeAt ends color' h' v x = edgeAt ends color h v x := by
      apply edgeAt_unique h' (edgeAt_spec h v x).1
      rw [hswap,if_neg he,(edgeAt_spec h v x).2]
    simp only [projected,he']

end Physical
end FrozenKempe


namespace FrozenKempe
section Canonical
variable {V C : Type*} [LinearOrder V] [DecidableEq C] [Fintype C]
set_option linter.unusedSectionVars false

abbrev EdgeFiber (c : C→Matching V) (vw : V×V) :=
  {i : C // vw.1 < vw.2 ∧ (c i).mate vw.1 = vw.2}

abbrev CanonicalEdge (c : C→Matching V) := (vw : V×V) × EdgeFiber c vw

def canonicalEnds (c : C→Matching V) : CanonicalEdge c → V×V := Sigma.fst
def canonicalColor (c : C→Matching V) : CanonicalEdge c → C := fun e => e.2.val

theorem canonical_loopless (c : C→Matching V) (e : CanonicalEdge c) :
    (canonicalEnds c e).1 ≠ (canonicalEnds c e).2 := ne_of_lt e.2.property.1

def canonicalEdgeAt (c : C→Matching V) (v : V) (a : C) : CanonicalEdge c :=
  if h : v < (c a).mate v then
    ⟨(v,(c a).mate v),⟨a,h,rfl⟩⟩
  else
    ⟨((c a).mate v,v),⟨a,lt_of_le_of_ne (le_of_not_gt h) ((c a).noFixed v),
      (c a).involutive v⟩⟩

theorem canonical_at_spec (c : C→Matching V) (v : V) (a : C) :
    Incident (canonicalEnds c) v (canonicalEdgeAt c v a) ∧
      canonicalColor c (canonicalEdgeAt c v a)=a ∧
      Other (canonicalEnds c) v (canonicalEdgeAt c v a)=(c a).mate v := by
  unfold canonicalEdgeAt
  split
  · simp [Incident,canonicalEnds,canonicalColor,Other]
  · simp [Incident,canonicalEnds,canonicalColor,Other,(c a).noFixed v]

theorem canonical_unique (c : C→Matching V) (v : V) (a : C) (e : CanonicalEdge c)
    (h : Incident (canonicalEnds c) v e ∧ canonicalColor c e=a) :
    e = canonicalEdgeAt c v a := by
  rcases e with ⟨⟨x,y⟩,⟨i,hxy,hm⟩⟩
  change (x=v ∨ y=v) ∧ i=a at h
  obtain ⟨hh,hia⟩ := h
  subst i
  change (c a).mate x = y at hm
  change x<y at hxy
  rcases hh with rfl|rfl
  · subst y
    simp [canonicalEdgeAt,hxy]
  · have hi : (c a).mate y = x := by rw [← hm]; exact (c a).involutive x
    subst x
    simp [canonicalEdgeAt,not_lt_of_ge hxy.le]

theorem canonical_proper (c : C→Matching V) :
    ProperRegular (canonicalEnds c) (canonicalColor c) := by
  intro v a
  have h := canonical_at_spec c v a
  exact ⟨canonicalEdgeAt c v a,⟨h.1,h.2.1⟩,fun e he => canonical_unique c v a e he⟩

theorem canonical_projected (c : C→Matching V) :
    projected (canonicalEnds c) (canonicalColor c) (canonical_loopless c)
      (canonical_proper c) = c := by
  funext a
  apply matching_ext
  intro v
  have he := canonical_at_spec c v a
  change Other (canonicalEnds c) v (edgeAt _ _ (canonical_proper c) v a) = (c a).mate v
  rw [edgeAt_unique (canonical_proper c) he.1 he.2.1]
  exact he.2.2

theorem fiber_card (c : C→Matching V) (vw : V×V) :
    Fintype.card (EdgeFiber c vw) =
    if vw.1 < vw.2 then multiplicity c vw.1 vw.2 else 0 := by
  classical
  change Fintype.card {i : C // vw.1 < vw.2 ∧ (c i).mate vw.1 = vw.2} = _
  rw [Fintype.card_subtype]
  by_cases h : vw.1 < vw.2 <;> simp [h,multiplicity]

noncomputable def edgeBijection {c d : C→Matching V}
    (h : ∀ v w, multiplicity c v w = multiplicity d v w) :
    CanonicalEdge c ≃ CanonicalEdge d :=
  Equiv.sigmaCongrRight (fun vw => Fintype.equivOfCardEq (by rw [fiber_card,fiber_card,h]))

theorem edgeBijection_ends {c d : C→Matching V}
    (h : ∀ v w, multiplicity c v w = multiplicity d v w) (e : CanonicalEdge c) :
    canonicalEnds d (edgeBijection h e) = canonicalEnds c e := rfl

noncomputable def transportedColor {c d : C→Matching V}
    (h : ∀ v w, multiplicity c v w = multiplicity d v w) : CanonicalEdge c→C :=
  canonicalColor d ∘ edgeBijection h

theorem transported_proper {c d : C→Matching V}
    (h : ∀ v w, multiplicity c v w = multiplicity d v w) :
    ProperRegular (canonicalEnds c) (transportedColor h) := by
  intro v a
  let e := (edgeBijection h).symm (canonicalEdgeAt d v a)
  have he : edgeBijection h e = canonicalEdgeAt d v a := Equiv.apply_symm_apply _ _
  have he' := canonical_at_spec d v a
  refine ⟨e,⟨?_,?_⟩,?_⟩
  · unfold Incident at *
    rw [← edgeBijection_ends h e,he]
    exact he'.1
  · exact congrArg (canonicalColor d) he |>.trans he'.2.1
  · intro x hx
    apply (edgeBijection h).injective
    rw [he]
    exact canonical_unique d v a _ ⟨by unfold Incident; rw [edgeBijection_ends]; exact hx.1,hx.2⟩

theorem transported_projected {c d : C→Matching V}
    (h : ∀ v w, multiplicity c v w = multiplicity d v w) :
    projected (canonicalEnds c) (transportedColor h) (canonical_loopless c)
      (transported_proper h) = d := by
  funext a
  apply matching_ext
  intro v
  let e := (edgeBijection h).symm (canonicalEdgeAt d v a)
  have he : edgeBijection h e = canonicalEdgeAt d v a := Equiv.apply_symm_apply _ _
  have hs := canonical_at_spec d v a
  have hh : Incident (canonicalEnds c) v e := by
    unfold Incident at *
    rw [←edgeBijection_ends h e,he]
    exact hs.1
  have hc : transportedColor h e=a := (congrArg (canonicalColor d) he).trans hs.2.1
  change Other (canonicalEnds c) v (edgeAt _ _ (transported_proper h) v a)=(d a).mate v
  rw [edgeAt_unique (transported_proper h) hh hc]
  have hends := edgeBijection_ends h e
  rw [he] at hends
  unfold Other
  rw [← hends]
  exact hs.2.2

end Canonical
end FrozenKempe


namespace FrozenKempe
section FullPhysical
variable {V E C : Type*} [DecidableEq V] [DecidableEq C]
set_option linter.unusedSectionVars false

abbrev ProperColoring (ends : E→V×V) := {c : E→C // ProperRegular ends c}

def PhysicalStep (ends : E→V×V) (c d : ProperColoring (C:=C) ends) : Prop :=
  PhysicalSwitch ends c.val d.val c.property

theorem physical_reachable_projects {ends : E→V×V}
    (hloop : ∀ e, (ends e).1 ≠ (ends e).2) {c d : ProperColoring (C:=C) ends}
    (h : Relation.ReflTransGen (PhysicalStep ends) c d) :
    Relation.ReflTransGen Switch (projected ends c.val hloop c.property)
      (projected ends d.val hloop d.property) := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | tail hstep hlast ih =>
    exact Relation.ReflTransGen.tail ih (physical_switch_projects hloop _ _ hlast)

end FullPhysical

theorem all_degrees_physical (r : ℕ) (hr : 3≤r) :
    ∃ m s : ℕ, 0<m ∧ s<3 ∧ Fintype.card (Labels m s)=r ∧
      ∃ c d : ProperColoring (C:=Labels m s) (canonicalEnds (liftF m s)),
        ¬ Relation.ReflTransGen (PhysicalStep (canonicalEnds (liftF m s))) c d := by
  obtain ⟨m,s,hm,hs,hcard,hM,hneq⟩ := all_degrees r hr
  refine ⟨m,s,hm,hs,hcard,⟨canonicalColor _,canonical_proper _⟩,
    ⟨transportedColor hM,transported_proper hM⟩,?_⟩
  intro h
  have h' := physical_reachable_projects (canonical_loopless (liftF m s)) h
  change Relation.ReflTransGen Switch (projected _ _ _ (canonical_proper _))
    (projected _ _ _ (transported_proper hM)) at h'
  rw [canonical_projected,transported_projected] at h'
  exact hneq h'

end FrozenKempe

namespace FrozenKempe

noncomputable def incidentEquivColors {V E C : Type*} [DecidableEq V] [DecidableEq C] {ends : E→V×V} {color : E→C}
    (h : ProperRegular ends color) (v : V) : {e : E // Incident ends v e} ≃ C where
  toFun e := color e.val
  invFun a := ⟨edgeAt ends color h v a,(edgeAt_spec h v a).1⟩
  left_inv e := Subtype.ext (edgeAt_unique h e.property rfl)
  right_inv a := (edgeAt_spec h v a).2

theorem actual_degree {V E C : Type*} [Fintype E] [Fintype C] [DecidableEq V] [DecidableEq C]
    {ends : E→V×V} {color : E→C} (h : ProperRegular ends color) (v : V) :
    Fintype.card {e : E // Incident ends v e} = Fintype.card C := by
  exact Fintype.card_congr (incidentEquivColors h v)

end FrozenKempe

namespace FrozenKempe

theorem all_degrees_physical_regular (r : ℕ) (hr : 3≤r) :
    ∃ m s : ℕ, 0<m ∧ s<3 ∧ Fintype.card (Labels m s)=r ∧
      ∃ c d : ProperColoring (C:=Labels m s) (canonicalEnds (liftF m s)),
        (∀ v : Dodec, Fintype.card {e : CanonicalEdge (liftF m s) //
          Incident (canonicalEnds (liftF m s)) v e}=r) ∧
        ¬ Relation.ReflTransGen (PhysicalStep (canonicalEnds (liftF m s))) c d := by
  obtain ⟨m,s,hm,hs,hcard,c,d,hne⟩ := all_degrees_physical r hr
  refine ⟨m,s,hm,hs,hcard,c,d,?_,hne⟩
  intro v
  rw [actual_degree c.property,hcard]

end FrozenKempe

#print axioms FrozenKempe.frozen_self
#print axioms FrozenKempe.frozen_symm
#print axioms FrozenKempe.matching_ext
#print axioms FrozenKempe.switch_perm
#print axioms FrozenKempe.reachable_perm
#print axioms FrozenKempe.rootIter_mem
#print axioms FrozenKempe.spanning_pair_frozen
#print axioms FrozenKempe.F12_span
#print axioms FrozenKempe.F13_span
#print axioms FrozenKempe.F23_span
#print axioms FrozenKempe.F12_frozen
#print axioms FrozenKempe.F13_frozen
#print axioms FrozenKempe.F23_frozen
#print axioms FrozenKempe.baseF_frozen
#print axioms FrozenKempe.H1_not_F
#print axioms FrozenKempe.base_multiplicity
#print axioms FrozenKempe.dodec_exact
#print axioms FrozenKempe.label_count
#print axioms FrozenKempe.liftF_frozen
#print axioms FrozenKempe.lift_inequivalent
#print axioms FrozenKempe.multiplicity_lift
#print axioms FrozenKempe.same_lift_multigraph
#print axioms FrozenKempe.exact_lift_multiplicity
#print axioms FrozenKempe.all_degrees
#print axioms FrozenKempe.edgeAt_spec
#print axioms FrozenKempe.edgeAt_unique
#print axioms FrozenKempe.other_incident
#print axioms FrozenKempe.other_involution
#print axioms FrozenKempe.other_ne
#print axioms FrozenKempe.physical_switch_projects
#print axioms FrozenKempe.canonical_loopless
#print axioms FrozenKempe.canonical_at_spec
#print axioms FrozenKempe.canonical_unique
#print axioms FrozenKempe.canonical_proper
#print axioms FrozenKempe.canonical_projected
#print axioms FrozenKempe.fiber_card
#print axioms FrozenKempe.edgeBijection_ends
#print axioms FrozenKempe.transported_proper
#print axioms FrozenKempe.transported_projected
#print axioms FrozenKempe.physical_reachable_projects
#print axioms FrozenKempe.all_degrees_physical
#print axioms FrozenKempe.actual_degree
#print axioms FrozenKempe.all_degrees_physical_regular
