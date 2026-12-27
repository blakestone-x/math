import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic

open scoped BigOperators

namespace SupportGadgets
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false

def Law {A B : Type} [Fintype A] [Fintype B] (S : A→B→Prop)
    (mu : A→ℝ) (nu : B→ℝ) (p : A→B→ℝ) : Prop :=
  (∀ i j, 0≤p i j ∧ (0<p i j ↔ S i j)) ∧
  (∀ i, ∑ j,p i j=mu i) ∧ (∀ j, ∑ i,p i j=nu j)

def binaryMarg (p : ℝ) (a : Bool) : ℝ := if a then p else 1-p

def Interior (p : ℝ) : Prop := 0<p ∧ p<1

theorem binaryMarg_pos (p : ℝ) (hp : Interior p) (a : Bool) : 0<binaryMarg p a := by
  cases a <;> simp [binaryMarg] <;> linarith [hp.1,hp.2]

theorem binaryMarg_sum (p : ℝ) : ∑ a,binaryMarg p a=1 := by
  simp [Fintype.sum_bool,binaryMarg]

theorem binaryMarg_complement (p : ℝ) (a : Bool) : binaryMarg p (!a)=1-binaryMarg p a := by
  cases a <;> simp [binaryMarg]

theorem law_zero {A B : Type} [Fintype A] [Fintype B] {S : A→B→Prop}
    {mu : A→ℝ} {nu : B→ℝ} {T : A→B→ℝ} (h : Law S mu nu T) (i : A) (j : B)
    (hs : ¬S i j) : T i j=0 := by
  have hn := (h.1 i j).1
  have hp : ¬0<T i j := fun hp=>hs ((h.1 i j).2.mp hp)
  linarith

theorem matching_law (p q : ℝ) (hp : Interior p) (hq : Interior q) :
    (∃ T : Bool→Bool→ℝ, Law (fun a b=>a=b) (binaryMarg p) (binaryMarg q) T) ↔ p=q := by
  constructor
  · rintro ⟨T,hT⟩
    have h01 := law_zero hT false true (by decide)
    have h10 := law_zero hT true false (by decide)
    have hr := hT.2.1 true
    have hc := hT.2.2 true
    simp [Fintype.sum_bool,binaryMarg,h01,h10] at hr hc
    linarith
  · intro h
    subst q
    refine ⟨fun a b=>if a=b then binaryMarg p a else 0, ?_⟩
    refine ⟨?_,?_,?_⟩
    · intro a b
      cases a <;> cases b <;> simp [binaryMarg,hp.1,hp.2,sub_pos.mpr hp.2,hp.1.le,hp.2.le]
    · intro a
      cases a <;> simp [Fintype.sum_bool,binaryMarg]
    · intro b
      cases b <;> simp [Fintype.sum_bool,binaryMarg]

theorem anti_matching_law (p q : ℝ) (hp : Interior p) (_hq : Interior q) :
    (∃ T : Bool→Bool→ℝ, Law (fun a b=>a≠b) (binaryMarg p) (binaryMarg q) T) ↔ p+q=1 := by
  constructor
  · rintro ⟨T,hT⟩
    have h00 := law_zero hT false false (by decide)
    have h11 := law_zero hT true true (by decide)
    have hr := hT.2.1 true
    have hc := hT.2.2 false
    simp [Fintype.sum_bool,binaryMarg,h00,h11] at hr hc
    linarith
  · intro h
    refine ⟨fun a b=>if a≠b then binaryMarg p a else 0, ?_⟩
    refine ⟨?_,?_,?_⟩
    · intro a b
      cases a <;> cases b <;> simp [binaryMarg,hp.1,hp.2,sub_pos.mpr hp.2,hp.1.le,hp.2.le]
    · intro a
      cases a <;> simp [Fintype.sum_bool,binaryMarg]
    · intro b
      cases b <;> simp [Fintype.sum_bool,binaryMarg] <;> linarith

def missing (a b i j : Bool) : Prop := ¬(i=a ∧ j=b)

def threeTable (p q : ℝ) (a b i j : Bool) : ℝ :=
  if i=a then if j=b then 0 else binaryMarg p a
  else if j=b then binaryMarg q b else 1-binaryMarg p a-binaryMarg q b

