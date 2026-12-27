import Mathlib.Tactic
import Mathlib.Data.Finset.Powerset
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Analysis.SpecialFunctions.Log.Basic

namespace ProjectionSwap
noncomputable section
open scoped BigOperators
open Finset
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

variable {I : Type*} [Fintype I] [DecidableEq I]

def allSets (I : Type*) [Fintype I] [DecidableEq I] (m : ℕ) : Finset (Finset I) :=
  Finset.univ.powersetCard m

def inSets (m : ℕ) (j : I) : Finset (Finset I) :=
  (allSets I m).filter (fun R=>j∈R)

def outSets (m : ℕ) (j : I) : Finset (Finset I) :=
  (allSets I m).filter (fun R=>j∉R)

def inPairs (m : ℕ) (j : I) : Finset (Finset I × I) :=
  ((inSets m j).product Finset.univ).filter (fun p=>p.2∉p.1)

def outPairs (m : ℕ) (j : I) : Finset (Finset I × I) :=
  ((outSets m j).product Finset.univ).filter (fun p=>p.2∈p.1)

def exchange (j : I) (p : Finset I × I) : Finset I × I :=
  (insert p.2 (p.1.erase j),p.2)

def unexchange (j : I) (p : Finset I × I) : Finset I × I :=
  (insert j (p.1.erase p.2),p.2)

theorem allSets_mem (m : ℕ) (R : Finset I) : R∈allSets I m ↔ R.card=m := by
  simp [allSets,Finset.mem_powersetCard]

theorem inSets_mem (m : ℕ) (j : I) (R : Finset I) :
    R∈inSets m j ↔ R.card=m ∧ j∈R := by simp [inSets,allSets_mem]

theorem outSets_mem (m : ℕ) (j : I) (R : Finset I) :
    R∈outSets m j ↔ R.card=m ∧ j∉R := by simp [outSets,allSets_mem]

theorem inPairs_mem (m : ℕ) (j : I) (p : Finset I × I) :
    p∈inPairs m j ↔ p.1.card=m ∧ j∈p.1 ∧ p.2∉p.1 := by
  simp [inPairs,inSets_mem,and_assoc]

theorem outPairs_mem (m : ℕ) (j : I) (p : Finset I × I) :
    p∈outPairs m j ↔ p.1.card=m ∧ j∉p.1 ∧ p.2∈p.1 := by
  simp [outPairs,outSets_mem,and_assoc]

theorem exchange_mem (m : ℕ) (j : I) (p : Finset I × I) (hp : p∈inPairs m j) :
    exchange j p∈outPairs m j := by
  obtain ⟨hm,hj,hh⟩ := (inPairs_mem m j p).1 hp
  have hne : p.2≠j := fun h=>hh (h ▸ hj)
  have hpos : 0<p.1.card := Finset.card_pos.mpr ⟨j,hj⟩
  rw [outPairs_mem]
  unfold exchange
  refine ⟨?_,by simp [Ne.symm hne],by simp⟩
  rw [Finset.card_insert_of_notMem (by simp [hh]),Finset.card_erase_of_mem hj]
  omega

theorem unexchange_mem (m : ℕ) (j : I) (p : Finset I × I) (hp : p∈outPairs m j) :
    unexchange j p∈inPairs m j := by
  obtain ⟨hm,hj,hh⟩ := (outPairs_mem m j p).1 hp
  have hne : p.2≠j := fun h=>hj (h ▸ hh)
  have hpos : 0<p.1.card := Finset.card_pos.mpr ⟨p.2,hh⟩
  rw [inPairs_mem]
  unfold unexchange
  refine ⟨?_,by simp,by simp [hne]⟩
  rw [Finset.card_insert_of_notMem (by simp [hj]),Finset.card_erase_of_mem hh]
  omega

theorem exchange_inverse (m : ℕ) (j : I) (p : Finset I × I) (hp : p∈inPairs m j) :
    unexchange j (exchange j p)=p := by
  obtain ⟨_,hj,hh⟩ := (inPairs_mem m j p).1 hp
  have hne : p.2≠j := fun h=>hh (h ▸ hj)
  apply Prod.ext
  · ext x
    simp [exchange,unexchange,Finset.mem_erase]
    by_cases hx : x=j
    · simp [hx,hj]
    · by_cases hp : x=p.2
      · simp [hp,hh,hx,hne]
      · simp [hx,hp]
  · rfl

