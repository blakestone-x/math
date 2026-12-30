import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Card
open scoped BigOperators
noncomputable section
open Classical
namespace DiversityCap

variable {I V : Type*} [Fintype I] [DecidableEq I] [Fintype V] [DecidableEq V]

def crosses (c:V→Bool) (A:Finset V) : Prop :=
  ∃ x∈A,∃ y∈A,c x≠c y

def crossVal (c:V→Bool) (A:Finset V) : ℝ := if crosses c A then 1 else 0

def cutSum (w:I→ℝ) (c:I→V→Bool) (A:Finset V) : ℝ :=
  ∑ i,w i*crossVal (c i) A

omit [DecidableEq I] [Fintype V] [DecidableEq V] in
theorem cutSum_nonneg (w:I→ℝ) (hw:∀i,0≤w i) (c:I→V→Bool) (A:Finset V) :
    0≤cutSum w c A := by
  apply Finset.sum_nonneg
  intro i _
  apply mul_nonneg (hw i)
  unfold crossVal
  split <;> norm_num

def factor (q:ℝ) (b:Bool) : ℝ := if b then 1-q else q

def mass (q:I→ℝ) (b:I→Bool) : ℝ := ∏ i,factor (q i) (b i)

omit [DecidableEq I] in
theorem mass_nonneg {q:I→ℝ} (hq0:∀i,0≤q i) (hq1:∀i,q i≤1) (b:I→Bool) :
    0≤mass q b := by
  apply Finset.prod_nonneg
  intro i _
  unfold factor
  split
  · linarith [hq1 i]
  · exact hq0 i

theorem mass_sum (q:I→ℝ) : (∑ b:I→Bool,mass q b)=1 := by
  unfold mass
  rw [←Fintype.prod_sum]
  simp [factor]

def active (P:I→Prop) (b:I→Bool) : Prop := ∃ i,P i ∧ b i=true

def noFactor (q:I→ℝ) (P:I→Prop) (i:I) (b:Bool) : ℝ :=
  if P i ∧ b=true then 0 else factor (q i) b

omit [DecidableEq I] in
theorem noFactor_prod (q:I→ℝ) (P:I→Prop) (b:I→Bool) :
    (∏ i,noFactor q P i (b i))=if active P b then 0 else mass q b := by
  by_cases h:active P b
  · obtain ⟨i,hi,hb⟩:=h
    rw [if_pos ⟨i,hi,hb⟩]
    exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp [noFactor,hi,hb])
  · rw [if_neg h]
    unfold mass
    apply Finset.prod_congr rfl
    intro i _
    have hc:¬(P i ∧ b i=true):=fun hh=>h ⟨i,hh⟩
    simp [noFactor,hc]

theorem inactive_mass (q:I→ℝ) (P:I→Prop) :
    (∑ b:I→Bool,if active P b then 0 else mass q b)=
      ∏ i,if P i then q i else 1 := by
  simp_rw [←noFactor_prod]
  rw [←Fintype.prod_sum]
  apply Finset.prod_congr rfl
  intro i _
  by_cases hi:P i
  · simp [noFactor,factor,hi]
  · simp [noFactor,factor,hi]

theorem active_mass (q:I→ℝ) (P:I→Prop) :
    (∑ b:I→Bool,if active P b then mass q b else 0)=
      1-∏ i,if P i then q i else 1 := by
  have he:(∑ b:I→Bool,if active P b then mass q b else 0)+
      (∑ b:I→Bool,if active P b then 0 else mass q b)=1:=by
    rw [←Finset.sum_add_distrib,←mass_sum q]
    apply Finset.sum_congr rfl
    intro b _
    split <;> simp
  rw [inactive_mass] at he
  linarith

def signature (c:I→V→Bool) (b:I→Bool) (x:V) : I→Bool :=
  fun i=>if b i then c i x else false

omit [Fintype I] [DecidableEq I] [Fintype V] [DecidableEq V] in
theorem active_iff_signature (c:I→V→Bool) (b:I→Bool) (A:Finset V) :
    active (fun i=>crosses (c i) A) b ↔
      ∃ x∈A,∃y∈A,signature c b x≠signature c b y := by
  constructor
  · rintro ⟨i,⟨x,hx,y,hy,hxy⟩,hb⟩
    refine ⟨x,hx,y,hy,?_⟩
    intro he
    have hh:=congrFun he i
    exact hxy (by simpa [signature,hb] using hh)
  · rintro ⟨x,hx,y,hy,hxy⟩
    by_contra h
    apply hxy
    funext i
    by_cases hb:b i=true
    · have hc:c i x=c i y:=by
        by_contra hc
        exact h ⟨i,⟨x,hx,y,hy,hc⟩,hb⟩
      simp [signature,hb,hc]
    · simp [signature,hb]