theorem three_law (p q : ℝ) (hp : Interior p) (hq : Interior q) (a b : Bool) :
    (∃ T : Bool→Bool→ℝ, Law (missing a b) (binaryMarg p) (binaryMarg q) T) ↔
      binaryMarg p a+binaryMarg q b<1 := by
  constructor
  · rintro ⟨T,hT⟩
    have hz := law_zero hT a b (by simp [missing])
    have hr := hT.2.1 a
    have hc := hT.2.2 b
    have hr' := hT.2.1 (!a)
    have hres := (hT.1 (!a) (!b)).2.mpr (by cases a <;> cases b <;> simp [missing])
    cases a <;> cases b <;> simp [Fintype.sum_bool,binaryMarg,hz] at * <;> linarith
  · intro h
    refine ⟨threeTable p q a b,?_⟩
    have hres : 0<1-binaryMarg p a-binaryMarg q b := by linarith
    refine ⟨?_,?_,?_⟩
    · intro i j
      cases a <;> cases b <;> cases i <;> cases j <;>
        simp [threeTable,missing,binaryMarg] at * <;>
        constructor <;> linarith [hp.1,hp.2,hq.1,hq.2]
    · intro i
      cases a <;> cases b <;> cases i <;> simp [threeTable,binaryMarg,Fintype.sum_bool] <;> ring
    · intro j
      cases a <;> cases b <;> cases j <;> simp [threeTable,binaryMarg,Fintype.sum_bool] <;> ring

theorem full_law (p q : ℝ) (hp : Interior p) (hq : Interior q) :
    Law (fun _ _ : Bool=>True) (binaryMarg p) (binaryMarg q)
      (fun a b=>binaryMarg p a*binaryMarg q b) := by
  refine ⟨?_,?_,?_⟩
  · intro i j
    have h := mul_pos (binaryMarg_pos p hp i) (binaryMarg_pos q hq j)
    simp [h,h.le]
  · intro i
    rw [← Finset.mul_sum,binaryMarg_sum,mul_one]
  · intro j
    rw [← Finset.sum_mul,binaryMarg_sum,one_mul]

def detMarg {A : Type} [Fintype A] (f : A→Bool) (mu : A→ℝ) (b : Bool) : ℝ :=
  ∑ i, if f i=b then mu i else 0

def detTable {A : Type} (f : A→Bool) (mu : A→ℝ) (i : A) (b : Bool) : ℝ :=
  if f i=b then mu i else 0

theorem deterministic_law {A : Type} [Fintype A] (f : A→Bool) (mu : A→ℝ)
    (hm : ∀ i,0<mu i) :
    Law (fun i j=>f i=j) mu (detMarg f mu) (detTable f mu) := by
  refine ⟨?_,?_,?_⟩
  · intro i j
    by_cases h : f i=j
    · simp [detTable,h,(hm i),(hm i).le]
    · simp [detTable,h]
  · intro i
    cases h:f i <;> simp [detTable,Fintype.sum_bool,h]
  · intro j
    rfl

theorem deterministic_unique {A : Type} [Fintype A] (f : A→Bool) (mu : A→ℝ)
    (nu : Bool→ℝ) (T : A→Bool→ℝ) (h : Law (fun i j=>f i=j) mu nu T) :
    T=detTable f mu ∧ nu=detMarg f mu := by
  have hT : T=detTable f mu := by
    funext i j
    by_cases he : f i=j
    · subst j
      have hzero := law_zero h i (!f i) (by cases f i <;> simp)
      have hr := h.2.1 i
      cases hf:f i <;> simp [detTable,Fintype.sum_bool,hf] at * <;> linarith
    · rw [law_zero h i j he]
      simp [detTable,he]
  refine ⟨hT,?_⟩
  funext j
  have hc := h.2.2 j
  rw [hT] at hc
  exact hc.symm

def indA (i : Fin 3) : Bool := decide (i=0)
def indB (i : Fin 3) : Bool := decide (i=1)
def indAB (i : Fin 3) : Bool := decide (i≠2)

def AdditionGadget (x y z : ℝ) : Prop :=
  ∃ (mu : Fin 3→ℝ) (T₁ T₂ T₃ : Fin 3→Bool→ℝ),
    (∀ i,0<mu i) ∧ (∑ i,mu i=1) ∧
    Law (fun i b=>indA i=b) mu (binaryMarg x) T₁ ∧
    Law (fun i b=>indB i=b) mu (binaryMarg y) T₂ ∧
    Law (fun i b=>indAB i=b) mu (binaryMarg z) T₃

