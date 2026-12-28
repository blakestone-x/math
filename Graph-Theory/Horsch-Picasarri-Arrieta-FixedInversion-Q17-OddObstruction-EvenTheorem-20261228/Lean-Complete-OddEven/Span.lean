import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic

namespace FixedInversion
open Finset
open scoped BigOperators
variable {V : Type*} [Fintype V] [LinearOrder V]

abbrev Edge (V : Type*) [LinearOrder V] := {q : V × V // q.1 < q.2}
abbrev Flip (V : Type*) [LinearOrder V] := Edge V → ZMod 2

def delta (a x : V) : ZMod 2 := if a=x then 1 else 0
def ind (S : Finset V) (x : V) : ZMod 2 := if x∈S then 1 else 0

def unit (a b : V) : Flip V := fun e =>
  delta a e.val.1 * delta b e.val.2 + delta b e.val.1 * delta a e.val.2

def basisUnit (e : Edge V) : Flip V := fun f => if e=f then 1 else 0

def clique (S : Finset V) : Flip V := fun e => ind S e.val.1 * ind S e.val.2

def pspan (p : ℕ) : Submodule (ZMod 2) (Flip V) :=
  Submodule.span (ZMod 2) {v | ∃ S : Finset V, S.card=p ∧ v=clique S}

omit [Fintype V] in
theorem clique_mem (p : ℕ) (S : Finset V) (hS : S.card=p) : clique S ∈ pspan p :=
  Submodule.subset_span ⟨S,hS,rfl⟩

omit [Fintype V] in
theorem ind_insert (S : Finset V) (a x : V) (h : a∉S) :
    ind (insert a S) x = ind S x + delta a x := by
  by_cases hx : a=x
  · subst x; simp [ind,delta,h]
  · simp [ind,delta,Ne.symm hx,hx]

omit [Fintype V] in
theorem unit_symm (a b : V) : unit a b = unit b a := by
  funext e; simp [unit,add_comm]

omit [Fintype V] in
theorem delta_diagonal_zero {x y : V} (h : x≠y) (a : V) :
    delta a x * delta a y=0 := by
  by_cases hx : a=x <;> by_cases hy : a=y <;> simp_all [delta]

omit [Fintype V] in
theorem four_identity (S : Finset V) (a b c d : V)
    (ha : a∉S) (hb : b∉S) (hc : c∉S) (hd : d∉S)
    (hac : a≠c) (had : a≠d) (hbc : b≠c) (hbd : b≠d) :
    clique (insert a (insert c S)) + clique (insert a (insert d S)) +
      clique (insert b (insert c S)) + clique (insert b (insert d S)) =
    unit a c+unit a d+unit b c+unit b d := by
  funext e
  simp only [Pi.add_apply,clique,unit]
  have hac' : a ∉ insert c S := by simp [hac,ha]
  have had' : a ∉ insert d S := by simp [had,ha]
  have hbc' : b ∉ insert c S := by simp [hbc,hb]
  have hbd' : b ∉ insert d S := by simp [hbd,hb]
  simp_rw [ind_insert _ a _ hac',ind_insert _ a _ had',
    ind_insert _ b _ hbc',ind_insert _ b _ hbd',
    ind_insert _ c _ hc,ind_insert _ d _ hd]
  ring_nf
  simp only [show (2 : ZMod 2)=0 by decide, show (4 : ZMod 2)=0 by decide, mul_zero,zero_add,add_zero]

theorem subset_card_available (p : ℕ) (B : Finset V) (h : p ≤ Fintype.card V-B.card) :
    ∃ S : Finset V, S ⊆ Bᶜ ∧ S.card=p := by
  apply exists_subset_card_eq
  rwa [card_compl]

theorem four_mem (p : ℕ) (hp : 4 ≤ p) (hn : p+2 ≤ Fintype.card V)
    (a b c d : V) (hab : a≠b) (hac : a≠c) (had : a≠d) (hbc : b≠c) (hbd : b≠d) (hcd : c≠d) :
    unit a c+unit a d+unit b c+unit b d ∈ pspan p := by
  classical
  let B : Finset V := {a,b,c,d}
  have hB : B.card=4 := by simp [B,hab,hac,had,hbc,hbd,hcd]
  obtain ⟨S,hsub,hS⟩ := subset_card_available (p-2) B (by rw [hB]; omega)
  have ha : a∉S := fun h => (mem_compl.mp (hsub h)) (by simp [B])
  have hb : b∉S := fun h => (mem_compl.mp (hsub h)) (by simp [B])
  have hc : c∉S := fun h => (mem_compl.mp (hsub h)) (by simp [B])
  have hd : d∉S := fun h => (mem_compl.mp (hsub h)) (by simp [B])
  have h1 := clique_mem p (insert a (insert c S)) (by rw [card_insert_of_notMem (by simp [hac,ha]),card_insert_of_notMem hc,hS]; omega)
  have h2 := clique_mem p (insert a (insert d S)) (by rw [card_insert_of_notMem (by simp [had,ha]),card_insert_of_notMem hd,hS]; omega)
  have h3 := clique_mem p (insert b (insert c S)) (by rw [card_insert_of_notMem (by simp [hbc,hb]),card_insert_of_notMem hc,hS]; omega)
  have h4 := clique_mem p (insert b (insert d S)) (by rw [card_insert_of_notMem (by simp [hbd,hb]),card_insert_of_notMem hd,hS]; omega)
  rw [←four_identity S a b c d ha hb hc hd hac had hbc hbd]
  exact Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _ h1 h2) h3) h4