theorem unexchange_inverse (m : ℕ) (j : I) (p : Finset I × I) (hp : p∈outPairs m j) :
    exchange j (unexchange j p)=p := by
  obtain ⟨_,hj,hh⟩ := (outPairs_mem m j p).1 hp
  have hne : p.2≠j := fun h=>hj (h ▸ hh)
  apply Prod.ext
  · ext x
    simp [exchange,unexchange,Finset.mem_erase]
    by_cases hx : x=j
    · simp [hx,hj,Ne.symm hne]
    · by_cases hp : x=p.2
      · simp [hp,hh,hx]
      · simp [hx,hp]
  · rfl

theorem exchange_sum (m : ℕ) (j : I) (f : Finset I × I→ℝ) :
    ∑ p∈inPairs m j,f (exchange j p)=∑ p∈outPairs m j,f p := by
  apply Finset.sum_bij' (fun p _=>exchange j p) (fun p _=>unexchange j p)
  · exact exchange_mem m j
  · exact unexchange_mem m j
  · exact exchange_inverse m j
  · exact unexchange_inverse m j
  · intros; rfl

theorem pairIn_sum (m : ℕ) (j : I) (f : Finset I→ℝ) :
    ∑ p∈inPairs m j,f p.1 =
      ((Fintype.card I-m:ℕ):ℝ)*(∑ R∈inSets m j,f R) := by
  unfold inPairs
  rw [Finset.sum_filter]
  calc
    _ = ∑ R∈inSets m j,∑ h : I,if h∉R then f R else 0 :=
      Finset.sum_product _ _ _
    _ = ∑ R∈inSets m j,((Fintype.card I-m:ℕ):ℝ)*f R := by
      apply Finset.sum_congr rfl
      intro R hR
      rw [←Finset.sum_filter]
      have hset : (Finset.univ.filter fun h : I=>h∉R)=Finset.univ\R := by ext h; simp
      rw [hset]
      have hcard : (Finset.univ\R).card=Fintype.card I-m := by
        rw [Finset.card_sdiff,Finset.inter_univ,Finset.card_univ,(inSets_mem m j R).1 hR |>.1]
      simp [hcard]
    _ = _ := (Finset.mul_sum _ _ _).symm

theorem pairOut_sum (m : ℕ) (j : I) (f : Finset I→ℝ) :
    ∑ p∈outPairs m j,f p.1 =
      (m:ℝ)*(∑ R∈outSets m j,f R) := by
  unfold outPairs
  rw [Finset.sum_filter]
  calc
    _ = ∑ R∈outSets m j,∑ h : I,if h∈R then f R else 0 :=
      Finset.sum_product _ _ _
    _ = ∑ R∈outSets m j,(m:ℝ)*f R := by
      apply Finset.sum_congr rfl
      intro R hR
      rw [←Finset.sum_filter]
      have hset : (Finset.univ.filter fun h : I=>h∈R)=R := by ext h; simp
      rw [hset]
      simp [(outSets_mem m j R).1 hR |>.1]
    _ = _ := (Finset.mul_sum _ _ _).symm