abbrev Label (I:Type*) := (I→Bool)→Bool

def labeledCut (c:I→V→Bool) (b:I→Bool) (l:Label I) : V→Bool :=
  l ∘ signature c b

def labelCount (I:Type*) [Fintype I] [DecidableEq I] : ℕ :=
  Fintype.card (Label I)

theorem labelCount_pos (I:Type*) [Fintype I] [DecidableEq I] :
    0<labelCount I := by
  exact Fintype.card_pos_iff.mpr ⟨fun _=>false⟩

def rate (c:I→V→Bool) (b:I→Bool) (A:Finset V) : ℝ :=
  (∑ l:Label I,crossVal (labeledCut c b l) A)/(labelCount I:ℝ)

omit [Fintype V] [DecidableEq V] in
theorem rate_nonneg (c:I→V→Bool) (b:I→Bool) (A:Finset V) : 0≤rate c b A := by
  apply div_nonneg
  · apply Finset.sum_nonneg
    intro l _
    unfold crossVal
    split <;> norm_num
  · positivity

omit [Fintype V] [DecidableEq V] in
theorem rate_le_one (c:I→V→Bool) (b:I→Bool) (A:Finset V) : rate c b A≤1 := by
  have hp:0<(labelCount I:ℝ):=by exact_mod_cast labelCount_pos I
  apply (div_le_iff₀ hp).2
  rw [one_mul]
  calc
    (∑ l:Label I,crossVal (labeledCut c b l) A) ≤ ∑ _l:Label I,(1:ℝ):=by
      apply Finset.sum_le_sum
      intro l _
      unfold crossVal
      split <;> norm_num
    _ = (labelCount I:ℝ):=by simp [labelCount]

omit [Fintype V] [DecidableEq V] in
theorem inactive_rate_zero (c:I→V→Bool) (b:I→Bool) (A:Finset V)
    (h:¬active (fun i=>crosses (c i) A) b) : rate c b A=0 := by
  unfold rate
  have hh:∀ l:Label I,¬crosses (labeledCut c b l) A:=by
    intro l hl
    obtain ⟨x,hx,y,hy,hxy⟩:=hl
    exact h ((active_iff_signature c b A).2 ⟨x,hx,y,hy,fun he=>hxy (congrArg l he)⟩)
  simp [crossVal,hh]

def flip {T:Type*} [DecidableEq T] (u:T) (l:T→Bool) : T→Bool :=
  fun x=>if x=u then !l x else l x

theorem flip_involutive {T:Type*} [DecidableEq T] (u:T) :
    Function.Involutive (flip u) := by
  intro l
  funext x
  by_cases h:x=u <;> simp [flip,h]

omit [Fintype V] [DecidableEq V] in
theorem active_rate_lower (c:I→V→Bool) (b:I→Bool) (A:Finset V)
    (h:active (fun i=>crosses (c i) A) b) : 1/2≤rate c b A := by
  obtain ⟨x,hx,y,hy,hxy⟩:=(active_iff_signature c b A).1 h
  let P:Label I→Prop:=fun l=>crosses (labeledCut c b l) A
  let good:Finset (Label I):=Finset.univ.filter P
  let bad:Finset (Label I):=Finset.univ.filter fun l=>¬P l
  have hc:bad.card≤good.card:=by
    apply Finset.card_le_card_of_injOn (flip (signature c b x))
    · intro l hl
      have hbad:¬P l:=(Finset.mem_filter.1 hl).2
      apply Finset.mem_filter.2
      refine ⟨Finset.mem_univ _,?_⟩
      have he:l (signature c b x)=l (signature c b y):=by
        by_contra he
        exact hbad ⟨x,hx,y,hy,he⟩
      refine ⟨x,hx,y,hy,?_⟩
      change flip (signature c b x) l (signature c b x)≠flip (signature c b x) l (signature c b y)
      simp [flip,hxy.symm,he]
    · intro l _ m _ he
      exact (flip_involutive (signature c b x)).injective he
  have hc2:good.card+bad.card=labelCount I:=Finset.card_filter_add_card_filter_not P
  have hp:0<(labelCount I:ℝ):=by exact_mod_cast labelCount_pos I
  apply (le_div_iff₀ hp).2
  have hs:(∑ l:Label I,crossVal (labeledCut c b l) A)=(good.card:ℝ):=by
    exact Finset.sum_boole P Finset.univ
  rw [hs]
  have hcl: (bad.card:ℝ)≤good.card:=by exact_mod_cast hc
  have hcs:(good.card:ℝ)+bad.card=labelCount I:=by exact_mod_cast hc2
  linarith

