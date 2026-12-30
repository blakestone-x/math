import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

open scoped BigOperators
namespace NRD181FiveHalves
abbrev Quad (A B C D : Type*) := A × B × C × D
abbrev Triple (A B C : Type*) := A × B × C

def bit (b : Bool) : ℕ := if b then 1 else 0
def xbit (b : Bool) : ℝ := bit b

def target (a b c d : Bool) : Prop := a=true ∧ b=true ∧ c=true ∧ d=false
def Q (a b c d : Bool) : Prop := bit a+bit b+bit c+bit d ≠ 2
def P (a b c d : Bool) : Prop := Q a b c d ∧ ¬target a b c d

def R181 (a b c d : Bool) : Prop :=
   (a,b,c,d) ∈ ([(false,false,false,false),(false,false,false,true),(false,false,true,false),
   (false,true,false,false),(false,true,true,true),(true,false,false,false),
   (true,false,true,true),(true,true,false,true),(true,true,true,true)] : List (Quad Bool Bool Bool Bool))

instance (a b c d : Bool) : Decidable (target a b c d) := by unfold target; infer_instance
instance (a b c d : Bool) : Decidable (Q a b c d) := by unfold Q; infer_instance
instance (a b c d : Bool) : Decidable (P a b c d) := by unfold P; infer_instance
instance (a b c d : Bool) : Decidable (R181 a b c d) := by unfold R181; infer_instance

theorem P_exact : ∀ a b c d : Bool, P a b c d ↔ R181 a b c d := by decide

theorem target_implies_Q : ∀ a b c d : Bool, target a b c d → Q a b c d := by decide

theorem conditional_violation : ∀ a b c d : Bool,
    Q a b c d ∧ ¬ P a b c d ↔ target a b c d := by decide

theorem pair_sums (a b c d : Bool) (h : Q a b c d) :
    xbit a*xbit b+xbit c*xbit d=xbit a*xbit c+xbit b*xbit d ∧
    xbit a*xbit b+xbit c*xbit d=xbit a*xbit d+xbit b*xbit c := by
  cases a <;> cases b <;> cases c <;> cases d <;> norm_num [Q,bit,xbit] at *

theorem target_product_one (a b c d : Bool) (h : target a b c d) :
    xbit a*(xbit b-xbit b*xbit d)=1 := by
  rcases h with ⟨rfl,rfl,rfl,rfl⟩
  norm_num [xbit,bit]

theorem other_product_zero (a b c d : Bool) (h : P a b c d) :
    xbit a*(xbit b-xbit b*xbit d)=0 := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [P,Q,target,bit,xbit]

theorem three_abd : ∀ c : Bool, ¬ P true true c false := by decide
theorem three_acd : ∀ b : Bool, ¬ P true b true false := by decide
theorem three_bcd : ∀ a : Bool, ¬ P a true true false := by decide
theorem label_switch : ∀ d : Bool, P true true true d → d=true := by decide
theorem common_triple_zero : ∀ a b c : Bool, P a b c false → P a b c true →
    a=false ∧ b=false ∧ c=false := by decide

structure Witnesses {A B C D : Type*} (E : Set (Quad A B C D)) where
  a : E → A → Bool
  b : E → B → Bool
  c : E → C → Bool
  d : E → D → Bool
  own : ∀ e : E, target (a e e.val.1) (b e e.val.2.1) (c e e.val.2.2.1) (d e e.val.2.2.2)
  other : ∀ e f : E, f ≠ e → P (a e f.val.1) (b e f.val.2.1) (c e f.val.2.2.1) (d e f.val.2.2.2)

