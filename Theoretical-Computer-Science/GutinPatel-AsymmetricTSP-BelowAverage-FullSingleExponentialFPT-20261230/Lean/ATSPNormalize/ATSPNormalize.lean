import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Group.Fin.Basic

namespace ATSPNormalize
open Finset
open scoped BigOperators
noncomputable section
variable {V : Type*} [DecidableEq V]

omit [DecidableEq V] in
theorem pivot_average (J : Finset V) (hJ : J.Nonempty) (f : V→ℤ) :
    ∃ c : ℤ,(J.card:ℤ)*(∑ j∈J,|f j-c|) ≤∑ i∈J,∑ j∈J,|f j-f i| := by
  obtain ⟨i,hi,hmin⟩ := exists_min_image J (fun i=>∑ j∈J,|f j-f i|) hJ
  refine ⟨f i,?_⟩
  calc
    _=∑ _i∈J,∑ j∈J,|f j-f i| := by simp
    _≤_ := sum_le_sum hmin

def triple (U : Finset V) (F : V→V→V→ℤ) : ℤ :=
  ∑ i∈U,∑ l∈U.erase i,∑ j∈(U.erase i).erase l,F i l j

theorem triple_flat (U : Finset V) (F : V→V→V→ℤ) :
    triple U F=∑ i∈U,∑ l∈U,∑ j∈U,if i≠l ∧ i≠j ∧ l≠j then F i l j else 0 := by
  classical
  unfold triple
  apply sum_congr rfl
  intro i hi
  rw [←filter_ne' U i,sum_filter]
  apply sum_congr rfl
  intro l hl
  by_cases hil : i=l
  · subst l; simp
  · rw [if_pos (Ne.symm hil)]
    rw [←filter_ne' (U.filter (fun j=>j≠i)) l,sum_filter,sum_filter]
    apply sum_congr rfl
    intro j hj
    by_cases hij : i=j <;> by_cases hlj : l=j <;> simp [hil,hij,hlj,Ne.symm]

theorem triple_swap_last (U : Finset V) (F : V→V→V→ℤ) :
    triple U (fun i l j=>F i j l)=triple U F := by
  rw [triple_flat,triple_flat]
  apply sum_congr rfl
  intro i hi
  rw [sum_comm]
  apply sum_congr rfl
  intro l hl
  apply sum_congr rfl
  intro j hj
  by_cases hil : i=l <;> by_cases hij : i=j <;> by_cases hlj : l=j <;> simp [hil,hij,hlj,Ne.symm]

theorem triple_swap_first (U : Finset V) (F : V→V→V→ℤ) :
    triple U (fun i l j=>F l i j)=triple U F := by
  rw [triple_flat,triple_flat,sum_comm]
  apply sum_congr rfl
  intro i hi
  apply sum_congr rfl
  intro l hl
  apply sum_congr rfl
  intro j hj
  by_cases hil : i=l <;> by_cases hij : i=j <;> by_cases hlj : l=j <;> simp [hil,hij,hlj,Ne.symm]

theorem triple_rotate (U : Finset V) (F : V→V→V→ℤ) :
    triple U (fun i l j=>F j i l)=triple U F := by
  calc
    _=triple U (fun i l j=>F l i j) := triple_swap_last U _
    _=_ := triple_swap_first U _

theorem double_erase_card (U : Finset V) (i l : V) (hi : i∈U) (hl : l∈U.erase i) :
    ((U.erase i).erase l).card=U.card-2 := by
  rw [card_erase_of_mem hl,card_erase_of_mem hi]
  omega

theorem triple_repeat_pair (U : Finset V) (F : V→V→ℤ) :
    triple U (fun i l _=>F i l)=((U.card-2:ℕ):ℤ)*(∑ i∈U,∑ l∈U.erase i,F i l) := by
  unfold triple
  simp_rw [sum_const,nsmul_eq_mul]
  have he (i : V) (hi : i∈U) :
      (∑ l∈U.erase i,(((U.erase i).erase l).card:ℤ)*F i l)=
        ((U.card-2:ℕ):ℤ)*(∑ l∈U.erase i,F i l) := by
    rw [mul_sum]
    exact sum_congr rfl (fun l hl=>by rw [double_erase_card U i l hi hl])
  rw [mul_sum]
  exact sum_congr rfl he

theorem triple_repeat_first_last (U : Finset V) (F : V→V→ℤ) :
    triple U (fun i _ j=>F i j)=((U.card-2:ℕ):ℤ)*(∑ i∈U,∑ j∈U.erase i,F i j) := by
  rw [triple_swap_last U (fun i l _=>F i l),triple_repeat_pair]

theorem triple_repeat_second_last (U : Finset V) (F : V→V→ℤ) :
    triple U (fun _ l j=>F l j)=((U.card-2:ℕ):ℤ)*(∑ i∈U,∑ j∈U.erase i,F i j) := by
  rw [triple_swap_first U (fun i _ j=>F i j),triple_repeat_first_last]

theorem triple_add (U : Finset V) (F G : V→V→V→ℤ) :
    triple U (fun i l j=>F i l j+G i l j)=triple U F+triple U G := by
  unfold triple
  simp only [sum_add_distrib]

theorem triple_le (U : Finset V) (F G : V→V→V→ℤ)
    (h : ∀ i∈U,∀ l∈U.erase i,∀ j∈(U.erase i).erase l,F i l j≤G i l j) :
    triple U F≤triple U G := by
  exact sum_le_sum (fun i hi=>sum_le_sum (fun l hl=>sum_le_sum (fun j hj=>h i hi l hl j hj)))

def rowResidual (w : V→V→ℤ) (a : V) (r : V→ℤ) (i j : V) := w i j-r i-w a j

def rowPairs (w : V→V→ℤ) (a : V) (U : Finset V) : ℤ :=
  ∑ i∈U,∑ j∈U.erase i,∑ k∈U.erase i,|w i j-w a j-(w i k-w a k)|

def rowMass (w : V→V→ℤ) (a : V) (U : Finset V) (r : V→ℤ) : ℤ :=
  ∑ i∈U,∑ j∈U.erase i,|rowResidual w a r i j|

theorem row_normalize (w : V→V→ℤ) (a : V) (U : Finset V) (ha : a∉U) (hU : 2≤U.card) :
    ∃ r : V→ℤ,r a=0 ∧ ((U.card-1:ℕ):ℤ)*rowMass w a U r≤rowPairs w a U := by
  classical
  have hnon (i : V) (hi : i∈U) : (U.erase i).Nonempty := by
    apply card_pos.mp
    rw [card_erase_of_mem hi]
    omega
  let c (i : V) (hi : i∈U) := (pivot_average (U.erase i) (hnon i hi) (fun j=>w i j-w a j)).choose
  let r : V→ℤ := fun i=>if hi:i∈U then c i hi else 0
  refine ⟨r,by simp [r,ha],?_⟩
  unfold rowMass rowPairs
  rw [mul_sum]
  apply sum_le_sum
  intro i hi
  have hp := (pivot_average (U.erase i) (hnon i hi) (fun j=>w i j-w a j)).choose_spec
  change (((U.erase i).card:ℤ)*(∑ j∈U.erase i,|w i j-w a j-c i hi|))≤
    ∑ j∈U.erase i,∑ k∈U.erase i,|w i k-w a k-(w i j-w a j)| at hp
  rw [card_erase_of_mem hi,sum_comm] at hp
  have he : (∑ j∈U.erase i,|rowResidual w a r i j|)=∑ j∈U.erase i,|w i j-w a j-c i hi| := by
    apply sum_congr rfl
    intro j hj
    unfold rowResidual r
    rw [dif_pos hi]
    congr 1
    ring
  rw [he]
  exact hp

def columnValue (w : V→V→ℤ) (a : V) (r : V→ℤ) (i : V) := w i a-r i

def columnPairs (w : V→V→ℤ) (a : V) (U : Finset V) : ℤ :=
  triple U (fun i l j=>|w i a-w i j-(w l a-w l j)|)

def columnPairMass (w : V→V→ℤ) (a : V) (U : Finset V) (r : V→ℤ) : ℤ :=
  ∑ i∈U,∑ l∈U.erase i,|columnValue w a r i-columnValue w a r l|

omit [DecidableEq V] in
theorem residual_difference (w : V→V→ℤ) (a : V) (r : V→ℤ) (i l j : V) :
    |columnValue w a r i-columnValue w a r l|≤
      |w i a-w i j-(w l a-w l j)|+|rowResidual w a r i j|+|rowResidual w a r l j| := by
  have he : columnValue w a r i-columnValue w a r l=
      (w i a-w i j-(w l a-w l j))+rowResidual w a r i j-rowResidual w a r l j := by
    unfold columnValue rowResidual
    ring
  rw [he]
  exact (abs_sub _ _).trans (add_le_add (abs_add_le _ _) le_rfl)

theorem column_pair_bound (w : V→V→ℤ) (a : V) (U : Finset V) (r : V→ℤ) :
    ((U.card-2:ℕ):ℤ)*columnPairMass w a U r ≤
      columnPairs w a U+2*((U.card-2:ℕ):ℤ)*rowMass w a U r := by
  unfold columnPairMass columnPairs rowMass
  rw [←triple_repeat_pair U (fun i l=>|columnValue w a r i-columnValue w a r l|)]
  have hh := triple_le U (fun i l j=>|columnValue w a r i-columnValue w a r l|)
    (fun i l j=>|w i a-w i j-(w l a-w l j)|+|rowResidual w a r i j|+|rowResidual w a r l j|)
    (fun i _ l _ j _=>residual_difference w a r i l j)
  rw [triple_add,triple_add,triple_repeat_first_last,triple_repeat_second_last] at hh
  linarith


def columnMass (w : V→V→ℤ) (a : V) (U : Finset V) (r : V→ℤ) (c : ℤ) : ℤ :=
  ∑ i∈U,|columnValue w a r i-c|

theorem column_normalize (w : V→V→ℤ) (a : V) (U : Finset V) (r : V→ℤ) (hU : U.Nonempty) :
    ∃ c : ℤ,(U.card:ℤ)*columnMass w a U r c≤columnPairMass w a U r := by
  obtain ⟨c,hc⟩ := pivot_average U hU (columnValue w a r)
  refine ⟨c,?_⟩
  unfold columnMass columnPairMass
  rw [sum_comm] at hc
  have he : (∑ i∈U,∑ l∈U,|columnValue w a r i-columnValue w a r l|)=
      ∑ i∈U,∑ l∈U.erase i,|columnValue w a r i-columnValue w a r l| := by
    apply sum_congr rfl
    intro i hi
    rw [sum_erase_eq_sub hi]
    simp
  rw [he] at hc
  exact hc

def setColumn (w : V→V→ℤ) (a : V) (c : ℤ) (j : V) := if j=a then c else w a j

def residual (w : V→V→ℤ) (r c : V→ℤ) (i j : V) := w i j-r i-c j

def fullMass [Fintype V] (w : V→V→ℤ) (r c : V→ℤ) : ℤ :=
  ∑ i:V,∑ j∈univ.erase i,|residual w r c i j|

theorem full_mass_eq [Fintype V] (w : V→V→ℤ) (a : V) (r : V→ℤ) (c : ℤ) (hr : r a=0) :
    fullMass w r (setColumn w a c)=rowMass w a (univ.erase a) r+
      columnMass w a (univ.erase a) r c := by
  classical
  let U : Finset V := univ.erase a
  have hrow : (∑ j∈univ.erase a,|residual w r (setColumn w a c) a j|)=0 := by
    apply sum_eq_zero
    intro j hj
    have hja := (mem_erase.mp hj).1
    simp [residual,setColumn,hja,hr]
  unfold fullMass
  rw [←sum_erase_add _ _ (mem_univ a)]
  rw [hrow,add_zero]
  change (∑ i∈U,∑ j∈univ.erase i,|residual w r (setColumn w a c) i j|)=_
  have he (i : V) (hi : i∈U) :
      (∑ j∈univ.erase i,|residual w r (setColumn w a c) i j|)=
        (∑ j∈U.erase i,|rowResidual w a r i j|)+|columnValue w a r i-c| := by
    have hia : i≠a := (mem_erase.mp hi).1
    have hai : a∈(univ : Finset V).erase i := mem_erase.mpr ⟨hia.symm,mem_univ _⟩
    rw [←sum_erase_add _ _ hai]
    have heq : ((univ : Finset V).erase i).erase a=U.erase i := by
      ext j; simp [U,and_comm]
    rw [heq]
    congr 1
    · apply sum_congr rfl
      intro j hj
      have hja : j≠a := (mem_erase.mp (mem_erase.mp hj).2).1
      simp [residual,rowResidual,setColumn,hja]
    · simp [residual,columnValue,setColumn]
  rw [show (∑ i∈U,∑ j∈univ.erase i,|residual w r (setColumn w a c) i j|)=
      ∑ i∈U,((∑ j∈U.erase i,|rowResidual w a r i j|)+|columnValue w a r i-c|) from sum_congr rfl he]
  rw [sum_add_distrib]
  rfl

theorem combined_bound (N : ℕ) (hN : 3≤N) (S T C R0 C0 : ℤ)
    (hS : ((N-1:ℕ):ℤ)*S≤R0) (hT : ((N-2:ℕ):ℤ)*T≤C0+2*((N-2:ℕ):ℤ)*S)
    (hC : (N:ℤ)*C≤T) :
    (N:ℤ)*((N-1:ℕ):ℤ)*((N-2:ℕ):ℤ)*(S+C)≤
      ((N:ℤ)+2)*((N-2:ℕ):ℤ)*R0+((N-1:ℕ):ℤ)*C0 := by
  have ha : 0≤((N-1:ℕ):ℤ) := by positivity
  have hb : 0≤((N-2:ℕ):ℤ) := by positivity
  have h1 := mul_le_mul_of_nonneg_left hC hb
  have h2 := h1.trans hT
  have h3 := mul_le_mul_of_nonneg_left h2 ha
  have h4 := mul_le_mul_of_nonneg_left hS (show 0≤((N:ℤ)+2)*((N-2:ℕ):ℤ) by positivity)
  nlinarith

theorem normalization_exact [Fintype V] (w : V→V→ℤ) (a : V) (hN : 4≤Fintype.card V) :
    ∃ r c : V→ℤ,r a=0 ∧ (∀ j,j≠a→c j=w a j) ∧
      ((Fintype.card V-1:ℕ):ℤ)*((Fintype.card V-2:ℕ):ℤ)*((Fintype.card V-3:ℕ):ℤ)*fullMass w r c≤
        ((Fintype.card V:ℤ)+1)*((Fintype.card V-3:ℕ):ℤ)*rowPairs w a (univ.erase a)+
          ((Fintype.card V-2:ℕ):ℤ)*columnPairs w a (univ.erase a) := by
  classical
  let U : Finset V := univ.erase a
  have hUc : U.card=Fintype.card V-1 := by simp [U]
  have hU3 : 3≤U.card := by omega
  obtain ⟨r,hr,hrow⟩ := row_normalize w a U (by simp [U]) (by omega)
  obtain ⟨c,hcol⟩ := column_normalize w a U r (card_pos.mp (by omega))
  have hpair := column_pair_bound w a U r
  have hh := combined_bound U.card hU3 (rowMass w a U r) (columnPairMass w a U r) (columnMass w a U r c)
    (rowPairs w a U) (columnPairs w a U) hrow hpair hcol
  refine ⟨r,setColumn w a c,hr,fun j hj=>by simp [setColumn,hj],?_⟩
  rw [full_mass_eq w a r c hr]
  change _≤((Fintype.card V:ℤ)+1)*((Fintype.card V-3:ℕ):ℤ)*rowPairs w a U+
    ((Fintype.card V-2:ℕ):ℤ)*columnPairs w a U
  rw [hUc,show Fintype.card V-1-1=Fintype.card V-2 by omega,
    show Fintype.card V-1-2=Fintype.card V-3 by omega] at hh
  have he : (((Fintype.card V-1:ℕ):ℤ)+2)=(Fintype.card V:ℤ)+1 := by omega
  rw [he] at hh
  exact hh


theorem rowPairs_nonneg (w : V→V→ℤ) (a : V) (U : Finset V) : 0≤rowPairs w a U := by
  unfold rowPairs
  exact sum_nonneg (fun i _=>sum_nonneg (fun j _=>sum_nonneg (fun k _=>abs_nonneg _)))

theorem columnPairs_nonneg (w : V→V→ℤ) (a : V) (U : Finset V) : 0≤columnPairs w a U := by
  unfold columnPairs triple
  exact sum_nonneg (fun i _=>sum_nonneg (fun l _=>sum_nonneg (fun j _=>abs_nonneg _)))

theorem normalization_linear_bound [Fintype V] (w : V→V→ℤ) (a : V) (hN : 4≤Fintype.card V) (k : ℕ)
    (hs : rowPairs w a (univ.erase a)+columnPairs w a (univ.erase a)≤
      80*(k:ℤ)*((Fintype.card V-2:ℕ):ℤ)*((Fintype.card V-3:ℕ):ℤ)) :
    ∃ r c : V→ℤ,r a=0 ∧ (∀ j,j≠a→c j=w a j) ∧
      fullMass w r c≤80*(k:ℤ)*(Fintype.card V:ℤ) := by
  obtain ⟨r,c,hr,hc,hnorm⟩ := normalization_exact w a hN
  refine ⟨r,c,hr,hc,?_⟩
  let n : ℤ := Fintype.card V
  let R := rowPairs w a (univ.erase a)
  let C := columnPairs w a (univ.erase a)
  have hn : 4≤n := by change (4:ℤ)≤(Fintype.card V:ℤ); exact_mod_cast hN
  have hR : 0≤R := rowPairs_nonneg w a _
  have hC : 0≤C := columnPairs_nonneg w a _
  rw [Nat.cast_sub (by omega : 1≤Fintype.card V),Nat.cast_sub (by omega : 2≤Fintype.card V),
    Nat.cast_sub (by omega : 3≤Fintype.card V)] at hnorm
  rw [Nat.cast_sub (by omega : 2≤Fintype.card V),Nat.cast_sub (by omega : 3≤Fintype.card V)] at hs
  change (n-1)*(n-2)*(n-3)*fullMass w r c≤(n+1)*(n-3)*R+(n-2)*C at hnorm
  change R+C≤80*(k:ℤ)*(n-2)*(n-3) at hs
  have h1 : (n+1)*(n-3)≤n*(n-1) := by nlinarith
  have h2 : n-2≤n*(n-1) := by nlinarith [mul_nonneg (show 0≤n-1 by omega) (show 0≤n-2 by omega)]
  have h3 := mul_le_mul_of_nonneg_right h1 hR
  have h4 := mul_le_mul_of_nonneg_right h2 hC
  have hsum : (n-1)*(n-2)*(n-3)*fullMass w r c≤n*(n-1)*(R+C) := by nlinarith
  have hmul := mul_le_mul_of_nonneg_left hs (mul_nonneg (show 0≤n by omega) (show 0≤n-1 by omega))
  have hfinal : ((n-1)*(n-2)*(n-3))*fullMass w r c≤((n-1)*(n-2)*(n-3))*(80*(k:ℤ)*n) := by
    convert hsum.trans hmul using 1; ring
  let A := (n-1)*(n-2)*(n-3)
  have hA : 0<A := mul_pos (mul_pos (by omega : 0<n-1) (by omega : 0<n-2)) (by omega : 0<n-3)
  change fullMass w r c≤80*(k:ℤ)*n
  change A*fullMass w r c≤A*(80*(k:ℤ)*n) at hfinal
  by_contra! hbad
  have hh := mul_pos hA (sub_pos.mpr hbad)
  nlinarith [hfinal,hh]

section Tour
variable [Fintype V]

omit [DecidableEq V] in
theorem tour_potential_shift (w : V→V→ℤ) (r c : V→ℤ) (σ : V≃V) :
    (∑ i:V,residual w r c i (σ i))=
      (∑ i:V,w i (σ i))-(∑ i:V,r i)-(∑ i:V,c i) := by
  unfold residual
  simp_rw [sum_sub_distrib]
  rw [Fintype.sum_equiv σ (fun i=>c (σ i)) c (fun i=>rfl)]

theorem offdiagonal_potential_shift (w : V→V→ℤ) (r c : V→ℤ) :
    (∑ i:V,∑ j∈univ.erase i,residual w r c i j)=
      (∑ i:V,∑ j∈univ.erase i,w i j)-
      ((Fintype.card V-1:ℕ):ℤ)*((∑ i:V,r i)+(∑ i:V,c i)) := by
  classical
  unfold residual
  simp_rw [sum_sub_distrib]
  have hrow (i : V) : (∑ _j∈(univ : Finset V).erase i,r i)=((Fintype.card V-1:ℕ):ℤ)*r i := by
    simp [sum_const,card_erase_of_mem (mem_univ i)]
  have hcol : (∑ i:V,∑ j∈(univ : Finset V).erase i,c j)=
      ((Fintype.card V-1:ℕ):ℤ)*(∑ j:V,c j) := by
    calc
      _=∑ i:V,∑ j:V,if i≠j then c j else 0 := by
        apply sum_congr rfl
        intro i hi
        rw [←filter_ne (univ : Finset V) i,sum_filter]
      _=∑ j:V,∑ i:V,if i≠j then c j else 0 := sum_comm
      _=∑ j:V,∑ i ∈ (univ : Finset V).erase j,c j := by
        apply sum_congr rfl
        intro j hj
        rw [←filter_ne' (univ : Finset V) j,sum_filter]
      _=_ := by simp_rw [sum_const,card_erase_of_mem (mem_univ _),card_univ,nsmul_eq_mul,←mul_sum]
  simp_rw [hrow,←mul_sum,hcol]
  ring


omit [Fintype V] in
theorem rowPairs_distinct (w : V→V→ℤ) (a : V) (U : Finset V) :
    rowPairs w a U=∑ i∈U,∑ j∈U.erase i,∑ k∈(U.erase i).erase j,
      |w i j-w a j-(w i k-w a k)| := by
  unfold rowPairs
  apply sum_congr rfl
  intro i hi
  apply sum_congr rfl
  intro j hj
  rw [sum_erase_eq_sub hj]
  simp

omit [Fintype V] in
theorem columnPairs_distinct (w : V→V→ℤ) (a : V) (U : Finset V) :
    columnPairs w a U=∑ j∈U,∑ i∈U.erase j,∑ l∈(U.erase j).erase i,
      |w i a-w i j-(w l a-w l j)| := by
  unfold columnPairs
  exact triple_rotate U (fun j i l=>|w i a-w i j-(w l a-w l j)|)

def rowScore (w : V→V→ℤ) (a i : V) : ℤ :=
  ∑ j∈(univ.erase a).erase i,∑ k∈((univ.erase a).erase i).erase j,
    |w i j-w a j-(w i k-w a k)|

def columnScore (w : V→V→ℤ) (a j : V) : ℤ :=
  ∑ i∈(univ.erase a).erase j,∑ l∈((univ.erase a).erase j).erase i,
    |w i a-w i j-(w l a-w l j)|

def incidentScore (w : V→V→ℤ) (a : V) : ℤ :=
  ∑ i∈univ.erase a,(rowScore w a i+columnScore w a i)

theorem incidentScore_exact (w : V→V→ℤ) (a : V) :
    incidentScore w a=rowPairs w a (univ.erase a)+columnPairs w a (univ.erase a) := by
  unfold incidentScore rowScore columnScore
  rw [sum_add_distrib,rowPairs_distinct,columnPairs_distinct]

theorem minimum_incident_reference (w : V→V→ℤ) (hne : Nonempty V) :
    ∃ a,(Fintype.card V:ℤ)*incidentScore w a≤∑ v:V,incidentScore w v := by
  obtain ⟨a,ha,hmin⟩ := exists_min_image (univ : Finset V) (incidentScore w)
    (by obtain ⟨v⟩:=hne; exact ⟨v,mem_univ _⟩)
  refine ⟨a,?_⟩
  calc
    _=∑ _ : V,incidentScore w a := by simp
    _≤_ := sum_le_sum hmin

theorem normalize_from_global_score (w : V→V→ℤ) (hN : 4≤Fintype.card V) (k : ℕ)
    (hs : (∑ a:V,incidentScore w a)≤
      (Fintype.card V:ℤ)*(80*(k:ℤ)*((Fintype.card V-2:ℕ):ℤ)*((Fintype.card V-3:ℕ):ℤ))) :
    ∃ a : V,∃ r c : V→ℤ,r a=0 ∧ (∀ j,j≠a→c j=w a j) ∧
      fullMass w r c≤80*(k:ℤ)*(Fintype.card V:ℤ) := by
  have hne : Nonempty V := Fintype.card_pos_iff.mp (by omega)
  obtain ⟨a,ha⟩ := minimum_incident_reference w hne
  have hh := ha.trans hs
  have hcard : 0<(Fintype.card V:ℤ) := by exact_mod_cast (show 0<Fintype.card V by omega)
  have hlocal : incidentScore w a≤80*(k:ℤ)*((Fintype.card V-2:ℕ):ℤ)*((Fintype.card V-3:ℕ):ℤ) := by
    by_contra! hn
    have hh' := mul_pos hcard (sub_pos.mpr hn)
    nlinarith
  rw [incidentScore_exact] at hlocal
  obtain ⟨r,c,hr,hc,hm⟩ := normalization_linear_bound w a hN k hlocal
  exact ⟨a,r,c,hr,hc,hm⟩


def pairScore (w : V→V→ℤ) (a i : V) := rowScore w a i+columnScore w a i

theorem pairScore_diag (w : V→V→ℤ) (a : V) : pairScore w a a=0 := by
  simp [pairScore,rowScore,columnScore]

theorem pairScore_symm (w : V→V→ℤ) (a b : V) : pairScore w a b=pairScore w b a := by
  have he : ((univ : Finset V).erase a).erase b=(univ.erase b).erase a := by
    ext x; simp [and_comm]
  unfold pairScore rowScore columnScore
  rw [he]
  congr 1 <;> (
    apply sum_congr rfl
    intro j hj
    apply sum_congr rfl
    intro k hk
    rw [←abs_neg]
    congr 1
    ring)

section Pairing
variable [LinearOrder V]

def pairingWeight (score : V→V→ℤ) (p : V→V) := ∑ i∈univ.filter (fun i=>i<p i),score i (p i)

omit [DecidableEq V] in
theorem pairing_weight_double (score : V→V→ℤ) (hs : ∀ i j,score i j=score j i)
    (hd : ∀ i,score i i=0) (p : V→V) (hp : Function.Involutive p) :
    (∑ i:V,score i (p i))=2*pairingWeight score p := by
  classical
  let A := (univ : Finset V).filter (fun i=>i<p i)
  let B := (univ : Finset V).filter (fun i=>p i<i)
  have hsum : (∑ i∈B,score i (p i))=∑ i∈A,score i (p i) := by
    apply sum_bij (fun i _=>p i)
    · intro i hi
      exact mem_filter.mpr ⟨mem_univ _,by rw [hp i]; exact (mem_filter.mp hi).2⟩
    · intro i hi j hj he
      exact hp.injective he
    · intro j hj
      refine ⟨p j,mem_filter.mpr ⟨mem_univ _,?_⟩,hp j⟩
      rw [hp j]
      exact (mem_filter.mp hj).2
    · intro i hi
      rw [hp i,hs]
  have htotal : (∑ i:V,score i (p i))=(∑ i∈A,score i (p i))+(∑ i∈B,score i (p i)) := by
    unfold A B
    rw [sum_filter,sum_filter,←sum_add_distrib]
    apply sum_congr rfl
    intro i hi
    rcases lt_trichotomy i (p i) with h|he|h
    · simp [h,not_lt_of_ge h.le]
    · rw [←he,hd]
      simp
    · simp [h,not_lt_of_ge h.le]
  rw [htotal,hsum]
  unfold pairingWeight
  change _=2*(∑ i∈A,score i (p i))
  ring

end Pairing
end Tour

section Reflections
variable {n : ℕ} [NeZero n]

def reflection (c i : Fin n) : Fin n := c-i

theorem reflection_involutive (c : Fin n) : Function.Involutive (reflection c) := by
  intro i
  simp [reflection]

def reflectionAt (i : Fin n) : Fin n≃Fin n where
  toFun c:=reflection c i
  invFun c:=c+i
  left_inv c:=by simp [reflection]
  right_inv c:=by simp [reflection]

theorem reflection_averaging (score : Fin n→Fin n→ℤ)
    (hs : ∀ i j,score i j=score j i) (hd : ∀ i,score i i=0) (W : ℤ)
    (hW : ∀ c : Fin n,pairingWeight score (reflection c)≤W) :
    (∑ i:Fin n,∑ j:Fin n,score i j)≤2*(n:ℤ)*W := by
  have he (i : Fin n) : (∑ c:Fin n,score i (reflection c i))=∑ j:Fin n,score i j :=
    Fintype.sum_equiv (reflectionAt i) _ _ (fun c=>rfl)
  calc
    _=∑ i:Fin n,∑ c:Fin n,score i (reflection c i) := by simp_rw [he]
    _=∑ c:Fin n,∑ i:Fin n,score i (reflection c i) := sum_comm
    _≤∑ _c : Fin n,2*W := sum_le_sum (fun c _=>by
      rw [pairing_weight_double score hs hd _ (reflection_involutive c)]
      have h := hW c
      omega)
    _=_ := by simp; ring

theorem global_score_from_pairing_bound (w : Fin n→Fin n→ℤ) (W : ℤ)
    (hW : ∀ c : Fin n,pairingWeight (pairScore w) (reflection c)≤W) :
    (∑ a:Fin n,incidentScore w a)≤2*(n:ℤ)*W := by
  have hh := reflection_averaging (pairScore w) (pairScore_symm w) (pairScore_diag w) W hW
  unfold incidentScore
  have he (a : Fin n) : (∑ i∈(univ : Finset (Fin n)).erase a,(rowScore w a i+columnScore w a i))=
      ∑ i:Fin n,pairScore w a i := by
    change (∑ i∈(univ : Finset (Fin n)).erase a,pairScore w a i)=_
    rw [sum_erase_eq_sub (mem_univ a),pairScore_diag w a,sub_zero]
  simp_rw [he]
  exact hh

theorem normalize_from_reflection_bound (w : Fin n→Fin n→ℤ) (k : ℕ) (hn : 4≤n)
    (hW : ∀ c : Fin n,pairingWeight (pairScore w) (reflection c)≤40*(k:ℤ)*((n-2:ℕ):ℤ)*((n-3:ℕ):ℤ)) :
    ∃ a : Fin n,∃ r c : Fin n→ℤ,r a=0 ∧ (∀ j,j≠a→c j=w a j) ∧ fullMass w r c≤80*(k:ℤ)*(n:ℤ) := by
  have hh := global_score_from_pairing_bound w _ hW
  have hcard : Fintype.card (Fin n)=n := Fintype.card_fin n
  have hN : 4≤Fintype.card (Fin n) := by rw [hcard]; exact hn
  have hs : (∑ a:Fin n,incidentScore w a)≤
      (Fintype.card (Fin n):ℤ)*(80*(k:ℤ)*((Fintype.card (Fin n)-2:ℕ):ℤ)*((Fintype.card (Fin n)-3:ℕ):ℤ)) := by
    rw [hcard]
    convert hh using 1
    ring
  simpa [hcard] using normalize_from_global_score w hN k hs


def reflectedPairs (c : Fin n) : Finset (Fin n×Fin n) :=
  ((univ : Finset (Fin n)).filter (fun i=>i<reflection c i)).image (fun i=>(i,reflection c i))

def PairMatching {A : Type*} (P : Finset (A×A)) : Prop :=
  (∀ e∈P,e.1≠e.2) ∧ ∀ e∈P,∀ f∈P,e≠f→
    e.1≠f.1 ∧ e.1≠f.2 ∧ e.2≠f.1 ∧ e.2≠f.2

theorem reflectedPairs_matching (c : Fin n) : PairMatching (reflectedPairs c) := by
  constructor
  · intro e he
    obtain ⟨i,hi,rfl⟩ := mem_image.mp he
    exact ne_of_lt ((mem_filter.mp hi).2)
  · intro e he f hf hne
    obtain ⟨i,hi,rfl⟩ := mem_image.mp he
    obtain ⟨j,hj,rfl⟩ := mem_image.mp hf
    have hi' := (mem_filter.mp hi).2
    have hj' := (mem_filter.mp hj).2
    have hne' : i≠j := by intro he; subst j; exact hne rfl
    refine ⟨hne',?_,?_,?_⟩
    · intro he
      change i=reflection c j at he
      have hh := congrArg (reflection c) he
      rw [reflection_involutive c j] at hh
      rw [←he] at hj'
      rw [hh] at hi'
      exact (not_lt_of_ge hi'.le) hj'
    · intro he
      change reflection c i=j at he
      have hh := congrArg (reflection c) he
      rw [reflection_involutive c i] at hh
      rw [he] at hi'
      rw [←hh] at hj'
      exact (not_lt_of_ge hi'.le) hj'
    · exact fun he=>hne' ((reflection_involutive c).injective he)

omit [NeZero n] in
theorem reflectedPairs_weight (score : Fin n→Fin n→ℤ) (c : Fin n) :
    (∑ e∈reflectedPairs c,score e.1 e.2)=pairingWeight score (reflection c) := by
  unfold reflectedPairs pairingWeight
  rw [sum_image (fun _ _ _ _ h=>congrArg Prod.fst h)]

theorem normalize_from_matching_bound (w : Fin n→Fin n→ℤ) (k : ℕ) (hn : 4≤n)
    (hW : ∀ P : Finset (Fin n×Fin n),PairMatching P→
      (∑ e∈P,pairScore w e.1 e.2)≤40*(k:ℤ)*((n-2:ℕ):ℤ)*((n-3:ℕ):ℤ)) :
    ∃ a : Fin n,∃ r c : Fin n→ℤ,r a=0 ∧ (∀ j,j≠a→c j=w a j) ∧ fullMass w r c≤80*(k:ℤ)*(n:ℤ) :=
  normalize_from_reflection_bound w k hn (fun c=>by rw [←reflectedPairs_weight]; exact hW _ (reflectedPairs_matching c))

end Reflections
end
end ATSPNormalize
#print axioms ATSPNormalize.pivot_average
#print axioms ATSPNormalize.triple_flat
#print axioms ATSPNormalize.triple_swap_last
#print axioms ATSPNormalize.triple_swap_first
#print axioms ATSPNormalize.triple_rotate
#print axioms ATSPNormalize.double_erase_card
#print axioms ATSPNormalize.triple_repeat_pair
#print axioms ATSPNormalize.triple_repeat_first_last
#print axioms ATSPNormalize.triple_repeat_second_last
#print axioms ATSPNormalize.triple_add
#print axioms ATSPNormalize.triple_le
#print axioms ATSPNormalize.row_normalize
#print axioms ATSPNormalize.residual_difference
#print axioms ATSPNormalize.column_pair_bound
#print axioms ATSPNormalize.column_normalize
#print axioms ATSPNormalize.full_mass_eq
#print axioms ATSPNormalize.combined_bound
#print axioms ATSPNormalize.normalization_exact
#print axioms ATSPNormalize.rowPairs_nonneg
#print axioms ATSPNormalize.columnPairs_nonneg
#print axioms ATSPNormalize.normalization_linear_bound
#print axioms ATSPNormalize.tour_potential_shift
#print axioms ATSPNormalize.offdiagonal_potential_shift
#print axioms ATSPNormalize.rowPairs_distinct
#print axioms ATSPNormalize.columnPairs_distinct
#print axioms ATSPNormalize.incidentScore_exact
#print axioms ATSPNormalize.minimum_incident_reference
#print axioms ATSPNormalize.normalize_from_global_score
#print axioms ATSPNormalize.pairScore_diag
#print axioms ATSPNormalize.pairScore_symm
#print axioms ATSPNormalize.pairing_weight_double
#print axioms ATSPNormalize.reflection_involutive
#print axioms ATSPNormalize.reflection_averaging
#print axioms ATSPNormalize.global_score_from_pairing_bound
#print axioms ATSPNormalize.normalize_from_reflection_bound
#print axioms ATSPNormalize.reflectedPairs_matching
#print axioms ATSPNormalize.reflectedPairs_weight
#print axioms ATSPNormalize.normalize_from_matching_bound