def expectation (q:I→ℝ) (c:I→V→Bool) (A:Finset V) : ℝ :=
  ∑ b:I→Bool,mass q b*rate c b A

omit [Fintype V] [DecidableEq V] in
theorem expectation_bounds (q:I→ℝ) (hq0:∀i,0≤q i) (hq1:∀i,q i≤1)
    (c:I→V→Bool) (A:Finset V) :
    (1-∏ i,if crosses (c i) A then q i else 1)/2 ≤ expectation q c A ∧
    expectation q c A ≤ 1-∏ i,if crosses (c i) A then q i else 1 := by
  rw [←active_mass q (fun i=>crosses (c i) A)]
  constructor
  · change (∑ b:I→Bool,if active (fun i=>crosses (c i) A) b then mass q b else 0)/2 ≤ _
    rw [div_eq_mul_inv,Finset.sum_mul]
    apply Finset.sum_le_sum
    intro b _
    by_cases h:active (fun i=>crosses (c i) A) b
    · rw [if_pos h]
      exact mul_le_mul_of_nonneg_left (by simpa [one_div] using active_rate_lower c b A h) (mass_nonneg hq0 hq1 b)
    · rw [if_neg h,inactive_rate_zero c b A h]
      simp
  · apply Finset.sum_le_sum
    intro b _
    by_cases h:active (fun i=>crosses (c i) A) b
    · rw [if_pos h]
      simpa using mul_le_mul_of_nonneg_left (rate_le_one c b A) (mass_nonneg hq0 hq1 b)
    · rw [if_neg h,inactive_rate_zero c b A h]
      simp

def absentProb (w:I→ℝ) (K:ℝ) (i:I) : ℝ := Real.exp (-w i/K)

omit [Fintype I] [DecidableEq I] in
theorem absentProb_nonneg (w:I→ℝ) (K:ℝ) (i:I) : 0≤absentProb w K i :=
  (Real.exp_pos _).le

omit [Fintype I] [DecidableEq I] in
theorem absentProb_le_one (w:I→ℝ) (hw:∀i,0≤w i) (K:ℝ) (hK:0<K) (i:I) :
    absentProb w K i≤1 :=
  Real.exp_le_one_iff.2 (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (hw i)) hK.le)

omit [DecidableEq I] [Fintype V] [DecidableEq V] in
theorem inactive_product_exp (w:I→ℝ) (K:ℝ) (c:I→V→Bool) (A:Finset V) :
    (∏ i,if crosses (c i) A then absentProb w K i else 1)=
      Real.exp (-cutSum w c A/K) := by
  calc
    _ = ∏ i,Real.exp (-(w i*crossVal (c i) A)/K) := by
      apply Finset.prod_congr rfl
      intro i _
      by_cases h:crosses (c i) A <;> simp [h,absentProb,crossVal]
    _ = Real.exp (∑ i, -(w i*crossVal (c i) A)/K):=(Real.exp_sum _ _).symm
    _ = _ := by
      unfold cutSum
      congr 1
      simp only [div_eq_mul_inv,←Finset.sum_mul,Finset.sum_neg_distrib]

theorem exp_sandwich (x:ℝ) (hx:0≤x) :
    (1-Real.exp (-1))*min 1 x ≤ 1-Real.exp (-x) ∧
    1-Real.exp (-x)≤min 1 x := by
  constructor
  · by_cases h:x≤1
    · rw [min_eq_right h]
      have hh:=convexOn_exp.2 (Set.mem_univ (-1:ℝ)) (Set.mem_univ (0:ℝ))
        hx (by linarith:0≤1-x) (by ring:x+(1-x)=1)
      simp only [smul_eq_mul,mul_neg,mul_one,mul_zero,add_zero,Real.exp_zero] at hh
      linarith
    · rw [min_eq_left (by linarith:1≤x),mul_one]
      have hh:=Real.exp_le_exp.mpr (show -x≤ -1 by linarith)
      linarith
  · apply le_min
    · linarith [Real.exp_pos (-x)]
    · linarith [Real.add_one_le_exp (-x)]