theorem unique_abd {A B C D : Type*} {E : Set (Quad A B C D)} (W : Witnesses E)
    (a : A) (b : B) (c c' : C) (d : D)
    (he : (a,b,c,d) ∈ E) (hf : (a,b,c',d) ∈ E) : c=c' := by
  by_contra hn
  let e : E := ⟨(a,b,c,d),he⟩
  let f : E := ⟨(a,b,c',d),hf⟩
  have hne : f≠e := fun hh => hn ((congrArg (fun x : E => x.val.2.2.1) hh).symm)
  obtain ⟨ha,hb,hc,hd⟩ := W.own e
  have ho := W.other e f hne
  change P (W.a e a) (W.b e b) (W.c e c') (W.d e d) at ho
  change W.a e a=true at ha
  change W.b e b=true at hb
  change W.d e d=false at hd
  rw [ha,hb,hd] at ho
  exact three_abd _ ho

theorem unique_acd {A B C D : Type*} {E : Set (Quad A B C D)} (W : Witnesses E)
    (a : A) (b b' : B) (c : C) (d : D)
    (he : (a,b,c,d) ∈ E) (hf : (a,b',c,d) ∈ E) : b=b' := by
  by_contra hn
  let e : E := ⟨(a,b,c,d),he⟩
  let f : E := ⟨(a,b',c,d),hf⟩
  have hne : f≠e := fun hh => hn ((congrArg (fun x : E => x.val.2.1) hh).symm)
  obtain ⟨ha,hb,hc,hd⟩ := W.own e
  have ho := W.other e f hne
  change P (W.a e a) (W.b e b') (W.c e c) (W.d e d) at ho
  change W.a e a=true at ha
  change W.c e c=true at hc
  change W.d e d=false at hd
  rw [ha,hc,hd] at ho
  exact three_acd _ ho

theorem unique_bcd {A B C D : Type*} {E : Set (Quad A B C D)} (W : Witnesses E)
    (a a' : A) (b : B) (c : C) (d : D)
    (he : (a,b,c,d) ∈ E) (hf : (a',b,c,d) ∈ E) : a=a' := by
  by_contra hn
  let e : E := ⟨(a,b,c,d),he⟩
  let f : E := ⟨(a',b,c,d),hf⟩
  have hne : f≠e := fun hh => hn ((congrArg (fun x : E => x.val.1) hh).symm)
  obtain ⟨ha,hb,hc,hd⟩ := W.own e
  have ho := W.other e f hne
  change P (W.a e a') (W.b e b) (W.c e c) (W.d e d) at ho
  change W.b e b=true at hb
  change W.c e c=true at hc
  change W.d e d=false at hd
  rw [hb,hc,hd] at ho
  exact three_bcd _ ho

theorem repeated_triples_disjoint {A B C D : Type*} {E : Set (Quad A B C D)} (W : Witnesses E)
    (a a' : A) (b b' : B) (c c' : C) (d d' : D) (hdne : d≠d')
    (htne : (a,b,c) ≠ (a',b',c')) (he : (a,b,c,d) ∈ E) (he' : (a,b,c,d') ∈ E)
    (hf : (a',b',c',d) ∈ E) (hf' : (a',b',c',d') ∈ E) :
    a≠a' ∧ b≠b' ∧ c≠c' := by
  let e : E := ⟨(a,b,c,d),he⟩
  let e' : E := ⟨(a,b,c,d'),he'⟩
  let f : E := ⟨(a',b',c',d),hf⟩
  let f' : E := ⟨(a',b',c',d'),hf'⟩
  have hn1 : e'≠e := fun hh => hdne ((congrArg (fun x : E => x.val.2.2.2) hh).symm)
  have hn2 : f≠e := fun hh => htne ((congrArg (fun x : E => (x.val.1,x.val.2.1,x.val.2.2.1)) hh).symm)
  have hn3 : f'≠e := fun hh => hdne ((congrArg (fun x : E => x.val.2.2.2) hh).symm)
  obtain ⟨ha,hb,hc,hd⟩ := W.own e
  have ho := W.other e e' hn1
  change P (W.a e a) (W.b e b) (W.c e c) (W.d e d') at ho
  change W.a e a=true at ha
  change W.b e b=true at hb
  change W.c e c=true at hc
  change W.d e d=false at hd
  rw [ha,hb,hc] at ho
  have hd' := label_switch _ ho
  have hp := W.other e f hn2
  have hp' := W.other e f' hn3
  change P (W.a e a') (W.b e b') (W.c e c') (W.d e d) at hp
  change P (W.a e a') (W.b e b') (W.c e c') (W.d e d') at hp'
  rw [hd] at hp
  rw [hd'] at hp'
  obtain ⟨ha',hb',hc'⟩ := common_triple_zero _ _ _ hp hp'
  exact ⟨by rintro rfl; simp_all,by rintro rfl; simp_all,by rintro rfl; simp_all⟩

def columnA {A B C D : Type*} {E : Set (Quad A B C D)} (W : Witnesses E) (a : A) : E → ℝ :=
  fun f => xbit (W.a f a)
def columnB {A B C D : Type*} {E : Set (Quad A B C D)} (W : Witnesses E) (b : B) : E → ℝ :=
  fun f => xbit (W.b f b)
def columnC {A B C D : Type*} {E : Set (Quad A B C D)} (W : Witnesses E) (c : C) : E → ℝ :=
  fun f => xbit (W.c f c)
def columnD {A B C D : Type*} {E : Set (Quad A B C D)} (W : Witnesses E) (d : D) : E → ℝ :=
  fun f => xbit (W.d f d)

theorem pair_vector_sums {A B C D : Type*} {E : Set (Quad A B C D)}
    (W : Witnesses E) (e : E) :
    let a := columnA W e.val.1
    let b := columnB W e.val.2.1
    let c := columnC W e.val.2.2.1
    let d := columnD W e.val.2.2.2
    a*b+c*d=a*c+b*d ∧ a*b+c*d=a*d+b*c := by
  classical
  have hh (f : E) : Q (W.a f e.val.1) (W.b f e.val.2.1) (W.c f e.val.2.2.1) (W.d f e.val.2.2.2) := by
    by_cases h : e=f
    · subst f; exact target_implies_Q _ _ _ _ (W.own e)
    · exact (W.other f e h).1
  constructor <;> funext f
  · exact (pair_sums _ _ _ _ (hh f)).1
  · exact (pair_sums _ _ _ _ (hh f)).2

theorem across_labels {A B C D : Type*} {E : Set (Quad A B C D)}
    (W : Witnesses E) (a : A) (b : B) (c : C) (d d' : D)
    (he : (a,b,c,d) ∈ E) (he' : (a,b,c,d') ∈ E) :
    columnA W a*columnD W d-columnB W b*columnD W d-
      columnA W a*columnD W d'+columnB W b*columnD W d'=0 ∧
    columnA W a*columnD W d-columnC W c*columnD W d-
      columnA W a*columnD W d'+columnC W c*columnD W d'=0 := by
  have h := pair_vector_sums W ⟨(a,b,c,d),he⟩
  have h' := pair_vector_sums W ⟨(a,b,c,d'),he'⟩
  dsimp at h h'
  constructor
  · linear_combination h.1-h.2-h'.1+h'.2
  · linear_combination -h.2+h'.2

noncomputable def delta {E : Type*} (e : E) : E → ℝ := by classical exact fun f => if f=e then 1 else 0

theorem delta_factor {A B C D : Type*} {E : Set (Quad A B C D)} (W : Witnesses E) (e : E) :
    delta e = columnA W e.val.1*(columnB W e.val.2.1-columnB W e.val.2.1*columnD W e.val.2.2.2) := by
  classical
  funext f
  by_cases h : f=e
  · subst f
    simp only [delta]
    exact (target_product_one _ _ _ _ (W.own e)).symm
  · have hp := W.other f e (Ne.symm h)
    simp only [delta,if_neg h]
    exact (other_product_zero _ _ _ _ hp).symm

theorem delta_independent {E : Type*} [Fintype E] :
    LinearIndependent ℝ (delta (E := E)) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro g hg i
  have h := congrFun hg i
  simp only [Fintype.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply,delta] at h
  rw [Finset.sum_eq_single i (by intro j hj hne; rw [if_neg (Ne.symm hne),mul_zero]) (by simp)] at h
  simpa using h

theorem pair_span_dimension {A B C D : Type*} [Fintype A] [Fintype B]
    {E : Set (Quad A B C D)} [Fintype E] (W : Witnesses E)
    (S : Submodule ℝ (E → ℝ))
    (hBD : ∀ e : E, columnB W e.val.2.1*columnD W e.val.2.2.2 ∈ S) :
    Fintype.card E ≤ Fintype.card A * (Fintype.card B+Module.finrank ℝ S) := by
  classical
  let basis := Module.finBasis ℝ S
  let Y : Sum B (Fin (Module.finrank ℝ S)) → (E → ℝ) :=
    Sum.elim (columnB W) (fun i => (basis i : E → ℝ))
  let gen : A × Sum B (Fin (Module.finrank ℝ S)) → (E → ℝ) :=
    fun p => columnA W p.1 * Y p.2
  let T := Submodule.span ℝ (Set.range gen)
  have hgen (a : A) (j : Sum B (Fin (Module.finrank ℝ S))) : columnA W a * Y j ∈ T :=
    Submodule.subset_span ⟨(a,j),rfl⟩
  have hmul (a : A) (z : S) : columnA W a * (z : E → ℝ) ∈ T := by
    have hb : ∑ i, (basis.repr z i) • (basis i : E → ℝ) = (z:E→ℝ) := by
      simpa only [Submodule.coe_sum,Submodule.coe_smul] using congrArg (fun x : S => (x:E→ℝ)) (basis.sum_repr z)
    rw [← hb,Finset.mul_sum]
    apply Submodule.sum_mem
    intro i hi
    have hterm : columnA W a * (basis.repr z i • (basis i : E→ℝ)) =
        basis.repr z i • (columnA W a * (basis i : E→ℝ)) := by
      funext f
      simp [mul_left_comm]
    rw [hterm]
    exact Submodule.smul_mem T _ (hgen a (Sum.inr i))
  have hdelta (e : E) : delta e ∈ T := by
    rw [delta_factor W e,mul_sub]
    exact Submodule.sub_mem T (hgen e.val.1 (Sum.inl e.val.2.1))
      (hmul e.val.1 ⟨_,hBD e⟩)
  have hsub : Submodule.span ℝ (Set.range (delta (E := E))) ≤ T :=
    Submodule.span_le.mpr (by rintro _ ⟨e,rfl⟩; exact hdelta e)
  have hdim := Submodule.finrank_mono hsub
  rw [finrank_span_eq_card delta_independent] at hdim
  letI : Fintype (Set.range gen) := Fintype.ofFinite _
  have hT := finrank_span_le_card (R := ℝ) (Set.range gen)
  rw [Set.toFinset_range] at hT
  have hg : (Finset.univ.image gen).card ≤ Fintype.card (A × Sum B (Fin (Module.finrank ℝ S))) := by
    simpa using (Finset.card_image_le (s := Finset.univ) (f := gen))
  exact hdim.trans (hT.trans (hg.trans_eq (by simp)))

theorem relation_rank_bound {R C F : Type*} [Fintype R] [Fintype C] [Fintype F]
    (M : Matrix R C ℝ) (V : Matrix C F ℝ) (h : M*V=0) :
    V.rank + M.rank ≤ Fintype.card C := by
  have hker : V.mulVecLin.range ≤ M.mulVecLin.ker := by
    rintro x ⟨v,rfl⟩
    change M.mulVec (V.mulVec v)=0
    rw [Matrix.mulVec_mulVec,h,Matrix.zero_mulVec]
  have hdim := Submodule.finrank_mono hker
  have hr := LinearMap.finrank_range_add_finrank_ker M.mulVecLin
  rw [Module.finrank_pi] at hr
  change V.rank ≤ Module.finrank ℝ M.mulVecLin.ker at hdim
  change M.rank + Module.finrank ℝ M.mulVecLin.ker = _ at hr
  omega

theorem relation_span_bound {R C F : Type*} [Fintype R] [Fintype C] [Fintype F]
    (M : Matrix R C ℝ) (V : Matrix C F ℝ) (h : M*V=0) :
    Module.finrank ℝ (Submodule.span ℝ (Set.range V.row)) + M.rank ≤ Fintype.card C := by
  rw [← Matrix.rank_eq_finrank_span_row]
  exact relation_rank_bound M V h

section Gram
variable {R C : Type*} [Fintype R] [Fintype C]

noncomputable def indicator (M : Matrix R C ℝ) (r : R) (i : C) : ℝ := by
  classical exact if M r i=0 then 0 else 1

noncomputable def degree (M : Matrix R C ℝ) (i : C) : ℝ := ∑ r, indicator M r i
noncomputable def meeting (M : Matrix R C ℝ) (i j : C) : ℝ :=
  ∑ r, indicator M r i * indicator M r j

noncomputable def normalized (M : Matrix R C ℝ) : Matrix R C ℝ :=
  fun r i => M r i / Real.sqrt (degree M i)

noncomputable def gram (M : Matrix R C ℝ) : Matrix C C ℝ := (normalized M).transpose * normalized M

omit [Fintype R] [Fintype C] in
theorem indicator_nonneg (M : Matrix R C ℝ) (r : R) (i : C) : 0 ≤ indicator M r i := by
  unfold indicator; split <;> norm_num

omit [Fintype R] [Fintype C] in
theorem indicator_sq (M : Matrix R C ℝ) (r : R) (i : C) :
    indicator M r i^2=indicator M r i := by unfold indicator; split <;> norm_num

omit [Fintype C] in
theorem meeting_nonneg (M : Matrix R C ℝ) (i j : C) : 0 ≤ meeting M i j :=
  Finset.sum_nonneg (fun r _ => mul_nonneg (indicator_nonneg M r i) (indicator_nonneg M r j))

theorem normalized_rank (M : Matrix R C ℝ) (h : ∀ i, 0 < degree M i) :
    (normalized M).rank = M.rank := by
  classical
  have he1 : normalized M = M * Matrix.diagonal (fun i => (Real.sqrt (degree M i))⁻¹) := by
    ext r i
    rw [Matrix.mul_diagonal]
    exact div_eq_mul_inv _ _
  have he2 : M = normalized M * Matrix.diagonal (fun i => Real.sqrt (degree M i)) := by
    ext r i
    rw [Matrix.mul_diagonal]
    unfold normalized
    exact (div_mul_cancel₀ _ (ne_of_gt (Real.sqrt_pos.mpr (h i)))).symm
  apply le_antisymm
  · calc
      _ = (M * Matrix.diagonal (fun i => (Real.sqrt (degree M i))⁻¹)).rank := congrArg Matrix.rank he1
      _ ≤ _ := Matrix.rank_mul_le_left M _
  · calc
      _ = (normalized M * Matrix.diagonal (fun i => Real.sqrt (degree M i))).rank := congrArg Matrix.rank he2
      _ ≤ _ := Matrix.rank_mul_le_left (normalized M) _

theorem gram_rank (M : Matrix R C ℝ) (h : ∀ i, 0 < degree M i) :
    (gram M).rank = M.rank := by
  rw [gram,Matrix.rank_transpose_mul_self,normalized_rank M h]

omit [Fintype C] in
theorem gram_entry (M : Matrix R C ℝ) (i j : C) :
    gram M i j = (∑ r, M r i*M r j)/(Real.sqrt (degree M i)*Real.sqrt (degree M j)) := by
  unfold gram
  rw [Matrix.mul_apply,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro r hr
  simp [normalized,div_mul_div_comm]

omit [Fintype C] in
theorem gram_diagonal (M : Matrix R C ℝ) (h : ∀ i, 0 < degree M i)
    (hentry : ∀ r i, M r i = -1 ∨ M r i=0 ∨ M r i=1) (i : C) :
    gram M i i = 1 := by
  rw [gram_entry,← pow_two,Real.sq_sqrt (h i).le]
  have hh (r : R) : M r i*M r i=indicator M r i := by
    rcases hentry r i with hh | hh | hh <;> simp [indicator,hh]
  simp_rw [hh]
  exact div_self (ne_of_gt (h i))

omit [Fintype C] in
theorem gram_entry_bound (M : Matrix R C ℝ) (k : ℝ) (hk : 0 < k)
    (hd : ∀ i, k ≤ degree M i)
    (hentry : ∀ r i, M r i = -1 ∨ M r i=0 ∨ M r i=1) (i j : C) :
    |gram M i j| ≤ meeting M i j/k := by
  have habs (r : R) (i : C) : |M r i|=indicator M r i := by
    rcases hentry r i with hh | hh | hh <;> simp [indicator,hh]
  have hsum := Finset.abs_sum_le_sum_abs (fun r : R => M r i*M r j) Finset.univ
  simp_rw [abs_mul,habs] at hsum
  have hs : 0 < Real.sqrt k := Real.sqrt_pos.mpr hk
  have hi : 0 < Real.sqrt (degree M i) := hs.trans_le (Real.sqrt_le_sqrt (hd i))
  have hj : 0 < Real.sqrt (degree M j) := hs.trans_le (Real.sqrt_le_sqrt (hd j))
  have hprod : k ≤ Real.sqrt (degree M i)*Real.sqrt (degree M j) := by
    have hh := mul_le_mul (Real.sqrt_le_sqrt (hd i)) (Real.sqrt_le_sqrt (hd j)) hs.le hi.le
    rwa [← pow_two,Real.sq_sqrt hk.le] at hh
  rw [gram_entry,abs_div,abs_of_nonneg (mul_pos hi hj).le]
  exact (div_le_div_of_nonneg_right hsum (mul_pos hi hj).le).trans (div_le_div_of_nonneg_left (meeting_nonneg M i j) hk hprod)

variable [DecidableEq C]
omit [Fintype R] in
theorem row_ordered_pairs (M : Matrix R C ℝ) (r : R) (hrow : ∑ i, indicator M r i ≤ 4) :
    ∑ i, ∑ j : C, (if i=j then 0 else indicator M r i*indicator M r j) ≤ 12 := by
  classical
  let S := ∑ i, indicator M r i
  have hS : 0 ≤ S := Finset.sum_nonneg (fun i _ => indicator_nonneg M r i)
  have hsum (i : C) : ∑ j : C, (if i=j then 0 else indicator M r i*indicator M r j) =
      indicator M r i*S-indicator M r i := by
    have hterm (j : C) : (if i=j then 0 else indicator M r i*indicator M r j) =
        indicator M r i*indicator M r j - (if i=j then indicator M r i else 0) := by
      by_cases h : i=j
      · subst j; simp [← pow_two,indicator_sq]
      · simp [h]
    simp_rw [hterm]
    rw [Finset.sum_sub_distrib,← Finset.mul_sum]
    simp [S]
  simp_rw [hsum]
  rw [Finset.sum_sub_distrib,← Finset.sum_mul]
  change S*S-S ≤ 12
  nlinarith [mul_nonneg (show 0 ≤ 4-S by linarith) (show 0 ≤ S+3 by linarith)]

theorem total_meeting (M : Matrix R C ℝ) (hrow : ∀ r, ∑ i, indicator M r i ≤ 4) :
    ∑ i, ∑ j : C, (if i=j then 0 else meeting M i j) ≤ 12*(Fintype.card R:ℝ) := by
  classical
  have hterm (i j : C) : (if i=j then 0 else meeting M i j) =
      ∑ r, if i=j then 0 else indicator M r i*indicator M r j := by
    by_cases h : i=j <;> simp [h,meeting]
  simp_rw [hterm]
  calc
    _ = ∑ i : C, ∑ r : R, ∑ j : C, if i=j then 0 else indicator M r i*indicator M r j := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [Finset.sum_comm]
    _ = ∑ r : R, ∑ i : C, ∑ j : C, if i=j then 0 else indicator M r i*indicator M r j := Finset.sum_comm
    _ ≤ ∑ r : R, (12:ℝ) := Finset.sum_le_sum (fun r _ => row_ordered_pairs M r (hrow r))
    _ = _ := by simp [mul_comm]

noncomputable def offSquare (M : Matrix R C ℝ) : ℝ := by
  exact ∑ i, ∑ j : C, if i=j then 0 else (gram M i j)^2

theorem gram_offsquare_bound (M : Matrix R C ℝ) (k c0 : ℝ) (hk : 0 < k) (hc : 0 ≤ c0)
    (hd : ∀ i, k ≤ degree M i)
    (hentry : ∀ r i, M r i = -1 ∨ M r i=0 ∨ M r i=1)
    (hrow : ∀ r, ∑ i, indicator M r i ≤ 4)
    (hco : ∀ i j, i≠j → meeting M i j ≤ c0) :
    offSquare M ≤ 12*c0*(Fintype.card R:ℝ)/k^2 := by
  classical
  unfold offSquare
  have hpoint (i j : C) : (if i=j then 0 else (gram M i j)^2) ≤
      (c0/k^2) * (if i=j then 0 else meeting M i j) := by
    by_cases h : i=j
    · simp [h]
    · simp only [if_neg h]
      have hG := gram_entry_bound M k hk hd hentry i j
      have hsq := pow_le_pow_left₀ (abs_nonneg _) hG 2
      rw [sq_abs,div_pow] at hsq
      have hmul := mul_le_mul_of_nonneg_left (hco i j h) (meeting_nonneg M i j)
      calc
        _ ≤ (meeting M i j)^2/k^2 := hsq
        _ ≤ (meeting M i j*c0)/k^2 := div_le_div_of_nonneg_right (by nlinarith) (sq_nonneg _)
        _ = _ := by ring
  calc
    _ ≤ ∑ i, ∑ j : C, (c0/k^2)*(if i=j then 0 else meeting M i j) :=
      Finset.sum_le_sum (fun i _ => Finset.sum_le_sum (fun j _ => hpoint i j))
    _ = (c0/k^2)*(∑ i, ∑ j : C, if i=j then 0 else meeting M i j) := by simp [Finset.mul_sum]
    _ ≤ (c0/k^2)*(12*(Fintype.card R:ℝ)) := mul_le_mul_of_nonneg_left (total_meeting M hrow) (by positivity)
    _ = _ := by ring

omit [Fintype C] [DecidableEq C] in
theorem gram_symmetric (M : Matrix R C ℝ) : (gram M).transpose=gram M := by
  unfold gram
  rw [Matrix.transpose_mul,Matrix.transpose_transpose]

omit [DecidableEq C] in
theorem gram_trace (M : Matrix R C ℝ) (h : ∀ i, 0 < degree M i)
    (hentry : ∀ r i, M r i = -1 ∨ M r i=0 ∨ M r i=1) :
    (gram M).trace = (Fintype.card C:ℝ) := by
  unfold Matrix.trace
  simp_rw [Matrix.diag_apply,gram_diagonal M h hentry]
  simp

theorem gram_trace_square (M : Matrix R C ℝ) (h : ∀ i, 0 < degree M i)
    (hentry : ∀ r i, M r i = -1 ∨ M r i=0 ∨ M r i=1) :
    (gram M*gram M).trace = (Fintype.card C:ℝ)+offSquare M := by
  have hsym (i j : C) : gram M j i=gram M i j := congrArg (fun m : Matrix C C ℝ => m i j) (gram_symmetric M)
  unfold Matrix.trace offSquare
  simp_rw [Matrix.diag_apply,Matrix.mul_apply,hsym,← pow_two]
  have he (i j : C) : (gram M i j)^2 = (if i=j then 1 else 0) + (if i=j then 0 else (gram M i j)^2) := by
    by_cases hh : i=j
    · subst j; simp [gram_diagonal M h hentry]
    · simp [hh]
  have heq : (∑ i : C, ∑ j : C, (gram M i j)^2) =
      ∑ i : C, ∑ j : C, ((if i=j then 1 else 0) + (if i=j then 0 else (gram M i j)^2)) := by
    apply Finset.sum_congr rfl
    intro i hi
    apply Finset.sum_congr rfl
    intro j hj
    exact he i j
  rw [heq]
  simp_rw [Finset.sum_add_distrib]
  have hsum (i : C) : (∑ j : C, if i=j then (1:ℝ) else 0) = 1 := by simp
  simp_rw [hsum]
  simp

-- A real symmetric matrix's orthogonal diagonalization is the sole spectral
-- input. The trace/rank consequences below are checked as exact matrices.
theorem diagonalization_moments (G U : Matrix C C ℝ) (ev : C → ℝ)
    (hU : U.transpose*U=1) (hG : G=U*Matrix.diagonal ev*U.transpose) :
    G.rank = (Finset.univ.filter fun i => ev i≠0).card ∧
    G.trace = ∑ i, ev i ∧ (G*G).trace = ∑ i, (ev i)^2 := by
  classical
  have hdiag : Matrix.diagonal ev=U.transpose*G*U := by
    rw [hG]
    calc
      _ = (U.transpose*U)*Matrix.diagonal ev*(U.transpose*U) := by rw [hU,Matrix.one_mul,Matrix.mul_one]
      _ = _ := by noncomm_ring
  have hr : G.rank=(Matrix.diagonal ev).rank := by
    apply le_antisymm
    · rw [hG]
      exact (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)
    · calc
        _ = (U.transpose*G*U).rank := congrArg Matrix.rank hdiag
        _ ≤ _ := (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)
  have ht (d : C→ℝ) : (U*Matrix.diagonal d*U.transpose).trace = ∑ i, d i := by
    rw [Matrix.trace_mul_comm (U*Matrix.diagonal d) U.transpose,← Matrix.mul_assoc,hU,Matrix.one_mul,Matrix.trace_diagonal]
  have hsq : G*G=U*Matrix.diagonal (fun i => ev i*ev i)*U.transpose := by
    rw [hG]
    calc
      _ = U*Matrix.diagonal ev*(U.transpose*U)*Matrix.diagonal ev*U.transpose := by noncomm_ring
      _ = U*(Matrix.diagonal ev*Matrix.diagonal ev)*U.transpose := by rw [hU,Matrix.mul_one,Matrix.mul_assoc U]
      _ = _ := by rw [Matrix.diagonal_mul_diagonal]
  refine ⟨?_,?_,?_⟩
  · rw [hr,Matrix.rank_diagonal]
    exact Fintype.card_subtype _
  · rw [hG]; exact ht ev
  · rw [hsq,ht]; simp [pow_two]

theorem gram_nullity_of_diagonalization (M : Matrix R C ℝ) (U : Matrix C C ℝ) (ev : C→ℝ)
    (hU : U.transpose*U=1) (hG : gram M=U*Matrix.diagonal ev*U.transpose)
    (h : ∀ i, 0 < degree M i) (hentry : ∀ r i, M r i = -1 ∨ M r i=0 ∨ M r i=1) :
    (Fintype.card C:ℝ)-(M.rank:ℝ) ≤ offSquare M := by
  classical
  obtain ⟨hr,ht,hs⟩ := diagonalization_moments (gram M) U ev hU hG
  rw [gram_rank M h] at hr
  rw [gram_trace M h hentry] at ht
  rw [gram_trace_square M h hentry] at hs
  let T : Finset C := Finset.univ.filter fun i => ev i≠0
  have hT : T.card = M.rank := hr.symm
  have hsum : ∑ i ∈ T, ev i = (Fintype.card C:ℝ) := by
    rw [ht]
    unfold T
    rw [Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro i hi
    by_cases hz : ev i=0 <;> simp [hz]
  have hsumsq : ∑ i ∈ T, ev i^2 = (Fintype.card C:ℝ)+offSquare M := by
    rw [hs]
    unfold T
    rw [Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro i hi
    by_cases hz : ev i=0 <;> simp [hz]
  have hcs := Finset.sum_mul_sq_le_sq_mul_sq T (fun _ => (1:ℝ)) ev
  simp only [one_mul,one_pow,Finset.sum_const,nsmul_eq_mul,mul_one,hsum,hsumsq,hT] at hcs
  have hrank : M.rank ≤ Fintype.card C := M.rank_le_card_width
  have hZ : 0 ≤ offSquare M := by
    unfold offSquare
    apply Finset.sum_nonneg
    intro i hi
    apply Finset.sum_nonneg
    intro j hj
    split <;> positivity
  by_cases hN : Fintype.card C=0
  · simp [hN] at hrank ⊢
    simpa [hrank] using hZ
  · have hN' : (0:ℝ)<Fintype.card C := by exact_mod_cast Nat.pos_of_ne_zero hN
    have hrcast : (M.rank:ℝ) ≤ Fintype.card C := by exact_mod_cast hrank
    have hm := mul_le_mul_of_nonneg_right hrcast hZ
    have hfinal : (Fintype.card C:ℝ)*((Fintype.card C:ℝ)-(M.rank:ℝ)-offSquare M) ≤ 0 := by nlinarith
    by_contra! hh
    have hbad := mul_pos hN' (show 0 < (Fintype.card C:ℝ)-(M.rank:ℝ)-offSquare M by linarith)
    linarith

theorem design_nullity (M : Matrix R C ℝ) (U : Matrix C C ℝ) (ev : C→ℝ)
    (hU : U.transpose*U=1) (hG : gram M=U*Matrix.diagonal ev*U.transpose)
    (k c0 : ℝ) (hk : 0 < k) (hc : 0 ≤ c0)
    (hd : ∀ i, k ≤ degree M i)
    (hentry : ∀ r i, M r i = -1 ∨ M r i=0 ∨ M r i=1)
    (hrow : ∀ r, ∑ i, indicator M r i ≤ 4)
    (hco : ∀ i j, i≠j → meeting M i j ≤ c0) :
    (Fintype.card C:ℝ)-(M.rank:ℝ) ≤ 12*c0*(Fintype.card R:ℝ)/k^2 :=
  (gram_nullity_of_diagonalization M U ev hU hG (fun i => hk.trans_le (hd i)) hentry).trans
    (gram_offsquare_bound M k c0 hk hc hd hentry hrow hco)

end Gram

theorem pair_design_bound {A B C D R J : Type*} [Fintype A] [Fintype B]
    [Fintype R] [Fintype J] [DecidableEq J]
    {E : Set (Quad A B C D)} [Fintype E] (W : Witnesses E)
    (M : Matrix R J ℝ) (V : Matrix J E ℝ)
    (U : Matrix J J ℝ) (ev : J→ℝ)
    (hU : U.transpose*U=1) (hG : gram M=U*Matrix.diagonal ev*U.transpose)
    (hMV : M*V=0)
    (hBD : ∀ e : E, ∃ j : J, V.row j=columnB W e.val.2.1*columnD W e.val.2.2.2)
    (k c0 : ℝ) (hk : 0 < k) (hc : 0 ≤ c0)
    (hd : ∀ j, k ≤ degree M j)
    (hentry : ∀ r j, M r j = -1 ∨ M r j=0 ∨ M r j=1)
    (hrow : ∀ r, ∑ j, indicator M r j ≤ 4)
    (hco : ∀ i j, i≠j → meeting M i j ≤ c0) :
    (Fintype.card E:ℝ) ≤ (Fintype.card A:ℝ)*
      ((Fintype.card B:ℝ)+12*c0*(Fintype.card R:ℝ)/k^2) := by
  let S := Submodule.span ℝ (Set.range V.row)
  have hmem (e : E) : columnB W e.val.2.1*columnD W e.val.2.2.2 ∈ S :=
    Submodule.subset_span (hBD e)
  have hdim := pair_span_dimension W S hmem
  have hrank := relation_span_bound M V hMV
  have hnull := design_nullity M U ev hU hG k c0 hk hc hd hentry hrow hco
  have hrank' : (Module.finrank ℝ S:ℝ)+(M.rank:ℝ) ≤ Fintype.card J := by exact_mod_cast hrank
  have hS : (Module.finrank ℝ S:ℝ) ≤ 12*c0*(Fintype.card R:ℝ)/k^2 := by linarith
  have hdim' : (Fintype.card E:ℝ) ≤ (Fintype.card A:ℝ)*
      ((Fintype.card B:ℝ)+Module.finrank ℝ S) := by exact_mod_cast hdim
  exact hdim'.trans (mul_le_mul_of_nonneg_left (add_le_add_right hS _) (by positivity))

theorem five_halves_class_arithmetic (m n r f : ℝ) (hm : 0 < m) (hn : 0 < n)
    (hr : r ≤ 2*m) (hf : m/2 ≤ f)
    (hbound : f ≤ n*(n+48*r/(m/(12*n^2))^2)) :
    m ≤ 4*n^2 + Real.sqrt (55296*n^5) := by
  have hk : 0 < m/(12*n^2) := by positivity
  have hmul := mul_le_mul_of_nonneg_left hr (show 0 ≤ (48:ℝ) by norm_num)
  have hdiv := div_le_div_of_nonneg_right hmul (sq_nonneg (m/(12*n^2)))
  have htmp : 48*(2*m)/(m/(12*n^2))^2=13824*n^4/m := by
    field_simp; ring
  rw [htmp] at hdiv
  have hn' := mul_le_mul_of_nonneg_left (add_le_add_right hdiv n) hn.le
  have hff : m/2 ≤ n*(n+13824*n^4/m) := hf.trans (hbound.trans hn')
  have hh := (le_div_iff₀ hm).mp (show m/2-n^2 ≤ 13824*n^5/m by
    have he : n*(n+13824*n^4/m)=n^2+13824*n^5/m := by ring
    rw [he] at hff
    linarith)
  by_cases hsmall : m ≤ 4*n^2
  · linarith [Real.sqrt_nonneg (55296*n^5)]
  · have hbig : 4*n^2 < m := lt_of_not_ge hsmall
    have hprod := mul_le_mul_of_nonneg_right (show n^2 ≤ m/4 by linarith) hm.le
    have hs : m^2 ≤ 55296*n^5 := by nlinarith
    have hx : 0 ≤ 55296*n^5 := by positivity
    have hfin := (Real.le_sqrt hm.le hx).mpr hs
    linarith [sq_nonneg n]

theorem retained_class_bound {A B C D R J : Type*} [Fintype A] [Fintype B]
    [Fintype R] [Fintype J] [DecidableEq J]
    {E : Set (Quad A B C D)} [Fintype E] (W : Witnesses E)
    (M : Matrix R J ℝ) (V : Matrix J E ℝ)
    (U : Matrix J J ℝ) (ev : J→ℝ)
    (hU : U.transpose*U=1) (hG : gram M=U*Matrix.diagonal ev*U.transpose)
    (hMV : M*V=0)
    (hBD : ∀ e : E, ∃ j : J, V.row j=columnB W e.val.2.1*columnD W e.val.2.2.2)
    (m n : ℝ) (hm : 0 < m) (hn : 0 < n)
    (ha : (Fintype.card A:ℝ) ≤ n) (hb : (Fintype.card B:ℝ) ≤ n)
    (hr : (Fintype.card R:ℝ) ≤ 2*m) (hf : m/2 ≤ (Fintype.card E:ℝ))
    (hd : ∀ j, m/(12*n^2) ≤ degree M j)
    (hentry : ∀ r j, M r j = -1 ∨ M r j=0 ∨ M r j=1)
    (hrow : ∀ r, ∑ j, indicator M r j ≤ 4)
    (hco : ∀ i j, i≠j → meeting M i j ≤ 4) :
    m ≤ 4*n^2+Real.sqrt (55296*n^5) := by
  have hk : 0 < m/(12*n^2) := by positivity
  have hdim := pair_design_bound W M V U ev hU hG hMV hBD (m/(12*n^2)) 4 hk
    (by norm_num) hd hentry hrow hco
  have hdim' : (Fintype.card E:ℝ) ≤ (Fintype.card A:ℝ)*
      ((Fintype.card B:ℝ)+48*(Fintype.card R:ℝ)/(m/(12*n^2))^2) := by norm_num at hdim ⊢; exact hdim
  have hnn : 0 ≤ (Fintype.card B:ℝ)+48*(Fintype.card R:ℝ)/(m/(12*n^2))^2 := by positivity
  have hlast := mul_le_mul ha (add_le_add_left hb _) hnn hn.le
  exact five_halves_class_arithmetic m n (Fintype.card R:ℝ) (Fintype.card E:ℝ) hm hn hr hf
    (hdim'.trans hlast)

end NRD181FiveHalves

#print axioms NRD181FiveHalves.P_exact
#print axioms NRD181FiveHalves.target_implies_Q
#print axioms NRD181FiveHalves.conditional_violation
#print axioms NRD181FiveHalves.pair_sums
#print axioms NRD181FiveHalves.target_product_one
#print axioms NRD181FiveHalves.other_product_zero
#print axioms NRD181FiveHalves.three_abd
#print axioms NRD181FiveHalves.three_acd
#print axioms NRD181FiveHalves.three_bcd
#print axioms NRD181FiveHalves.label_switch
#print axioms NRD181FiveHalves.common_triple_zero
#print axioms NRD181FiveHalves.unique_abd
#print axioms NRD181FiveHalves.unique_acd
#print axioms NRD181FiveHalves.unique_bcd
#print axioms NRD181FiveHalves.repeated_triples_disjoint
#print axioms NRD181FiveHalves.pair_vector_sums
#print axioms NRD181FiveHalves.across_labels
#print axioms NRD181FiveHalves.delta_factor
#print axioms NRD181FiveHalves.delta_independent
#print axioms NRD181FiveHalves.pair_span_dimension
#print axioms NRD181FiveHalves.relation_rank_bound
#print axioms NRD181FiveHalves.relation_span_bound
#print axioms NRD181FiveHalves.indicator_nonneg
#print axioms NRD181FiveHalves.indicator_sq
#print axioms NRD181FiveHalves.meeting_nonneg
#print axioms NRD181FiveHalves.normalized_rank
#print axioms NRD181FiveHalves.gram_rank
#print axioms NRD181FiveHalves.gram_entry
#print axioms NRD181FiveHalves.gram_diagonal
#print axioms NRD181FiveHalves.gram_entry_bound
#print axioms NRD181FiveHalves.row_ordered_pairs
#print axioms NRD181FiveHalves.total_meeting
#print axioms NRD181FiveHalves.gram_offsquare_bound
#print axioms NRD181FiveHalves.gram_symmetric
#print axioms NRD181FiveHalves.gram_trace
#print axioms NRD181FiveHalves.gram_trace_square
#print axioms NRD181FiveHalves.diagonalization_moments
#print axioms NRD181FiveHalves.gram_nullity_of_diagonalization
#print axioms NRD181FiveHalves.design_nullity
#print axioms NRD181FiveHalves.pair_design_bound
#print axioms NRD181FiveHalves.five_halves_class_arithmetic
#print axioms NRD181FiveHalves.retained_class_bound