theorem ternary_addition (x y z : ℝ) :
    AdditionGadget x y z ↔ 0<x ∧ 0<y ∧ z<1 ∧ x+y=z := by
  constructor
  · rintro ⟨mu,T₁,T₂,T₃,hmu,hn,hA,hB,hAB⟩
    have hx := congrArg (fun f : Bool→ℝ=>f true) (deterministic_unique indA mu _ T₁ hA).2
    have hy := congrArg (fun f : Bool→ℝ=>f true) (deterministic_unique indB mu _ T₂ hB).2
    have hz := congrArg (fun f : Bool→ℝ=>f true) (deterministic_unique indAB mu _ T₃ hAB).2
    norm_num [binaryMarg,detMarg,indA,indB,indAB,Fin.sum_univ_three] at hx hy hz
    simp [show (0:Fin 3)≠2 by decide,show (1:Fin 3)≠2 by decide] at hz
    rw [Fin.sum_univ_three] at hn
    exact ⟨by linarith [hmu 0],by linarith [hmu 1],by linarith [hmu 2],by linarith⟩
  · rintro ⟨hx,hy,hz,heq⟩
    let mu : Fin 3→ℝ := fun i=>if i=0 then x else if i=1 then y else 1-z
    have hmu : ∀ i,0<mu i := by
      intro i; fin_cases i <;> simp [mu] <;> linarith
    have hsum : ∑ i,mu i=1 := by
      rw [Fin.sum_univ_three]
      simp [mu,show (2:Fin 3)≠0 by decide,show (2:Fin 3)≠1 by decide]
      linarith
    have hA : detMarg indA mu=binaryMarg x := by
      funext b
      cases b <;> norm_num [detMarg,indA,Fin.sum_univ_three,mu,binaryMarg,show (2:Fin 3)≠0 by decide,show (2:Fin 3)≠1 by decide] <;> linarith
    have hB : detMarg indB mu=binaryMarg y := by
      funext b
      cases b <;> norm_num [detMarg,indB,Fin.sum_univ_three,mu,binaryMarg,show (2:Fin 3)≠0 by decide,show (2:Fin 3)≠1 by decide] <;> linarith
    have hAB : detMarg indAB mu=binaryMarg z := by
      funext b
      cases b <;> norm_num [detMarg,indAB,Fin.sum_univ_three,mu,binaryMarg,show (2:Fin 3)≠0 by decide,show (2:Fin 3)≠1 by decide,show (0:Fin 3)≠2 by decide,show (1:Fin 3)≠2 by decide] <;> linarith
    refine ⟨mu,detTable indA mu,detTable indB mu,detTable indAB mu,hmu,hsum,?_,?_,?_⟩
    · rw [← hA]; exact deterministic_law indA mu hmu
    · rw [← hB]; exact deterministic_law indB mu hmu
    · rw [← hAB]; exact deterministic_law indAB mu hmu


/-- Integer rank numerator with a common denominator 2(m+1). -/
def rankNumerator (m : Nat) (star : Fin m→Fin m) (t : Fin m→Fin m) (i : Fin m) : Nat :=
  m+1+(t i).val-(t (star i)).val

theorem rank_bounds (m : Nat) (star t : Fin m→Fin m) (i : Fin m) :
    2≤rankNumerator m star t i ∧ rankNumerator m star t i≤2*(m+1)-2 := by
  unfold rankNumerator
  have h₁ := (t i).isLt
  have h₂ := (t (star i)).isLt
  omega

theorem rank_complement (m : Nat) (star t : Fin m→Fin m)
    (h : Function.Involutive star) (i : Fin m) :
    rankNumerator m star t i + rankNumerator m star t (star i)=2*(m+1) := by
  unfold rankNumerator
  rw [h i]
  have h₁ := (t i).isLt
  have h₂ := (t (star i)).isLt
  omega

theorem rank_strict (m : Nat) (star t : Fin m→Fin m) (i j : Fin m)
    (h₁ : t i<t j) (h₂ : t (star j)<t (star i)) :
    rankNumerator m star t i+2≤rankNumerator m star t j := by
  unfold rankNumerator
  have hi := (t i).isLt
  have hj := (t j).isLt
  have hsi := (t (star i)).isLt
  have hsj := (t (star j)).isLt
  change (t i).val<(t j).val at h₁
  change (t (star j)).val<(t (star i)).val at h₂
  omega

noncomputable def rankProbability (m : Nat) (star t : Fin m→Fin m) (i : Fin m) : ℝ :=
  (rankNumerator m star t i:ℝ)/(2*((m:ℝ)+1))