theorem scale_min (K s:ℝ) (hK:0<K) : K*min 1 (s/K)=min K s := by
  by_cases h:s≤K
  · rw [min_eq_right h,min_eq_right ((div_le_iff₀ hK).2 (by linarith))]
    field_simp
  · rw [min_eq_left (by linarith: K≤s),min_eq_left ((le_div_iff₀ hK).2 (by linarith))]
    ring

def capConst (K:ℝ) : ℝ:=2*K/(1-Real.exp (-1))
def capCut (c:I→V→Bool) (z:(I→Bool)×Label I) : V→Bool :=
  labeledCut c z.1 z.2
def capWeight (w:I→ℝ) (K:ℝ) (z:(I→Bool)×Label I) : ℝ :=
  capConst K*mass (absentProb w K) z.1/(labelCount I:ℝ)

theorem capWeight_nonneg (w:I→ℝ) (hw:∀i,0≤w i) (K:ℝ) (hK:0<K)
    (z:(I→Bool)×Label I) : 0≤capWeight w K z := by
  have hd:0<1-Real.exp (-1):=by have hh:=Real.exp_lt_one_iff.mpr (show (-1:ℝ)<0 by norm_num); linarith
  unfold capWeight capConst
  exact div_nonneg (mul_nonneg (div_nonneg (by positivity) hd.le)
    (mass_nonneg (absentProb_nonneg w K) (absentProb_le_one w hw K hK) _)) (by positivity)