theorem conditional_card_relation (m : ℕ) (j : I) (hm : m≤Fintype.card I) :
    (Fintype.card I:ℝ)*(inSets m j).card=(m:ℝ)*(allSets I m).card := by
  have h := exchange_sum m j (fun _=>1)
  have h' : ∑ p∈inPairs m j,(1:ℝ)=∑ p∈outPairs m j,(1:ℝ) := h
  rw [pairIn_sum m j (fun _=>1),pairOut_sum m j (fun _=>1)] at h'
  simp at h'
  rw [Nat.cast_sub hm] at h'
  have hc := Finset.card_filter_add_card_filter_not (s:=allSets I m) (fun R=>j∈R)
  have hc' : ((inSets m j).card:ℝ)+(outSets m j).card=(allSets I m).card := by exact_mod_cast hc
  nlinarith [congrArg (fun x : ℝ=>(m:ℝ)*x) hc']

theorem conditional_exchange (m : ℕ) (j : I) (f : Finset I→ℝ) (d : ℝ)
    (hm : m≤Fintype.card I)
    (hs : ∀ R∈inSets m j,∀ h∉R,f R≤f (insert h (R.erase j))+d) :
    (Fintype.card I:ℝ)*(∑ R∈inSets m j,f R) ≤
      (m:ℝ)*(∑ R∈allSets I m,f R) +
      ((Fintype.card I:ℝ)-m)*(inSets m j).card*d := by
  have he : (∑ p∈inPairs m j,f p.1)≤∑ p∈inPairs m j,(f (exchange j p).1+d) := by
    apply Finset.sum_le_sum
    intro p hp
    obtain ⟨hm,hj,hh⟩ := (inPairs_mem m j p).1 hp
    exact hs p.1 ((inSets_mem m j p.1).2 ⟨hm,hj⟩) p.2 hh
  rw [Finset.sum_add_distrib,exchange_sum m j (fun p=>f p.1)] at he
  rw [pairIn_sum,pairOut_sum,pairIn_sum m j (fun _=>d)] at he
  rw [Nat.cast_sub hm] at he
  have hsplit := Finset.sum_filter_add_sum_filter_not (allSets I m) (fun R=>j∈R) f
  change (∑ R∈inSets m j,f R)+(∑ R∈outSets m j,f R)=∑ R∈allSets I m,f R at hsplit
  simp only [Finset.sum_const,nsmul_eq_mul] at he
  nlinarith [congrArg (fun x : ℝ=>(m:ℝ)*x) hsplit]

def sumIncluded (m : ℕ) (T : Finset I→I→ℝ) : ℝ :=
  ∑ R∈allSets I m,∑ j∈R,T R j

def sumAll (m : ℕ) (T : Finset I→I→ℝ) : ℝ :=
  ∑ R∈allSets I m,∑ j,T R j

def subsetMean (m : ℕ) (T : Finset I→I→ℝ) : ℝ :=
  sumIncluded m T/((allSets I m).card*(m:ℝ))

theorem included_reindex (m : ℕ) (T : Finset I→I→ℝ) :
    (∑ j : I,∑ R∈inSets m j,T R j)=sumIncluded m T := by
  unfold inSets sumIncluded
  simp_rw [Finset.sum_filter]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro R hR
  rw [←Finset.sum_filter]
  have he : (Finset.univ.filter fun j : I=>j∈R)=R := by ext j; simp
  rw [he]

theorem all_reindex (m : ℕ) (T : Finset I→I→ℝ) :
    (∑ j : I,∑ R∈allSets I m,T R j)=sumAll m T := Finset.sum_comm

theorem subset_exchange_bound (m : ℕ) (T : Finset I→I→ℝ) (d : I→ℝ)
    (hm0 : 0<m) (hm : m≤Fintype.card I)
    (hT : ∀ R∈allSets I m,∑ j,T R j=m)
    (hSwap : ∀ j R,R∈inSets m j→∀ h∉R,T R j≤T (insert h (R.erase j)) j+d j) :
    subsetMean m T ≤ (m:ℝ)/(Fintype.card I:ℝ)+
      (1-(m:ℝ)/(Fintype.card I:ℝ))*(∑ j,d j)/(Fintype.card I:ℝ) := by
  let N : ℝ := Fintype.card I
  let C : ℝ := (allSets I m).card
  have hN : 0<N := by dsimp [N]; exact_mod_cast (show 0<Fintype.card I by omega)
  have hC : 0<C := by
    dsimp [C]
    exact_mod_cast Finset.card_pos.mpr ((Finset.powersetCard_nonempty).2 (by simpa using hm))
  have hM : 0<(m:ℝ) := by exact_mod_cast hm0
  have hinCard : ∀ j : I,((inSets m j).card:ℝ)=(m:ℝ)*C/N := by
    intro j
    apply (eq_div_iff hN.ne').2
    have hh := conditional_card_relation m j hm
    change N*((inSets m j).card:ℝ)=(m:ℝ)*C at hh
    linarith
  have hlocal : ∀ j : I,N*(∑ R∈inSets m j,T R j)≤
      (m:ℝ)*(∑ R∈allSets I m,T R j)+(N-m)*((m:ℝ)*C/N)*d j := by
    intro j
    have he := conditional_exchange m j (fun R=>T R j) (d j) hm (hSwap j)
    change N*(∑ R∈inSets m j,T R j)≤(m:ℝ)*(∑ R∈allSets I m,T R j)+
      (N-m)*(inSets m j).card*d j at he
    rw [hinCard j] at he
    exact he
  have hs := Finset.sum_le_sum (s:=Finset.univ) (fun j _=>hlocal j)
  rw [←Finset.mul_sum,Finset.sum_add_distrib,←Finset.mul_sum,←Finset.mul_sum,included_reindex,all_reindex] at hs
  have ha : sumAll m T=C*m := by
    unfold sumAll
    rw [Finset.sum_congr rfl (fun R hR=>hT R hR)]
    simp [C]
  rw [ha] at hs
  change sumIncluded m T/(C*(m:ℝ))≤(m:ℝ)/N+(1-(m:ℝ)/N)*(∑ j,d j)/N
  apply (div_le_iff₀ (mul_pos hC hM)).2
  have he : ((m:ℝ)/N+(1-(m:ℝ)/N)*(∑ j,d j)/N)*(C*(m:ℝ))=
      ((m:ℝ)*(C*m)+(N-m)*((m:ℝ)*C/N)*(∑ j,d j))/N := by
    field_simp
  rw [he]
  apply (le_div_iff₀ hN).2
  linarith

section Matrices
abbrev Mat (I : Type*) := Matrix I I ℝ

def outer (v : I→ℝ) : Mat I := fun i j=>v i*v j

def unitVec (v : I→ℝ) : Prop := ∑ i,v i^2=1

def rayleigh (A : Mat I) (v : I→ℝ) : ℝ :=
  ∑ i,∑ j,A i j*v j*v i

def RayleighInterval (A : Mat I) (lo hi : ℝ) : Prop :=
  ∀ v : I→ℝ,unitVec v→lo≤rayleigh A v ∧ rayleigh A v≤hi

theorem trace_outer (v : I→ℝ) (hv : unitVec v) : Matrix.trace (outer v)=1 := by
  change (∑ i,v i*v i)=1
  simpa [unitVec,pow_two] using hv

theorem trace_outer_mul (A : Mat I) (v : I→ℝ) :
    Matrix.trace (outer v*A)=rayleigh A v := by
  rw [Matrix.trace_mul_comm]
  change (∑ i,(A*outer v) i i)=rayleigh A v
  unfold rayleigh
  simp_rw [Matrix.mul_apply,outer]
  apply Finset.sum_congr rfl
  intro i hi
  exact Finset.sum_congr rfl (fun j _=>by ring)

theorem outer_idempotent (v : I→ℝ) (hv : unitVec v) :
    outer v*outer v=outer v := by
  ext i j
  rw [Matrix.mul_apply]
  have h : (∑ k,v i*v k*(v k*v j))=(v i*v j)*(∑ k,v k^2) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun k _=>by ring)
  unfold outer
  rw [h,hv,mul_one]

theorem outer_symmetric (v : I→ℝ) : (outer v).transpose=outer v := by
  ext i j
  simp [outer,mul_comm]

theorem trace_projection_difference (A C : Mat I) (a b : I→ℝ) :
    Matrix.trace ((C-outer a)*A)-Matrix.trace ((C-outer b)*A)=
      rayleigh A b-rayleigh A a := by
  rw [Matrix.sub_mul,Matrix.sub_mul,Matrix.trace_sub,Matrix.trace_sub,trace_outer_mul,trace_outer_mul]
  ring

theorem projection_swap_interval (A C : Mat I) (a b : I→ℝ) (lo hi : ℝ)
    (ha : unitVec a) (hb : unitVec b) (hR : RayleighInterval A lo hi) :
    |Matrix.trace ((C-outer a)*A)-Matrix.trace ((C-outer b)*A)|≤hi-lo := by
  rw [trace_projection_difference,abs_le]
  obtain ⟨haL,haH⟩ := hR a ha
  obtain ⟨hbL,hbH⟩ := hR b hb
  constructor <;> linarith

-- Explicit common subspace projection minus the normalized rank-one residual.
-- When C is a projection and both range-inclusion matrix equations hold,
-- C-aaᵀ is itself symmetric idempotent with trace reduced by one.
theorem projection_remove_rankone (C : Mat I) (a : I→ℝ) (ha : unitVec a)
    (hC : C*C=C) (hs : C.transpose=C)
    (hla : C*outer a=outer a) (hra : outer a*C=outer a) :
    (C-outer a)*(C-outer a)=C-outer a ∧
      (C-outer a).transpose=C-outer a ∧
      Matrix.trace (C-outer a)=Matrix.trace C-1 := by
  refine ⟨?_,?_,?_⟩
  · rw [Matrix.sub_mul,Matrix.mul_sub,Matrix.mul_sub,hC,hla,hra,outer_idempotent a ha,sub_self,sub_zero]
  · rw [Matrix.transpose_sub,hs,outer_symmetric]
  · rw [Matrix.trace_sub,trace_outer a ha]

def traceWeight (P : Finset I→Mat I) (A : I→Mat I) (R : Finset I) (j : I) : ℝ :=
  Matrix.trace (P R*A j)

theorem traceWeight_total (P : Finset I→Mat I) (A : I→Mat I)
    (hA : (∑ j,A j)=1) (R : Finset I) :
    ∑ j,traceWeight P A R j=Matrix.trace (P R) := by
  unfold traceWeight
  rw [←Matrix.trace_sum,←Matrix.mul_sum,hA,Matrix.mul_one]

-- The source geometric premise is the common-complement minus unit residual
-- relation for each exchanged pair; the trace bound itself is not assumed.
def SwapGeometry (m : ℕ) (P : Finset I→Mat I) : Prop :=
  ∀ j R,R∈inSets m j→∀ h∉R,∃ C : Mat I,∃ a b : I→ℝ,
    unitVec a ∧ unitVec b ∧ P R=C-outer a ∧ P (insert h (R.erase j))=C-outer b

theorem matrix_subset_bound (m : ℕ) (P : Finset I→Mat I) (A : I→Mat I)
    (lo hi : I→ℝ) (hm0 : 0<m) (hm : m≤Fintype.card I)
    (hA : (∑ j,A j)=1) (hP : ∀ R∈allSets I m,Matrix.trace (P R)=m)
    (hR : ∀ j,RayleighInterval (A j) (lo j) (hi j))
    (hGeom : SwapGeometry m P) :
    subsetMean m (traceWeight P A)≤(m:ℝ)/(Fintype.card I:ℝ)+
      (1-(m:ℝ)/(Fintype.card I:ℝ))*(∑ j,(hi j-lo j))/(Fintype.card I:ℝ) := by
  apply subset_exchange_bound m (traceWeight P A) (fun j=>hi j-lo j) hm0 hm
  · intro R hR'
    rw [traceWeight_total P A hA, hP R hR']
  · intro j R hR' h hh
    obtain ⟨C,a,b,ha,hb,h1,h2⟩ := hGeom j R hR' h hh
    unfold traceWeight
    rw [h1,h2]
    have he := projection_swap_interval (A j) C a b (lo j) (hi j) ha hb (hR j)
    have hh' := (abs_le.mp he).2
    linarith

end Matrices

section Entropy
variable {Ω M : Type*}

-- Finite relative-entropy/log-sum inequality in source normalization.
theorem weighted_logsum (S : Finset Ω) (p w : Ω→ℝ)
    (hp : ∀ i∈S,0<p i) (hw : ∀ i∈S,0<w i) (hs : ∑ i∈S,p i=1) :
    (∑ i∈S,p i*Real.log (w i/p i))≤Real.log (∑ i∈S,w i) := by
  let W := ∑ i∈S,w i
  have hne : S.Nonempty := by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty.mp h,Finset.sum_empty] at hs
    norm_num at hs
  have hW : 0<W := by
    obtain ⟨i,hi⟩ := hne
    have hsum : w i≤∑ j∈S,w j := Finset.single_le_sum (fun j hj=>(hw j hj).le) hi
    exact (hw i hi).trans_le hsum
  have hpoint : ∀ i∈S,p i*(Real.log (w i/p i)-Real.log W) ≤ w i/W-p i := by
    intro i hi
    have hpi := hp i hi
    have hwi := hw i hi
    have hratio : 0<w i/p i/W := div_pos (div_pos hwi hpi) hW
    have hh := mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos hratio) hpi.le
    rw [Real.log_div (div_ne_zero hwi.ne' hpi.ne') hW.ne'] at hh
    have he : p i*(w i/p i/W-1)=w i/W-p i := by field_simp
    rw [he] at hh
    exact hh
  have hsum := Finset.sum_le_sum hpoint
  simp_rw [mul_sub] at hsum
  rw [Finset.sum_sub_distrib,Finset.sum_sub_distrib,←Finset.sum_mul,←Finset.sum_div,hs,one_mul] at hsum
  change (∑ i∈S,p i*Real.log (w i/p i))-Real.log W≤W/W-1 at hsum
  rw [div_self hW.ne'] at hsum
  linarith

theorem weighted_logMean (S : Finset Ω) (p x : Ω→ℝ)
    (hp : ∀ i∈S,0<p i) (hx : ∀ i∈S,0<x i) (hs : ∑ i∈S,p i=1) :
    (∑ i∈S,p i*Real.log (x i))≤Real.log (∑ i∈S,p i*x i) := by
  have h := weighted_logsum S p (fun i=>p i*x i) hp
    (fun i hi=>mul_pos (hp i hi) (hx i hi)) hs
  have he : (∑ i∈S,p i*Real.log ((p i*x i)/p i))=∑ i∈S,p i*Real.log (x i) := by
    apply Finset.sum_congr rfl
    intro i hi
    rw [mul_comm (p i) (x i),mul_div_cancel_right₀ _ (hp i hi).ne']
  simpa only [he] using h

theorem finite_entropy_product (S : Finset Ω) (steps : Finset M) (p : Ω→ℝ)
    (x : M→Ω→ℝ) (bound : M→ℝ) (D : ℝ)
    (hp : ∀ i∈S,0<p i) (hs : ∑ i∈S,p i=1)
    (hx : ∀ m∈steps,∀ i∈S,0<x m i)
    (hD : 0<D)
    (hchain : Real.log D≤∑ m∈steps,∑ i∈S,p i*Real.log (x m i))
    (hb : ∀ m∈steps,(∑ i∈S,p i*x m i)≤bound m) :
    D≤∏ m∈steps,bound m := by
  have hne : S.Nonempty := by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty.mp h,Finset.sum_empty] at hs
    norm_num at hs
  have hmean : ∀ m∈steps,0<∑ i∈S,p i*x m i := by
    intro m hm
    obtain ⟨i,hi⟩ := hne
    exact (mul_pos (hp i hi) (hx m hm i hi)).trans_le
      (Finset.single_le_sum (fun j hj=>mul_nonneg (hp j hj).le (hx m hm j hj).le) hi)
  have hbound : ∀ m∈steps,0<bound m := fun m hm=>(hmean m hm).trans_le (hb m hm)
  have h : Real.log D≤∑ m∈steps,Real.log (bound m) :=
    hchain.trans (Finset.sum_le_sum (fun m hm=>
      (weighted_logMean S p (x m) hp (hx m hm) hs).trans (Real.log_le_log (hmean m hm) (hb m hm))))
  rw [←Real.log_prod (fun m hm=>(hbound m hm).ne')] at h
  have hprod : 0<∏ m∈steps,bound m := Finset.prod_pos hbound
  exact (Real.log_le_log_iff hD hprod).1 h

theorem gibbs_logsum_identity (S : Finset Ω) (w : Ω→ℝ)
    (hw : ∀ i∈S,0<w i) (hne : S.Nonempty) :
    let D := ∑ i∈S,w i
    let p := fun i=>w i/D
    (0<D) ∧ (∑ i∈S,p i=1) ∧
      (∑ i∈S,p i*Real.log (w i/p i))=Real.log D := by
  dsimp only
  let D := ∑ i∈S,w i
  obtain ⟨i,hi⟩ := hne
  have hD : 0<D := (hw i hi).trans_le (Finset.single_le_sum (fun i hi=>(hw i hi).le) hi)
  have hp : ∑ i∈S,w i/D=1 := by rw [←Finset.sum_div]; exact div_self hD.ne'
  refine ⟨hD,hp,?_⟩
  have he : (∑ i∈S,(w i/D)*Real.log (w i/(w i/D)))=∑ i∈S,(w i/D)*Real.log D := by
    apply Finset.sum_congr rfl
    intro j hj
    rw [show w j/(w j/D)=D by field_simp [(hw j hj).ne']]
  rw [he,←Finset.sum_mul,hp,one_mul]

end Entropy

section Reveal

def revealPairs (m : ℕ) : Finset (Finset I × I) :=
  ((allSets I m).product Finset.univ).filter (fun p=>p.2∈p.1)

theorem revealPairs_mem (m : ℕ) (p : Finset I × I) :
    p∈revealPairs m ↔ p.1∈allSets I m ∧ p.2∈p.1 := by simp [revealPairs]

theorem revealPairs_sum (m : ℕ) (T : Finset I→I→ℝ) :
    ∑ p∈revealPairs m,T p.1 p.2 = sumIncluded m T := by
  unfold revealPairs sumIncluded
  rw [Finset.sum_filter]
  calc
    _ = ∑ R∈allSets I m,∑ j : I,if j∈R then T R j else 0 := Finset.sum_product _ _ _
    _ = _ := by
      apply Finset.sum_congr rfl
      intro R hR
      rw [←Finset.sum_filter]
      have he : (Finset.univ.filter fun j : I=>j∈R)=R := by ext j; simp
      rw [he]

theorem revealPairs_card (m : ℕ) :
    (revealPairs (I:=I) m).card=(allSets I m).card*m := by
  have h := revealPairs_sum (I:=I) m (fun _ _=>1)
  unfold sumIncluded at h
  simp only [Finset.sum_const,nsmul_eq_mul,mul_one] at h
  rw [Finset.sum_congr rfl (fun R hR=>by rw [(allSets_mem m R).1 hR])] at h
  simp only [Finset.sum_const,nsmul_eq_mul] at h
  exact_mod_cast h

def logSubsetMean (m : ℕ) (T : Finset I→I→ℝ) : ℝ :=
  sumIncluded m (fun R j=>Real.log (T R j))/((allSets I m).card*(m:ℝ))

theorem logSubsetMean_le (m : ℕ) (T : Finset I→I→ℝ) (hm0 : 0<m)
    (hm : m≤Fintype.card I)
    (hpos : ∀ R∈allSets I m,∀ j∈R,0<T R j) :
    logSubsetMean m T≤Real.log (subsetMean m T) := by
  let S := revealPairs (I:=I) m
  let C : ℝ := S.card
  have hcard : C=((allSets I m).card:ℝ)*(m:ℝ) := by
    dsimp [C,S]
    rw [revealPairs_card,Nat.cast_mul]
  have hC0 : 0<C := by
    rw [hcard]
    apply mul_pos
    · exact_mod_cast Finset.card_pos.mpr ((Finset.powersetCard_nonempty).2 (by simpa using hm))
    · exact_mod_cast hm0
  let p : Finset I × I→ℝ := fun _=>1/C
  have hp : ∀ i∈S,0<p i := fun _ _=>one_div_pos.mpr hC0
  have hs : ∑ i∈S,p i=1 := by
    simp [p,C]
    exact div_self hC0.ne'
  have h := weighted_logMean S p (fun x=>T x.1 x.2) hp
    (fun x hx=>hpos x.1 ((revealPairs_mem m x).1 hx).1 x.2 ((revealPairs_mem m x).1 hx).2) hs
  unfold p at h
  rw [←Finset.mul_sum,←Finset.mul_sum] at h
  have hleft : (1/C)*(∑ i∈S,Real.log (T i.1 i.2))=logSubsetMean m T := by
    unfold logSubsetMean
    change (1/C)*(∑ i∈revealPairs m,Real.log (T i.1 i.2))=_
    rw [revealPairs_sum m (fun R j=>Real.log (T R j)),←hcard]
    ring
  have hright : (1/C)*(∑ i∈S,T i.1 i.2)=subsetMean m T := by
    unfold subsetMean
    change (1/C)*(∑ i∈revealPairs m,T i.1 i.2)=_
    rw [revealPairs_sum,←hcard]
    ring
  rw [hleft,hright] at h
  exact h

end Reveal


section Product

def harmonic (n : ℕ) : ℝ := ∑ i∈Finset.range n,1/((i:ℝ)+1)

def factor (n : ℕ) (delta : ℝ) (i : ℕ) : ℝ :=
  ((i:ℝ)+1)/n+(1-((i:ℝ)+1)/n)*delta/n

theorem factor_decomposition (n i : ℕ) (hn : 0<n) (delta : ℝ) :
    factor n delta i =
      (((i:ℝ)+1)/n)*(1+delta*(1/((i:ℝ)+1)-1/(n:ℝ))) := by
  unfold factor
  have hN : (n:ℝ)≠0 := by exact_mod_cast (Nat.ne_of_gt hn)
  have hI : (i:ℝ)+1≠0 := by positivity
  field_simp

theorem harmonic_factor_bound (n : ℕ) (hn : 0<n) (delta alpha : ℝ)
    (hd : 0≤delta) (hda : delta≤alpha) :
    (∏ i∈Finset.range n,factor n delta i)≤
      (∏ i∈Finset.range n,((i:ℝ)+1)/n)*Real.exp (alpha*(harmonic n-1)) := by
  have hN : 0<(n:ℝ) := by exact_mod_cast hn
  have hpoint : ∀ i∈Finset.range n,factor n delta i≤
      (((i:ℝ)+1)/n)*Real.exp (alpha*(1/((i:ℝ)+1)-1/(n:ℝ))) := by
    intro i hi
    have hI : 0<(i:ℝ)+1 := by positivity
    have hL : (i:ℝ)+1≤(n:ℝ) := by exact_mod_cast (show i+1≤n by exact Finset.mem_range.mp hi)
    have hnon : 0≤1/((i:ℝ)+1)-1/(n:ℝ) := sub_nonneg.mpr (one_div_le_one_div_of_le hI hL)
    rw [factor_decomposition n i hn delta]
    apply mul_le_mul_of_nonneg_left _ (div_nonneg hI.le hN.le)
    have hh := Real.add_one_le_exp (alpha*(1/((i:ℝ)+1)-1/(n:ℝ)))
    have hd' := mul_le_mul_of_nonneg_right hda hnon
    linarith
  have hprod := Finset.prod_le_prod
    (fun i hi=>by
      rw [factor_decomposition n i hn delta]
      have hI : 0<(i:ℝ)+1 := by positivity
      have hL : (i:ℝ)+1≤(n:ℝ) := by exact_mod_cast (show i+1≤n by exact Finset.mem_range.mp hi)
      have hnon : 0≤1/((i:ℝ)+1)-1/(n:ℝ) := sub_nonneg.mpr (one_div_le_one_div_of_le hI hL)
      exact mul_nonneg (div_nonneg hI.le hN.le) (by have := mul_nonneg hd hnon; linarith)) hpoint
  rw [Finset.prod_mul_distrib,←Real.exp_sum,←Finset.mul_sum,Finset.sum_sub_distrib] at hprod
  have hconst : ∑ i∈Finset.range n,(1/(n:ℝ))=1 := by
    simp only [Finset.sum_const,Finset.card_range,nsmul_eq_mul]
    field_simp
  rw [hconst] at hprod
  unfold harmonic
  exact hprod

end Product
end
end ProjectionSwap




#print axioms ProjectionSwap.allSets
#print axioms ProjectionSwap.inSets
#print axioms ProjectionSwap.outSets
#print axioms ProjectionSwap.inPairs
#print axioms ProjectionSwap.outPairs
#print axioms ProjectionSwap.exchange
#print axioms ProjectionSwap.unexchange
#print axioms ProjectionSwap.allSets_mem
#print axioms ProjectionSwap.inSets_mem
#print axioms ProjectionSwap.outSets_mem
#print axioms ProjectionSwap.inPairs_mem
#print axioms ProjectionSwap.outPairs_mem
#print axioms ProjectionSwap.exchange_mem
#print axioms ProjectionSwap.unexchange_mem
#print axioms ProjectionSwap.exchange_inverse
#print axioms ProjectionSwap.unexchange_inverse
#print axioms ProjectionSwap.exchange_sum
#print axioms ProjectionSwap.pairIn_sum
#print axioms ProjectionSwap.pairOut_sum
#print axioms ProjectionSwap.conditional_card_relation
#print axioms ProjectionSwap.conditional_exchange
#print axioms ProjectionSwap.sumIncluded
#print axioms ProjectionSwap.sumAll
#print axioms ProjectionSwap.subsetMean
#print axioms ProjectionSwap.included_reindex
#print axioms ProjectionSwap.all_reindex
#print axioms ProjectionSwap.subset_exchange_bound
#print axioms ProjectionSwap.Mat
#print axioms ProjectionSwap.outer
#print axioms ProjectionSwap.unitVec
#print axioms ProjectionSwap.rayleigh
#print axioms ProjectionSwap.RayleighInterval
#print axioms ProjectionSwap.trace_outer
#print axioms ProjectionSwap.trace_outer_mul
#print axioms ProjectionSwap.outer_idempotent
#print axioms ProjectionSwap.outer_symmetric
#print axioms ProjectionSwap.trace_projection_difference
#print axioms ProjectionSwap.projection_swap_interval
#print axioms ProjectionSwap.projection_remove_rankone
#print axioms ProjectionSwap.traceWeight
#print axioms ProjectionSwap.traceWeight_total
#print axioms ProjectionSwap.SwapGeometry
#print axioms ProjectionSwap.matrix_subset_bound
#print axioms ProjectionSwap.weighted_logsum
#print axioms ProjectionSwap.weighted_logMean
#print axioms ProjectionSwap.finite_entropy_product
#print axioms ProjectionSwap.gibbs_logsum_identity
#print axioms ProjectionSwap.revealPairs
#print axioms ProjectionSwap.revealPairs_mem
#print axioms ProjectionSwap.revealPairs_sum
#print axioms ProjectionSwap.revealPairs_card
#print axioms ProjectionSwap.logSubsetMean
#print axioms ProjectionSwap.logSubsetMean_le
#print axioms ProjectionSwap.harmonic
#print axioms ProjectionSwap.factor
#print axioms ProjectionSwap.factor_decomposition
#print axioms ProjectionSwap.harmonic_factor_bound