theorem rank_probability_laws (m : Nat) (star t : Fin m→Fin m)
    (h : Function.Involutive star) (R : Fin m→Fin m→Prop)
    (hrev : ∀ i j,R i j→R (star j) (star i))
    (hrank : ∀ i j,R i j→t i<t j) :
    (∀ i,Interior (rankProbability m star t i)) ∧
    (∀ i,rankProbability m star t i+rankProbability m star t (star i)=1) ∧
    (∀ i j,R i j → rankProbability m star t i<rankProbability m star t j) := by
  have hden : 0<2*((m:ℝ)+1) := by positivity
  refine ⟨?_,?_,?_⟩
  · intro i
    obtain ⟨hl,hu⟩ := rank_bounds m star t i
    unfold Interior rankProbability
    refine ⟨div_pos (by exact_mod_cast (show 0<rankNumerator m star t i by omega)) hden,?_⟩
    apply (div_lt_iff₀ hden).mpr
    have hh : rankNumerator m star t i<2*(m+1) := by omega
    simp only [one_mul]
    exact_mod_cast hh
  · intro i
    unfold rankProbability
    rw [← add_div]
    have hh := rank_complement m star t h i
    have hc : (rankNumerator m star t i:ℝ)+(rankNumerator m star t (star i):ℝ)=2*((m:ℝ)+1) := by exact_mod_cast hh
    rw [hc,div_self hden.ne']
  · intro i j hij
    have hh := rank_strict m star t i j (hrank i j hij) (hrank _ _ (hrev i j hij))
    unfold rankProbability
    exact (div_lt_div_iff_of_pos_right hden).mpr (by exact_mod_cast (show rankNumerator m star t i<rankNumerator m star t j by omega))

/-- Explicit four positive integer table counts at any marginals at least two
away from the endpoints. -/
def fullIntegerTable (A B N : Nat) (i j : Bool) : Nat :=
  let k := max 0 (A+B-N)+1
  if i then
    if j then k else A-k
  else if j then B-k else N+k-A-B

theorem fullIntegerTable_law (A B N : Nat)
    (hA : 2≤A ∧ A+2≤N) (hB : 2≤B ∧ B+2≤N) :
    (∀ i j,0<fullIntegerTable A B N i j) ∧
    (∀ i, ∑ j,fullIntegerTable A B N i j=if i then A else N-A) ∧
    (∀ j, ∑ i,fullIntegerTable A B N i j=if j then B else N-B) := by
  refine ⟨?_,?_,?_⟩
  · intro i j; cases i <;> cases j <;> simp [fullIntegerTable] <;> omega
  · intro i; cases i <;> simp [fullIntegerTable] <;> omega
  · intro j; cases j <;> simp [fullIntegerTable] <;> omega


/-- Actual monotone circuit description (source gates indexed 1..n). -/
inductive Gate where
  | input (b : Bool)
  | orGate (u v : Nat)
  | andGate (u v : Nat)

def wellFormed (g : Nat→Gate) (n : Nat) : Prop :=
  ∀ i : Nat, 1 ≤ i → i ≤ n → match g i with
    | .input _ => True
    | .orGate u v | .andGate u v => 1 ≤ u ∧ u < i ∧ 1 ≤ v ∧ v < i

def Evaluation (g : Nat→Gate) (n : Nat) (b : Nat→Bool) : Prop :=
  ∀ i : Nat, 1 ≤ i → i ≤ n → match g i with
    | .input z => b i=z
    | .orGate u v => b i=(b u || b v)
    | .andGate u v => b i=(b u && b v)

def GateInequalities (g : Nat→Gate) (n : Nat) (H eps : ℝ) (x : Nat→ℝ) : Prop :=
  ∀ i : Nat, 1 ≤ i → i ≤ n →
    (0<x i ∧ x i<H) ∧
    match g i with
    | .input true => x i+eps>H
    | .input false => eps>x i
    | .orGate u v => x i+eps>x u ∧ x i+eps>x v
    | .andGate u v => x i+H+eps>x u+x v

def CircuitSystem (g : Nat→Gate) (n o : Nat) (H eps : ℝ) (x : Nat→ℝ) : Prop :=
  0<eps ∧ H=(2:ℝ)^(n+3)*eps ∧ GateInequalities g n H eps x ∧ H>x o+x o

theorem true_deficit (g : Nat→Gate) (n : Nat) (b : Nat→Bool)
    (hw : wellFormed g n) (hb : Evaluation g n b)
    (H eps : ℝ) (he : 0<eps) (x : Nat→ℝ) (hX : GateInequalities g n H eps x)
    (i : Nat) (hi : 1 ≤ i) (hin : i ≤ n) (hit : b i=true) :
    H-x i<((2:ℝ)^i-1)*eps := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    have hf := hw i hi hin
    have hev := hb i hi hin
    have hg := (hX i hi hin).2
    have hip : 1≤(2:ℝ)^(i-1) := one_le_pow₀ (by norm_num : (1:ℝ)≤2)
    have hpow : (2:ℝ)^i = (2:ℝ)^(i-1)*2 := by
      rw [← pow_succ]
      congr 1
      omega
    cases hgi : g i with
    | input z =>
      simp [hgi] at hev hg
      rw [hit] at hev
      subst z
      simp at hg
      rw [hpow]
      nlinarith [mul_nonneg he.le (show 0≤(2:ℝ)^(i-1)-1 by linarith)]
    | orGate u v =>
      simp [hgi,hit] at hf hev hg
      obtain ⟨hu,hui,hv,hvi⟩ := hf
      have bbq : b u=true ∨ b v=true := by
        cases hu' : b u <;> cases hv' : b v <;> simp_all
      have hup : (2:ℝ)^u≤(2:ℝ)^(i-1) :=
        pow_le_pow_right₀ (by norm_num) (by omega)
      have hvp : (2:ℝ)^v≤(2:ℝ)^(i-1) :=
        pow_le_pow_right₀ (by norm_num) (by omega)
      rw [hpow]
      rcases bbq with hu' | hv'
      · have hh := ih u hui hu (by omega) hu'
        have hm := mul_le_mul_of_nonneg_right hup he.le
        nlinarith [hg.1,mul_nonneg he.le (show 0≤(2:ℝ)^(i-1)-1 by linarith)]
      · have hh := ih v hvi hv (by omega) hv'
        have hm := mul_le_mul_of_nonneg_right hvp he.le
        nlinarith [hg.2,mul_nonneg he.le (show 0≤(2:ℝ)^(i-1)-1 by linarith)]
    | andGate u v =>
      simp [hgi,hit] at hf hev hg
      obtain ⟨hu,hui,hv,hvi⟩ := hf
      have bbq : b u=true ∧ b v=true := by
        cases hu' : b u <;> cases hv' : b v <;> simp_all
      have hh₁ := ih u hui hu (by omega) bbq.1
      have hh₂ := ih v hvi hv (by omega) bbq.2
      have hup : (2:ℝ)^u≤(2:ℝ)^(i-1) :=
        pow_le_pow_right₀ (by norm_num) (by omega)
      have hvp : (2:ℝ)^v≤(2:ℝ)^(i-1) :=
        pow_le_pow_right₀ (by norm_num) (by omega)
      have hm₁ := mul_le_mul_of_nonneg_right hup he.le
      have hm₂ := mul_le_mul_of_nonneg_right hvp he.le
      rw [hpow]
      nlinarith

theorem circuit_system_false (g : Nat→Gate) (n o : Nat) (b : Nat→Bool)
    (hw : wellFormed g n) (hb : Evaluation g n b) (ho : 1 ≤ o) (hon : o ≤ n)
    (H eps : ℝ) (x : Nat→ℝ) (h : CircuitSystem g n o H eps x) :
    b o=false := by
  by_cases heq : b o=true
  · obtain ⟨he,hH,hX,hout⟩ := h
    have hd := true_deficit g n b hw hb H eps he x hX o ho hon heq
    have hp : (2:ℝ)^o≤(2:ℝ)^n := pow_le_pow_right₀ (by norm_num) hon
    have hmul := mul_le_mul_of_nonneg_right hp he.le
    rw [pow_add] at hH
    norm_num at hH
    have hpos := mul_pos (pow_pos (by norm_num : (0:ℝ)<2) n) he
    nlinarith
  · exact Bool.eq_false_iff.mpr heq

noncomputable def solutionValues (b : Nat→Bool) (H eps : ℝ) (i : Nat) : ℝ :=
  if b i then H-eps/4 else eps/4

theorem false_solution (g : Nat→Gate) (n o : Nat) (b : Nat→Bool)
    (_hw : wellFormed g n) (hb : Evaluation g n b) (_ho : 1 ≤ o) (_hon : o ≤ n)
    (hf : b o=false) :
    ∃ (H eps : ℝ) (x : Nat→ℝ), CircuitSystem g n o H eps x := by
  let H : ℝ := (2:ℝ)^(n+3)
  let eps : ℝ := 1
  let x := solutionValues b H eps
  have hH : (8:ℝ)≤H := by
    dsimp [H]
    have hh : (2:ℝ)^3≤(2:ℝ)^(n+3) := pow_le_pow_right₀ (by norm_num) (by omega)
    norm_num at hh
    exact hh
  refine ⟨H,eps,x,by norm_num [eps],by simp [H,eps],?_,?_⟩
  · intro i hi hin
    have hEv := hb i hi hin
    refine ⟨?_,?_⟩
    · change 0<x i ∧ x i<H
      cases hbi:b i <;> simp [x,solutionValues,hbi,eps] <;> (try constructor) <;> linarith
    · cases hgi:g i with
      | input z =>
        cases z <;> simp [hgi] at hEv ⊢ <;> simp [x,solutionValues,hEv,eps] <;> linarith
      | orGate u v =>
        simp [hgi] at hEv ⊢
        cases hu:b u <;> cases hv:b v <;> simp [hu,hv] at hEv <;>
          simp [x,solutionValues,hu,hv,hEv,eps] <;> (try constructor) <;> linarith
      | andGate u v =>
        simp [hgi] at hEv ⊢
        cases hu:b u <;> cases hv:b v <;> simp [hu,hv] at hEv <;>
          simp [x,solutionValues,hu,hv,hEv,eps] <;> linarith
  · simp [x,solutionValues,hf,eps]
    linarith

theorem exact_circuit_inequalities (g : Nat→Gate) (n o : Nat) (b : Nat→Bool)
    (hw : wellFormed g n) (hb : Evaluation g n b) (ho : 1 ≤ o) (hon : o ≤ n) :
    (∃ (H eps : ℝ) (x : Nat→ℝ), CircuitSystem g n o H eps x) ↔ b o=false := by
  constructor
  · rintro ⟨H,eps,x,h⟩
    exact circuit_system_false g n o b hw hb ho hon H eps x h
  · exact false_solution g n o b hw hb ho hon


inductive PairKind where
  | matching
  | antiMatching
  | three (a b : Bool)
  | full

def Allowed (K : PairKind) (a b : Bool) : Prop :=
  match K with
  | .matching => a=b
  | .antiMatching => a≠b
  | .three u v => missing u v a b
  | .full => True

def PairOK (K : PairKind) (p q : ℝ) : Prop :=
  match K with
  | .matching => p=q
  | .antiMatching => p+q=1
  | .three a b => binaryMarg p a+binaryMarg q b<1
  | .full => True

theorem pair_law_iff (K : PairKind) (p q : ℝ) (hp : Interior p) (hq : Interior q) :
    (∃ T : Bool→Bool→ℝ, Law (Allowed K) (binaryMarg p) (binaryMarg q) T) ↔ PairOK K p q := by
  cases K with
  | matching => exact matching_law p q hp hq
  | antiMatching => exact anti_matching_law p q hp hq
  | three a b => exact three_law p q hp hq a b
  | full =>
    constructor
    · exact fun _=>True.intro
    · intro _
      exact ⟨_,full_law p q hp hq⟩

/-- All pair-context joint tables share a single marginal for each measured
variable, i.e. actual singleton no-signalling consistency. -/
def BinaryRealization {X C : Type} (left right : C→X) (kind : C→PairKind) (p : X→ℝ) : Prop :=
  ∃ table : C→Bool→Bool→ℝ,
    ∀ c, Law (Allowed (kind c)) (binaryMarg (p (left c))) (binaryMarg (p (right c))) (table c)

theorem binary_model_iff {X C : Type} (left right : C→X) (kind : C→PairKind)
    (p : X→ℝ) (hp : ∀ x,Interior (p x)) :
    BinaryRealization left right kind p ↔ ∀ c,PairOK (kind c) (p (left c)) (p (right c)) := by
  constructor
  · rintro ⟨T,h⟩ c
    exact (pair_law_iff _ _ _ (hp _) (hp _)).mp ⟨T c,h c⟩
  · intro h
    have hT : ∀ c,∃ T,Law (Allowed (kind c)) (binaryMarg (p (left c))) (binaryMarg (p (right c))) T :=
      fun c=>(pair_law_iff _ _ _ (hp _) (hp _)).mpr (h c)
    choose T h using hT
    exact ⟨T,h⟩

def QuotientConstraints {X C : Type} {m : Nat} (left right : C→X) (kind : C→PairKind)
    (L : X→Bool→Fin m) (R : Fin m→Fin m→Prop) : Prop :=
  ∀ c, match kind c with
    | .matching => L (left c) true=L (right c) true
    | .antiMatching => L (left c) true=L (right c) false
    | .three a b => R (L (left c) a) (L (right c) (!b))
    | .full => True

theorem ranked_binary_model {X C : Type} {m : Nat} (left right : C→X) (kind : C→PairKind)
    (L : X→Bool→Fin m) (star t : Fin m→Fin m) (hstar : Function.Involutive star)
    (hL : ∀ x a,L x (!a)=star (L x a))
    (R : Fin m→Fin m→Prop) (hrev : ∀ i j,R i j→R (star j) (star i))
    (hrank : ∀ i j,R i j→t i<t j) (hQ : QuotientConstraints left right kind L R) :
    BinaryRealization left right kind (fun x=>rankProbability m star t (L x true)) := by
  obtain ⟨hint,hcomp,hstrict⟩ := rank_probability_laws m star t hstar R hrev hrank
  let p := fun x=>rankProbability m star t (L x true)
  have hmarg : ∀ x a,binaryMarg (p x) a=rankProbability m star t (L x a) := by
    intro x a
    cases a with
    | true => simp [binaryMarg,p]
    | false =>
      have he := hL x true
      change L x false=star (L x true) at he
      simp [binaryMarg,p,he]
      linarith [hcomp (L x true)]
  apply (binary_model_iff left right kind p (fun x=>hint _)).mpr
  intro c
  have h := hQ c
  cases hk:kind c with
  | matching =>
    simp [hk] at h
    change p (left c)=p (right c)
    simp [p,h]
  | antiMatching =>
    simp [hk] at h
    change p (left c)+p (right c)=1
    unfold p
    rw [h]
    have he := hL (right c) true
    change L (right c) false=star (L (right c) true) at he
    rw [he,add_comm]
    exact hcomp _
  | three a b =>
    simp [hk] at h
    change binaryMarg (p (left c)) a+binaryMarg (p (right c)) b<1
    rw [hmarg,hmarg]
    have hs := hstrict _ _ h
    rw [hL] at hs
    linarith [hcomp (L (right c) b)]
  | full => exact True.intro


theorem law_normalized {A B : Type} [Fintype A] [Fintype B]
    (S : A→B→Prop) (mu : A→ℝ) (nu : B→ℝ) (T : A→B→ℝ)
    (h : Law S mu nu T) (hm : ∑ i,mu i=1) :
    (∑ i,∑ j,T i j)=1 := by simpa only [h.2.1] using hm

end SupportGadgets

namespace AbsorptionWords
set_option linter.unusedSectionVars false

variable {A : Type} [Fintype A] [DecidableEq A]

/-- Every finite multiset of a fixed finite alphabet, via its natural
multiplicity function. -/
abbrev Word (A : Type) := A→Nat
abbrev Rule (A : Type) := Word A × Word A

def leftBuffer : List (Rule A)→Word A
  | [] => fun _=>0
  | r::rs => fun a=>r.1 a+leftBuffer rs a

def rightBuffer : List (Rule A)→Word A
  | [] => fun _=>0
  | r::rs => fun a=>r.2 a+rightBuffer rs a

def applyRule (W : Word A) (r : Rule A) : Word A :=
  fun a=>W a-r.1 a+r.2 a

inductive Run : Word A→List (Rule A)→Word A→Prop
  | nil (W) : Run W [] W
  | cons (W Z : Word A) (r : Rule A) (rs : List (Rule A))
      (h : ∀ a,r.1 a≤W a) (hr : Run (applyRule W r) rs Z) :
      Run W (r::rs) Z

theorem buffered_run (rs : List (Rule A)) (W : Word A) :
    Run (fun a=>W a+leftBuffer rs a) rs (fun a=>W a+rightBuffer rs a) := by
  induction rs generalizing W with
  | nil => simp [leftBuffer,rightBuffer]; exact Run.nil W
  | cons r rs ih =>
    have h₁ : ∀ a,r.1 a ≤ W a+leftBuffer (r::rs) a := by
      intro a
      simp [leftBuffer]
      omega
    apply Run.cons _ _ r rs h₁
    have he : applyRule (fun a=>W a+leftBuffer (r::rs) a) r =
        fun a=>W a+r.2 a+leftBuffer rs a := by
      funext a
      simp [applyRule,leftBuffer]
      omega
    have hf : (fun a=>W a+rightBuffer (r::rs) a) =
        fun a=>W a+r.2 a+rightBuffer rs a := by
      funext a; simp [rightBuffer]; omega
    rw [he,hf]
    exact ih (fun a=>W a+r.2 a)

theorem buffer_exact (rs : List (Rule A)) : Run (leftBuffer rs) rs (rightBuffer rs) := by
  simpa using buffered_run rs (fun _=>0)

theorem net_absorption (rs : List (Rule A)) (h : ∀ a,leftBuffer rs a≤rightBuffer rs a)
    (hn : ∃ a,leftBuffer rs a<rightBuffer rs a) :
    ∃ W V : Word A, (∃ a,0<V a) ∧ Run W rs (fun a=>W a+V a) := by
  refine ⟨leftBuffer rs,fun a=>rightBuffer rs a-leftBuffer rs a,?_ ,?_⟩
  · obtain ⟨a,ha⟩ := hn; exact ⟨a,Nat.sub_pos_of_lt ha⟩
  · have he : (fun a=>leftBuffer rs a+(rightBuffer rs a-leftBuffer rs a))=rightBuffer rs := by
      funext a; have hh := h a; omega
    rw [he]
    exact buffer_exact rs

def grade (x : A→ℝ) (W : Word A) : ℝ := ∑ a,(W a:ℝ)*x a

theorem grade_add (x : A→ℝ) (W V : Word A) :
    grade x (fun a=>W a+V a)=grade x W+grade x V := by
  unfold grade
  push_cast
  simp [add_mul,Finset.sum_add_distrib]

theorem grade_positive (x : A→ℝ) (hx : ∀ a,0<x a) (W : Word A) (h : ∃ a,0<W a) :
    0<grade x W := by
  obtain ⟨a,ha⟩ := h
  unfold grade
  have hh : (W a:ℝ)*x a≤∑ j,(W j:ℝ)*x j :=
    Finset.single_le_sum (f := fun j : A => (W j:ℝ)*x j) (fun j hj=>mul_nonneg (by positivity) (hx j).le) (Finset.mem_univ a)
  exact (mul_pos (by exact_mod_cast ha) (hx a)).trans_le hh

theorem grade_apply (x : A→ℝ) (W : Word A) (r : Rule A)
    (h : ∀ a,r.1 a≤W a) (he : grade x r.1=grade x r.2) :
    grade x (applyRule W r)=grade x W := by
  unfold grade at *
  have hh : (∑ a,(applyRule W r a:ℝ)*x a) =
      (∑ a,(W a:ℝ)*x a) - (∑ a,(r.1 a:ℝ)*x a)+(∑ a,(r.2 a:ℝ)*x a) := by
    calc
      _ = ∑ a,((W a:ℝ)*x a-(r.1 a:ℝ)*x a+(r.2 a:ℝ)*x a) := by
        apply Finset.sum_congr rfl
        intro a ha
        unfold applyRule
        rw [Nat.cast_add,Nat.cast_sub (h a)]
        ring
      _ = _ := by rw [Finset.sum_add_distrib,Finset.sum_sub_distrib]
  rw [hh,he]
  ring

theorem grade_run (x : A→ℝ) (W Z : Word A) (rs : List (Rule A))
    (hr : Run W rs Z) (he : ∀ r∈rs,grade x r.1=grade x r.2) :
    grade x W=grade x Z := by
  induction hr with
  | nil => rfl
  | cons W Z r rs h hrun ih =>
    have h₁ := grade_apply x W r h (he r (by simp))
    have h₂ := ih (fun r hr=>he r (List.mem_cons_of_mem _ hr))
    exact h₁.symm.trans h₂

theorem graded_no_absorption (x : A→ℝ) (hx : ∀ a,0<x a)
    (rs : List (Rule A)) (he : ∀ r∈rs,grade x r.1=grade x r.2)
    (W V : Word A) (hpos : ∃ a,0<V a) :
    ¬Run W rs (fun a=>W a+V a) := by
  intro h
  have hh := grade_run x W _ rs h he
  rw [grade_add] at hh
  linarith [grade_positive x hx V hpos]

end AbsorptionWords

#print axioms SupportGadgets.binaryMarg_pos
#print axioms SupportGadgets.binaryMarg_sum
#print axioms SupportGadgets.binaryMarg_complement
#print axioms SupportGadgets.law_zero
#print axioms SupportGadgets.matching_law
#print axioms SupportGadgets.anti_matching_law
#print axioms SupportGadgets.three_law
#print axioms SupportGadgets.full_law
#print axioms SupportGadgets.deterministic_law
#print axioms SupportGadgets.deterministic_unique
#print axioms SupportGadgets.ternary_addition
#print axioms SupportGadgets.rank_bounds
#print axioms SupportGadgets.rank_complement
#print axioms SupportGadgets.rank_strict
#print axioms SupportGadgets.rank_probability_laws
#print axioms SupportGadgets.fullIntegerTable_law
#print axioms SupportGadgets.true_deficit
#print axioms SupportGadgets.circuit_system_false
#print axioms SupportGadgets.false_solution
#print axioms SupportGadgets.exact_circuit_inequalities
#print axioms SupportGadgets.pair_law_iff
#print axioms SupportGadgets.binary_model_iff
#print axioms SupportGadgets.ranked_binary_model
#print axioms SupportGadgets.law_normalized
#print axioms AbsorptionWords.buffered_run
#print axioms AbsorptionWords.buffer_exact
#print axioms AbsorptionWords.net_absorption
#print axioms AbsorptionWords.grade_add
#print axioms AbsorptionWords.grade_positive
#print axioms AbsorptionWords.grade_apply
#print axioms AbsorptionWords.grade_run
#print axioms AbsorptionWords.graded_no_absorption