omit [Fintype V] [DecidableEq V] in
theorem capCutSum_eq (w:I→ℝ) (K:ℝ) (c:I→V→Bool) (A:Finset V) :
    cutSum (capWeight w K) (capCut c) A=capConst K*expectation (absentProb w K) c A := by
  unfold cutSum expectation
  rw [Fintype.sum_prod_type,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro b _
  unfold capWeight capCut rate
  simp only
  rw [←Finset.mul_sum]
  ring

omit [Fintype V] [DecidableEq V] in
/-- Capping a finite nonnegative cut combination yields another explicit
    nonnegative finite cut combination, with the source universal factor. -/
theorem finite_cut_cap (w:I→ℝ) (hw:∀i,0≤w i) (K:ℝ) (hK:0<K)
    (c:I→V→Bool) :
    (∀ z,0≤capWeight w K z) ∧
    ∀ A:Finset V,
      min K (cutSum w c A) ≤ cutSum (capWeight w K) (capCut c) A ∧
      cutSum (capWeight w K) (capCut c) A≤(2/(1-Real.exp (-1)))*min K (cutSum w c A) := by
  refine ⟨capWeight_nonneg w hw K hK,?_⟩
  intro A
  let s:=cutSum w c A
  have hs:0≤s:=cutSum_nonneg w hw c A
  let d:=1-Real.exp (-1)
  have hd:0<d:=by
    have hh:=Real.exp_lt_one_iff.mpr (show (-1:ℝ)<0 by norm_num)
    dsimp [d]
    linarith
  have hb:=expectation_bounds (absentProb w K) (absentProb_nonneg w K)
    (absentProb_le_one w hw K hK) c A
  rw [inactive_product_exp] at hb
  have hneg:-s/K=-(s/K):=neg_div _ _
  change (1-Real.exp (-s/K))/2≤_ ∧ _≤1-Real.exp (-s/K) at hb
  rw [hneg] at hb
  have hsand:=exp_sandwich (s/K) (div_nonneg hs hK.le)
  have hmin:=scale_min K s hK
  rw [capCutSum_eq]
  change min K s≤(2*K/d)*expectation (absentProb w K) c A ∧
    (2*K/d)*expectation (absentProb w K) c A≤(2/d)*min K s
  constructor
  · rw [←hmin]
    have hh:d*min 1 (s/K)≤2*expectation (absentProb w K) c A:=by
      dsimp [d]
      linarith [hsand.1,hb.1]
    have hmul:=mul_le_mul_of_nonneg_left hh hK.le
    calc
      K*min 1 (s/K)≤(2*K*expectation (absentProb w K) c A)/d:=
        (le_div_iff₀ hd).2 (by nlinarith only [hmul])
      _ = _:=by ring
  · rw [←hmin]
    have hh:expectation (absentProb w K) c A≤min 1 (s/K):=hb.2.trans hsand.2
    have hmul:=mul_le_mul_of_nonneg_left hh (show 0≤2*K/d by positivity)
    convert hmul using 1; ring

omit [Fintype I] [DecidableEq I] [Fintype V] [DecidableEq V] in
theorem crossVal_mono (c:V→Bool) {A B:Finset V} (h:A⊆B) :
    crossVal c A≤crossVal c B := by
  unfold crossVal
  split
  · rename_i ha
    obtain ⟨x,hx,y,hy,hxy⟩:=ha
    rw [if_pos ⟨x,h hx,y,h hy,hxy⟩]
  · split <;> norm_num

omit [Fintype I] [DecidableEq I] [Fintype V] in
theorem cross_union (c:V→Bool) {A B:Finset V} (h:∃z,z∈A∧z∈B)
    (hc:crosses c (A∪B)) : crosses c A ∨ crosses c B := by
  obtain ⟨z,hzA,hzB⟩:=h
  obtain ⟨x,hx,y,hy,hxy⟩:=hc
  by_contra hn
  push Not at hn
  have hsame (v:V) (hv:v∈A∪B) : c v=c z := by
    rcases Finset.mem_union.mp hv with ha|hb
    · by_contra hv
      exact hn.1 ⟨v,ha,z,hzA,hv⟩
    · by_contra hv
      exact hn.2 ⟨v,hb,z,hzB,hv⟩
  exact hxy ((hsame x hx).trans (hsame y hy).symm)

omit [Fintype I] [DecidableEq I] [Fintype V] in
theorem crossVal_union_le (c:V→Bool) {A B:Finset V} (h:∃z,z∈A∧z∈B) :
    crossVal c (A∪B)≤crossVal c A+crossVal c B := by
  unfold crossVal
  by_cases hc:crosses c (A∪B)
  · rw [if_pos hc]
    rcases cross_union c h hc with ha|hb
    · rw [if_pos ha]
      split <;> norm_num
    · rw [if_pos hb]
      split <;> norm_num
  · rw [if_neg hc]
    split <;> split <;> norm_num

omit [DecidableEq I] [Fintype V] [DecidableEq V] in
theorem cutSum_mono (w:I→ℝ) (hw:∀i,0≤w i) (c:I→V→Bool) {A B:Finset V}
    (h:A⊆B) : cutSum w c A≤cutSum w c B := by
  apply Finset.sum_le_sum
  intro i _
  exact mul_le_mul_of_nonneg_left (crossVal_mono (c i) h) (hw i)

omit [DecidableEq I] [Fintype V] in
theorem cutSum_union_le (w:I→ℝ) (hw:∀i,0≤w i) (c:I→V→Bool) {A B:Finset V}
    (h:∃z,z∈A∧z∈B) : cutSum w c (A∪B)≤cutSum w c A+cutSum w c B := by
  unfold cutSum
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i _
  rw [←mul_add]
  exact mul_le_mul_of_nonneg_left (crossVal_union_le (c i) h) (hw i)

end DiversityCap

#print axioms DiversityCap.cutSum_nonneg
#print axioms DiversityCap.mass_nonneg
#print axioms DiversityCap.mass_sum
#print axioms DiversityCap.noFactor_prod
#print axioms DiversityCap.inactive_mass
#print axioms DiversityCap.active_mass
#print axioms DiversityCap.active_iff_signature
#print axioms DiversityCap.labelCount_pos
#print axioms DiversityCap.rate_nonneg
#print axioms DiversityCap.rate_le_one
#print axioms DiversityCap.inactive_rate_zero
#print axioms DiversityCap.flip_involutive
#print axioms DiversityCap.active_rate_lower
#print axioms DiversityCap.expectation_bounds
#print axioms DiversityCap.absentProb_nonneg
#print axioms DiversityCap.absentProb_le_one
#print axioms DiversityCap.inactive_product_exp
#print axioms DiversityCap.exp_sandwich
#print axioms DiversityCap.scale_min
#print axioms DiversityCap.capWeight_nonneg
#print axioms DiversityCap.capCutSum_eq
#print axioms DiversityCap.finite_cut_cap
#print axioms DiversityCap.crossVal_mono
#print axioms DiversityCap.cross_union
#print axioms DiversityCap.crossVal_union_le
#print axioms DiversityCap.cutSum_mono
#print axioms DiversityCap.cutSum_union_le