omit [Fintype V] in
theorem ind_sum (S : Finset V) (x : V) : ∑ a ∈ S, delta a x = ind S x := by
  simp [delta,ind]

omit [Fintype V] in
theorem star_identity (T : Finset V) (b c : V) (hb : b∉T) (hc : c∉T) :
    clique (insert b T)+clique (insert c T) = ∑ a ∈ T, (unit b a+unit c a) := by
  funext e
  have he : e.val.1 ≠ e.val.2 := ne_of_lt e.property
  simp only [Pi.add_apply,clique,sum_apply,unit]
  simp_rw [ind_insert _ b _ hb,ind_insert _ c _ hc]
  simp_rw [sum_add_distrib,←mul_sum,←sum_mul,ind_sum]
  have hb0 := delta_diagonal_zero he b
  have hc0 := delta_diagonal_zero he c
  linear_combination (norm := ring_nf) hb0+hc0
  rw [show (2 : ZMod 2)=0 by decide, mul_zero]

omit [Fintype V] in
theorem pair_identity (a b c : V) (T : Finset V) (ha : a∈T) (he : (T.erase a).card%2=0) :
    (∑ y ∈ T, (unit b y+unit c y)) +
     ∑ y ∈ T.erase a, (unit b a+unit b y+unit c a+unit c y) =
    unit b a+unit c a := by
  funext e
  have hsum := sum_erase_add T (fun y => unit b y e+unit c y e) ha
  simp only [Pi.add_apply,sum_apply]
  rw [←hsum]
  have hconst : ∑ _y ∈ T.erase a, (unit b a e+unit c a e) = 0 := by
    rw [sum_const]
    have hc : ((T.erase a).card : ZMod 2) = 0 := by
      apply (ZMod.natCast_eq_zero_iff _ _).mpr
      omega
    rw [nsmul_eq_mul,hc,zero_mul]
  have hsum' : ∑ y ∈ T.erase a, (unit b a e+unit b y e+unit c a e+unit c y e) =
      ∑ y ∈ T.erase a, ((unit b a e+unit c a e)+(unit b y e+unit c y e)) := by
    apply sum_congr rfl
    intro y _; ring
  rw [hsum']
  have hs : (∑ y ∈ T.erase a, ((unit b a e+unit c a e)+(unit b y e+unit c y e))) =
      (∑ _y ∈ T.erase a, (unit b a e+unit c a e)) + ∑ y ∈ T.erase a, (unit b y e+unit c y e) :=
    sum_add_distrib
  rw [hs,hconst,zero_add]
  ring_nf
  simp only [show (2 : ZMod 2)=0 by decide,mul_zero,zero_add]

theorem incident_pair_mem (p : ℕ) (hp : 4≤p) (hpe : p%2=0) (hn : p+2≤Fintype.card V)
    (a b c : V) (hab : a≠b) (hac : a≠c) (hbc : b≠c) :
    unit b a+unit c a ∈ pspan p := by
  classical
  let B : Finset V := {a,b,c}
  have hB : B.card=3 := by simp [B,hab,hac,hbc]
  obtain ⟨S,hsub,hS⟩ := subset_card_available (p-2) B (by rw [hB]; omega)
  have ha : a∉S := fun h => (mem_compl.mp (hsub h)) (by simp [B])
  have hb : b∉S := fun h => (mem_compl.mp (hsub h)) (by simp [B])
  have hc : c∉S := fun h => (mem_compl.mp (hsub h)) (by simp [B])
  let T := insert a S
  have hTa : a∈T := by simp [T]
  have hTb : b∉T := by simp [T,Ne.symm hab,hb]
  have hTc : c∉T := by simp [T,Ne.symm hac,hc]
  have hT : T.card=p-1 := by rw [show T=insert a S from rfl,card_insert_of_notMem ha,hS]; omega
  have h1 := clique_mem p (insert b T) (by rw [card_insert_of_notMem hTb,hT]; omega)
  have h2 := clique_mem p (insert c T) (by rw [card_insert_of_notMem hTc,hT]; omega)
  have hstar : ∑ y ∈ T, (unit b y+unit c y) ∈ pspan p := by
    rw [←star_identity T b c hTb hTc]
    exact Submodule.add_mem _ h1 h2
  have hfour : ∑ y ∈ T.erase a, (unit b a+unit b y+unit c a+unit c y) ∈ pspan p := by
    apply Submodule.sum_mem
    intro y hy
    have hyT := (mem_erase.mp hy).2
    have hya := (mem_erase.mp hy).1
    exact four_mem p hp hn b c a y hbc (Ne.symm hab)
      (fun hh => hTb (hh ▸ hyT)) (Ne.symm hac) (fun hh => hTc (hh ▸ hyT)) (Ne.symm hya)
  have he : (T.erase a).card%2=0 := by rw [card_erase_of_mem hTa,hT]; omega
  rw [←pair_identity a b c T hTa he]
  exact Submodule.add_mem _ hstar hfour

omit [Fintype V] in
theorem unit_basis (e : Edge V) : unit e.val.1 e.val.2 = basisUnit e := by
  funext f
  have he : e.val.1 ≠ e.val.2 := ne_of_lt e.property
  have hf : f.val.1 ≠ f.val.2 := ne_of_lt f.property
  by_cases h : e=f
  · subst f
    simp [unit,basisUnit,delta,he,Ne.symm he]
  · have hno : ¬(e.val.1=f.val.1 ∧ e.val.2=f.val.2) := fun hh => h (Subtype.ext (Prod.ext hh.1 hh.2))
    have hcross : ¬(e.val.2=f.val.1 ∧ e.val.1=f.val.2) := by
      intro hh
      have h1 := e.property
      have h2 := f.property
      rw [hh.1,hh.2] at h1
      exact (lt_asymm h1 h2)
    by_cases h1 : e.val.1=f.val.1 <;> by_cases h2 : e.val.2=f.val.2 <;>
      by_cases h3 : e.val.2=f.val.1 <;> by_cases h4 : e.val.1=f.val.2 <;>
      simp_all [unit,basisUnit,delta]

omit [Fintype V] in
theorem pair_clique (a b : V) (h : a ≠ b) :
    clique ({a,b} : Finset V) = unit a b := by
  funext e
  have he : e.val.1 ≠ e.val.2 := ne_of_lt e.property
  simp only [clique,unit]
  have h1 : ind ({a,b} : Finset V) e.val.1 = delta a e.val.1 + delta b e.val.1 := by
    rw [ind_insert _ a _ (by simp [h])]
    simp [ind,delta,add_comm,eq_comm]
  have h2 : ind ({a,b} : Finset V) e.val.2 = delta a e.val.2 + delta b e.val.2 := by
    rw [ind_insert _ a _ (by simp [h])]
    simp [ind,delta,add_comm,eq_comm]
  rw [h1,h2]
  linear_combination delta_diagonal_zero he a + delta_diagonal_zero he b

theorem any_pair_mem (p : ℕ) (hp : 4 ≤ p) (hpe : p%2=0) (hn : p+2 ≤ Fintype.card V)
    (a b c d : V) (hab : a ≠ b) (hcd : c ≠ d) :
    unit a b+unit c d ∈ pspan p := by
  classical
  have hcancel (x y : V) : unit x y+unit x y = (0 : Flip V) := by
    funext e
    simp only [Pi.add_apply,Pi.zero_apply]
    rw [←two_mul,show (2:ZMod 2)=0 by decide,zero_mul]
  by_cases hac : a=c
  · subst c
    by_cases hbd : b=d
    · subst d; rw [hcancel]; exact Submodule.zero_mem _
    · rw [unit_symm a b,unit_symm a d]
      exact incident_pair_mem p hp hpe hn a b d hab (by exact Ne.symm (by intro h; exact hcd h.symm)) hbd
  · by_cases had : a=d
    · subst d
      rw [unit_symm c a]
      by_cases hbc : b=c
      · subst c; rw [hcancel]; exact Submodule.zero_mem _
      · rw [unit_symm a b,unit_symm a c]
        exact incident_pair_mem p hp hpe hn a b c hab (Ne.symm hcd) hbc
    · by_cases hbc : b=c
      · subst c
        rw [unit_symm b d]
        by_cases had' : a=d
        · contradiction
        · exact incident_pair_mem p hp hpe hn b a d (Ne.symm hab) hcd had'
      · by_cases hbd : b=d
        · subst d
          exact incident_pair_mem p hp hpe hn b a c (Ne.symm hab) (Ne.symm hcd) hac
        · have h1 : unit a b+unit a c ∈ pspan p := by
            rw [unit_symm a b,unit_symm a c]
            exact incident_pair_mem p hp hpe hn a b c hab hac hbc
          have h2 : unit a c+unit c d ∈ pspan p := by
            rw [unit_symm c d]
            exact incident_pair_mem p hp hpe hn c a d (Ne.symm hac) hcd had
          have hh := Submodule.add_mem _ h1 h2
          have he : (unit a b+unit a c)+(unit a c+unit c d) = unit a b+unit c d := by
            rw [add_assoc,←add_assoc (unit a c),hcancel,zero_add]
          rwa [he] at hh

theorem basis_pair_mem (p : ℕ) (hp : 2≤p) (hpe : p%2=0) (hn : p+2≤Fintype.card V)
    (e f : Edge V) : basisUnit e+basisUnit f ∈ pspan p := by
  by_cases h : p=2
  · subst p
    rw [←unit_basis e,←unit_basis f,←pair_clique _ _ (ne_of_lt e.property),←pair_clique _ _ (ne_of_lt f.property)]
    exact Submodule.add_mem _ (clique_mem 2 _ (by simp [ne_of_lt e.property]))
      (clique_mem 2 _ (by simp [ne_of_lt f.property]))
  · rw [←unit_basis e,←unit_basis f]
    exact any_pair_mem p (by omega) hpe hn _ _ _ _ (ne_of_lt e.property) (ne_of_lt f.property)

theorem even_span (p : ℕ) (hp : 2≤p) (hpe : p%2=0) (hn : p+2≤Fintype.card V)
    (f : Flip V) (hf : ∑ e, f e = 0) : f ∈ pspan p := by
  classical
  have hV : Nontrivial V := Fintype.one_lt_card_iff_nontrivial.mp (by omega)
  obtain ⟨a,b,hab⟩ := exists_pair_ne V
  let e0 : Edge V := if h : a<b then ⟨(a,b),h⟩ else ⟨(b,a),lt_of_le_of_ne (le_of_not_gt h) hab.symm⟩
  have hs : ∑ e, f e • (basisUnit e+basisUnit e0) ∈ pspan p := by
    apply Submodule.sum_mem
    intro e _
    exact Submodule.smul_mem _ _ (basis_pair_mem p hp hpe hn e e0)
  have he : ∑ e, f e • (basisUnit e+basisUnit e0) = f := by
    funext j
    simp only [sum_apply,Pi.smul_apply,Pi.add_apply,smul_eq_mul,mul_add,sum_add_distrib,←sum_mul,hf,zero_mul,add_zero]
    simp [basisUnit,mul_ite]
  rwa [he] at hs

#print axioms Edge
#print axioms Flip
#print axioms delta
#print axioms ind
#print axioms unit
#print axioms basisUnit
#print axioms clique
#print axioms pspan
#print axioms clique_mem
#print axioms ind_insert
#print axioms unit_symm
#print axioms delta_diagonal_zero
#print axioms four_identity
#print axioms subset_card_available
#print axioms four_mem
#print axioms ind_sum
#print axioms star_identity
#print axioms pair_identity
#print axioms incident_pair_mem
#print axioms unit_basis
#print axioms pair_clique
#print axioms any_pair_mem
#print axioms basis_pair_mem
#print axioms even_span

end FixedInversion
