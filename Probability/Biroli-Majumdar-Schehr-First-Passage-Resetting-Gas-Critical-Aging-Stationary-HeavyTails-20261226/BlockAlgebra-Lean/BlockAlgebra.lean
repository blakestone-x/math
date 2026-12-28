import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Quotient
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.BigOperators.Group.Finset.Pi
import Mathlib.Tactic
open Finset
open Classical
namespace BlockAlgebra
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 4096
variable {I : Type*} [fI : Fintype I] [DecidableEq I]

def agrees (W : Submodule ℝ (I→ℝ)) (i j : I) : Prop := ∀ f∈W, f i=f j

omit [Fintype I] [DecidableEq I] in
theorem agrees_refl (W : Submodule ℝ (I→ℝ)) (i : I) : agrees W i i := by intro f hf; rfl
omit [Fintype I] [DecidableEq I] in
theorem agrees_symm (W : Submodule ℝ (I→ℝ)) {i j : I} (h : agrees W i j) : agrees W j i := by
  intro f hf; exact (h f hf).symm
omit [Fintype I] [DecidableEq I] in
theorem agrees_trans (W : Submodule ℝ (I→ℝ)) {i j k : I}
    (h : agrees W i j) (h' : agrees W j k) : agrees W i k := by
  intro f hf; exact (h f hf).trans (h' f hf)

def block (W : Submodule ℝ (I→ℝ)) (i : I) : Finset I := univ.filter (agrees W i)

def blockIndicator (W : Submodule ℝ (I→ℝ)) (i : I) : I→ℝ :=
  fun j => if agrees W i j then 1 else 0

omit [DecidableEq I] in
theorem block_mem (W : Submodule ℝ (I→ℝ)) (i j : I) : j∈block W i ↔ agrees W i j := by simp [block]

omit [DecidableEq I] in
theorem block_card_pos (W : Submodule ℝ (I→ℝ)) (i : I) : 0<(block W i).card :=
  card_pos.mpr ⟨i,(block_mem W i i).mpr (agrees_refl W i)⟩

omit [DecidableEq I] in
theorem block_eq (W : Submodule ℝ (I→ℝ)) (i j : I) (h : agrees W i j) :
    block W i=block W j := by
  ext k
  rw [block_mem,block_mem]
  exact ⟨fun hk => agrees_trans W (agrees_symm W h) hk,fun hk => agrees_trans W h hk⟩

omit [Fintype I] [DecidableEq I] in
theorem separator (W : Submodule ℝ (I→ℝ)) (hone : (1 : I→ℝ)∈W) (i j : I)
    (h : ¬ agrees W i j) :
    ∃ f : I→ℝ, f∈W ∧ f i=1 ∧ f j=0 := by
  unfold agrees at h
  push Not at h
  obtain ⟨f,hf,hij⟩ := h
  refine ⟨(f i-f j)⁻¹ • (f-f j • (1:I→ℝ)),W.smul_mem _ (W.sub_mem hf (W.smul_mem _ hone)),?_,?_⟩
  · simp [Pi.smul_apply,Pi.sub_apply,smul_eq_mul,inv_mul_cancel₀ (sub_ne_zero.mpr hij)]
  · simp [Pi.smul_apply,Pi.sub_apply,smul_eq_mul]

omit [Fintype I] in
theorem prod_mem (W : Submodule ℝ (I→ℝ)) (hone : (1 : I→ℝ)∈W)
    (hmul : ∀ f∈W, ∀ g∈W, f*g∈W) (s : Finset I) (f : I→I→ℝ)
    (hf : ∀ i∈s, f i∈W) : (∏ i∈s, f i)∈W := by
  induction s using Finset.induction_on with
  | empty => simpa using hone
  | @insert i s hi ih =>
    rw [prod_insert hi]
    exact hmul _ (hf i (mem_insert_self _ _)) _ (ih fun j hj => hf j (mem_insert_of_mem hj))

theorem indicator_mem (W : Submodule ℝ (I→ℝ)) (hone : (1 : I→ℝ)∈W)
    (hmul : ∀ f∈W, ∀ g∈W, f*g∈W) (i : I) :
    blockIndicator W i∈W := by
  let s : Finset I := univ.filter fun j => ¬agrees W i j
  have hsep : ∀ j : I, ∃ f : I→ℝ, f∈W ∧ f i=1 ∧ (j∈s → f j=0) := by
    intro j
    by_cases hj : j∈s
    · obtain ⟨f,hf,hi,hj0⟩ := separator W hone i j (mem_filter.mp hj).2
      exact ⟨f,hf,hi,fun _ => hj0⟩
    · exact ⟨1,hone,rfl,fun h => (hj h).elim⟩
  choose f hf hfi hfj using hsep
  have hprod := prod_mem W hone hmul s f (fun j _ => hf j)
  have heq : (∏ j∈s, f j)=blockIndicator W i := by
    funext k
    simp only [Finset.prod_apply,blockIndicator]
    by_cases hk : agrees W i k
    · rw [if_pos hk]
      apply prod_eq_one
      intro j hj
      rw [← hk (f j) (hf j),hfi]
    · rw [if_neg hk]
      apply prod_eq_zero (i:=k)
      · exact mem_filter.mpr ⟨mem_univ _,hk⟩
      · exact hfj k (mem_filter.mpr ⟨mem_univ _,hk⟩)
  rwa [heq] at hprod

def blockConstant (W : Submodule ℝ (I→ℝ)) (f : I→ℝ) : Prop :=
    ∀ i j, agrees W i j → f i=f j

omit [DecidableEq I] in
theorem block_expansion (W : Submodule ℝ (I→ℝ)) (f : I→ℝ) (hf : blockConstant W f) :
    (∑ i, (f i/(block W i).card) • blockIndicator W i)=f := by
  funext j
  simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,blockIndicator,mul_ite,mul_one,mul_zero]
  rw [← sum_filter]
  have hfilter : (univ.filter fun i => agrees W i j)=block W j := by
    ext i
    simp only [mem_filter,mem_univ,true_and,block_mem]
    exact ⟨agrees_symm W,agrees_symm W⟩
  rw [hfilter]
  calc
    _ = ∑ i∈block W j, f j/(block W j).card := by
      apply sum_congr rfl
      intro i hi
      have hh := (block_mem W j i).mp hi
      rw [← hf j i hh,block_eq W j i hh]
    _ = _ := by
      rw [sum_const,nsmul_eq_mul]
      have hne : ((block W j).card : ℝ) ≠ 0 := by exact_mod_cast (block_card_pos W j).ne'
      field_simp

theorem block_algebra_iff (W : Submodule ℝ (I→ℝ)) (hone : (1 : I→ℝ)∈W)
    (hmul : ∀ f∈W, ∀ g∈W, f*g∈W) (f : I→ℝ) :
    f∈W ↔ blockConstant W f := by
  constructor
  · intro hf i j h
    exact h f hf
  · intro hf
    rw [← block_expansion W f hf]
    apply W.sum_mem
    intro i hi
    exact W.smul_mem _ (indicator_mem W hone hmul i)


def relation (W : Submodule ℝ (I→ℝ)) : Setoid I where
  r := agrees W
  iseqv := ⟨agrees_refl W,agrees_symm W,agrees_trans W⟩

def blockLinearEquiv (W : Submodule ℝ (I→ℝ)) (hone : (1 : I→ℝ)∈W)
    (hmul : ∀ f∈W, ∀ g∈W, f*g∈W) :
    (Quotient (relation W)→ℝ) ≃ₗ[ℝ] W where
  toFun f := ⟨fun i => f (Quotient.mk _ i),(block_algebra_iff W hone hmul _).mpr (fun i j h =>
    congrArg f (Quotient.sound h))⟩
  invFun f := Quotient.lift (fun i => f.val i) (fun i j h => h f.val f.property)
  left_inv f := by
    funext q
    refine Quotient.inductionOn q ?_
    intro i
    rfl
  right_inv f := by
    apply Subtype.ext
    funext i
    rfl
  map_add' f g := by rfl
  map_smul' c f := by rfl

theorem dimension_blocks (W : Submodule ℝ (I→ℝ)) (hone : (1 : I→ℝ)∈W)
    (hmul : ∀ f∈W, ∀ g∈W, f*g∈W) :
    Module.finrank ℝ W = Nat.card (Quotient (relation W)) := by
  letI : Fintype (Quotient (relation W)) := Fintype.ofFinite _
  rw [← (blockLinearEquiv W hone hmul).finrank_eq]
  simp [Nat.card_eq_fintype_card]

omit [DecidableEq I] in
theorem blocks_disjoint (W : Submodule ℝ (I→ℝ)) (i j : I) (h : ¬agrees W i j) :
    Disjoint (block W i) (block W j) := by
  apply disjoint_left.mpr
  intro k hk hk'
  exact h (agrees_trans W ((block_mem W i k).mp hk)
    (agrees_symm W ((block_mem W j k).mp hk')))

omit [DecidableEq I] in
theorem block_cover (W : Submodule ℝ (I→ℝ)) :
    ∀ i : I, ∃ j : I, i∈block W j := by
  intro i
  exact ⟨i,(block_mem W i i).mpr (agrees_refl W i)⟩


open Filter Topology

def positive (v : I→ℝ) : Prop := ∀ i, 0<v i

def weightedReciprocalClosed (W : Submodule ℝ (I→ℝ)) (d : I→ℝ) : Prop :=
  ∀ w∈W, positive w → (fun i => d i/w i)∈W

def perturb (v : I→ℝ) (t : ℝ) : I→ℝ := 1+t•v

omit [Fintype I] [DecidableEq I] in
theorem perturb_mem (W : Submodule ℝ (I→ℝ)) (hone : (1:I→ℝ)∈W) (v : I→ℝ)
    (hv : v∈W) (t : ℝ) : perturb v t∈W := W.add_mem hone (W.smul_mem t hv)

omit [Fintype I] [DecidableEq I] in
theorem perturb_apply (v : I→ℝ) (t : ℝ) (i : I) : perturb v t i=1+t*v i := rfl

omit [DecidableEq I] in
theorem perturb_pos_eventual (v : I→ℝ) : ∀ᶠ t in 𝓝 (0:ℝ), positive (perturb v t) := by
  unfold positive
  rw [eventually_all]
  intro i
  simp only [perturb_apply]
  have h : Tendsto (fun t : ℝ => 1+t*v i) (𝓝 0) (𝓝 1) := by
    have hc := continuousAt_const (y:=(1:ℝ)) (x:=(0:ℝ))
    have hd := continuousAt_id (x:=(0:ℝ))
    have he := continuousAt_const (y:=v i) (x:=(0:ℝ))
    simpa using (hc.add (hd.mul he)).tendsto
  exact h.eventually (lt_mem_nhds (by norm_num : (0:ℝ)<1))

omit [Fintype I] [DecidableEq I] in
theorem weight_mem (W : Submodule ℝ (I→ℝ)) (hone : (1:I→ℝ)∈W) (d : I→ℝ)
    (h : weightedReciprocalClosed W d) : d∈W := by
  simpa using h 1 hone (fun _ => by norm_num)

omit [DecidableEq I] in
include fI in
theorem diagonal_mem (W : Submodule ℝ (I→ℝ)) (hone : (1:I→ℝ)∈W)
    (d v : I→ℝ) (hv : v∈W) (h : weightedReciprocalClosed W d) :
    d*v∈W := by
  let g : ℝ→I→ℝ := fun t i => d i*v i/(1+t*v i)
  have ht : Tendsto g (𝓝[≠] (0:ℝ)) (𝓝 (d*v)) := by
    apply tendsto_pi_nhds.mpr
    intro i
    have hc : ContinuousAt (fun t : ℝ => d i*v i/(1+t*v i)) 0 := by
      fun_prop (disch := norm_num)
    have hh := hc.tendsto.mono_left (nhdsWithin_le_nhds : 𝓝[≠] (0:ℝ) ≤ 𝓝 0)
    simpa [g,Pi.mul_apply] using hh
  have hev : ∀ᶠ t in 𝓝[≠] (0:ℝ), g t∈W := by
    have hpos := (perturb_pos_eventual v).filter_mono (nhdsWithin_le_nhds : 𝓝[≠] (0:ℝ) ≤ 𝓝 0)
    have hne : ∀ᶠ t in 𝓝[≠] (0:ℝ), t≠0 := self_mem_nhdsWithin
    filter_upwards [hpos,hne] with t hp hn
    have hrec := h (perturb v t) (perturb_mem W hone v hv t) hp
    have hdiff := W.smul_mem (-t⁻¹) (W.sub_mem hrec (weight_mem W hone d h))
    have heq : (-t⁻¹) • ((fun i => d i / perturb v t i)-d) = g t := by
      funext i
      simp only [Pi.smul_apply,Pi.sub_apply,smul_eq_mul,perturb_apply,g]
      have hden : 1+t*v i≠0 := (hp i).ne'
      field_simp
      ring
    rwa [heq] at hdiff
  exact W.closed_of_finiteDimensional.mem_of_tendsto ht hev

def diagMap (W : Submodule ℝ (I→ℝ)) (d : I→ℝ)
    (hd : ∀ v∈W, d*v∈W) : W→ₗ[ℝ] W where
  toFun v := ⟨d*v.val,hd _ v.property⟩
  map_add' v w := by
    apply Subtype.ext
    funext i
    simp only [Pi.mul_apply,Submodule.coe_add,Pi.add_apply]
    ring
  map_smul' c v := by
    apply Subtype.ext
    funext i
    simp only [Pi.mul_apply,Submodule.coe_smul,Pi.smul_apply,smul_eq_mul,RingHom.id_apply]
    ring

omit [Fintype I] [DecidableEq I] in
theorem diagMap_inj (W : Submodule ℝ (I→ℝ)) (d : I→ℝ) (hd : ∀ v∈W, d*v∈W)
    (hp : positive d) : Function.Injective (diagMap W d hd) := by
  intro v w h
  apply Subtype.ext
  funext i
  have hh := congrFun (congrArg Subtype.val h) i
  change d i*v.val i=d i*w.val i at hh
  exact (mul_left_cancel₀ (hp i).ne' hh)

omit [DecidableEq I] in
theorem reciprocal_mem (W : Submodule ℝ (I→ℝ)) (hone : (1:I→ℝ)∈W)
    (d w : I→ℝ) (hd : positive d) (hw : w∈W) (hp : positive w)
    (h : weightedReciprocalClosed W d) : (fun i => 1/w i)∈W := by
  let D := diagMap W d (fun v hv => diagonal_mem W hone d v hv h)
  have hsurj : Function.Surjective D := LinearMap.injective_iff_surjective.mp (diagMap_inj _ _ _ hd)
  obtain ⟨v,hv⟩ := hsurj ⟨fun i => d i/w i,h w hw hp⟩
  have he : v.val=(fun i => 1/w i) := by
    funext i
    have hh := congrFun (congrArg Subtype.val hv) i
    change d i*v.val i=d i/w i at hh
    apply mul_left_cancel₀ (hd i).ne'
    rw [hh,mul_one_div]
  exact he ▸ v.property

omit [DecidableEq I] in
include fI in
theorem square_mem (W : Submodule ℝ (I→ℝ)) (hone : (1:I→ℝ)∈W)
    (v : I→ℝ) (hv : v∈W)
    (h : ∀ w∈W,positive w→(fun i=>1/w i)∈W) : v*v∈W := by
  let g : ℝ→I→ℝ := fun t i => v i*v i/(1+t*v i)
  have ht : Tendsto g (𝓝[≠] (0:ℝ)) (𝓝 (v*v)) := by
    apply tendsto_pi_nhds.mpr
    intro i
    have hc : ContinuousAt (fun t : ℝ => v i*v i/(1+t*v i)) 0 := by fun_prop (disch := norm_num)
    simpa [g,Pi.mul_apply] using hc.tendsto.mono_left (nhdsWithin_le_nhds : 𝓝[≠] (0:ℝ) ≤ 𝓝 0)
  have hev : ∀ᶠ t in 𝓝[≠] (0:ℝ), g t∈W := by
    have hpos := (perturb_pos_eventual v).filter_mono (nhdsWithin_le_nhds : 𝓝[≠] (0:ℝ) ≤ 𝓝 0)
    have hne : ∀ᶠ t in 𝓝[≠] (0:ℝ), t≠0 := self_mem_nhdsWithin
    filter_upwards [hpos,hne] with t hp hn
    have hrec := h (perturb v t) (perturb_mem W hone v hv t) hp
    have hdiff := W.smul_mem ((t*t)⁻¹) (W.add_mem (W.sub_mem hrec hone) (W.smul_mem t hv))
    have heq : (t*t)⁻¹ • (((fun i => 1/perturb v t i)-1)+t•v)=g t := by
      funext i
      simp only [Pi.smul_apply,Pi.sub_apply,Pi.add_apply,Pi.one_apply,smul_eq_mul,perturb_apply,g]
      have hden : 1+t*v i≠0 := (hp i).ne'
      field_simp
      ring
    rwa [heq] at hdiff
  exact W.closed_of_finiteDimensional.mem_of_tendsto ht hev

omit [DecidableEq I] in
theorem weighted_reciprocal_mul (W : Submodule ℝ (I→ℝ)) (hone : (1:I→ℝ)∈W)
    (d : I→ℝ) (hd : positive d) (h : weightedReciprocalClosed W d)
    (v : I→ℝ) (hv : v∈W) (z : I→ℝ) (hz : z∈W) :
    v*z∈W := by
  have hr : ∀ w∈W,positive w→(fun i=>1/w i)∈W :=
    fun w hw hp => reciprocal_mem W hone d w hd hw hp h
  have hs := square_mem W hone (v+z) (W.add_mem hv hz) hr
  have hvv := square_mem W hone v hv hr
  have hzz := square_mem W hone z hz hr
  have hh := W.smul_mem (1/2:ℝ) (W.sub_mem (W.sub_mem hs hvv) hzz)
  have he : (1/2:ℝ) • ((v+z)*(v+z)-v*v-z*z)=v*z := by
    funext i
    simp only [Pi.smul_apply,Pi.sub_apply,Pi.mul_apply,Pi.add_apply,smul_eq_mul]
    ring
  rwa [he] at hh

theorem weighted_reciprocal_blocks (W : Submodule ℝ (I→ℝ)) (hone : (1:I→ℝ)∈W)
    (d : I→ℝ) (hd : positive d) (h : weightedReciprocalClosed W d) (v : I→ℝ) :
    v∈W ↔ blockConstant W v :=
  block_algebra_iff W hone (weighted_reciprocal_mul W hone d hd h) v


def ambientDiag (d : I→ℝ) : (I→ℝ)→ₗ[ℝ](I→ℝ) where
  toFun v := d*v
  map_add' v w := by funext i; simp [Pi.mul_apply,Pi.add_apply]; ring
  map_smul' c v := by funext i; simp [Pi.mul_apply,Pi.smul_apply,smul_eq_mul]; ring

def normalize (V : Submodule ℝ (I→ℝ)) (x0 : I→ℝ) : Submodule ℝ (I→ℝ) :=
  V.comap (ambientDiag x0)

omit [Fintype I] [DecidableEq I] in
theorem normalize_one (V : Submodule ℝ (I→ℝ)) (x0 : I→ℝ) (hx : x0∈V) :
    (1:I→ℝ)∈normalize V x0 := by
  change x0*1∈V
  simpa using hx

omit [Fintype I] [DecidableEq I] in
theorem normalize_recip (V : Submodule ℝ (I→ℝ)) (x0 c : I→ℝ) (hx : positive x0)
    (h : weightedReciprocalClosed V c) :
    weightedReciprocalClosed (normalize V x0) (fun i=>c i/(x0 i)^2) := by
  intro w hw hp
  have hv : x0*w∈V := hw
  have hvp : positive (x0*w) := fun i => mul_pos (hx i) (hp i)
  have hh := h (x0*w) hv hvp
  change x0*(fun i => c i/(x0 i)^2/w i)∈V
  have he : x0*(fun i => c i/(x0 i)^2/w i)=(fun i=>c i/(x0*w) i) := by
    funext i
    simp only [Pi.mul_apply]
    field_simp [(hx i).ne',(hp i).ne']
  rwa [he]

theorem positive_weighted_block (V : Submodule ℝ (I→ℝ)) (x0 c : I→ℝ)
    (hx : x0∈V) (hxp : positive x0) (hcp : positive c)
    (h : weightedReciprocalClosed V c) (v : I→ℝ) :
    x0*v∈V ↔ blockConstant (normalize V x0) v := by
  exact weighted_reciprocal_blocks (normalize V x0) (normalize_one V x0 hx)
    (fun i => c i/(x0 i)^2) (fun i => div_pos (hcp i) (sq_pos_of_pos (hxp i)))
    (normalize_recip V x0 c hxp h) v

theorem normalized_indicator (V : Submodule ℝ (I→ℝ)) (x0 c : I→ℝ)
    (hx : x0∈V) (hxp : positive x0) (hcp : positive c)
    (h : weightedReciprocalClosed V c) (i : I) :
    x0*blockIndicator (normalize V x0) i∈V := by
  exact indicator_mem (normalize V x0) (normalize_one V x0 hx)
    (weighted_reciprocal_mul (normalize V x0) (normalize_one V x0 hx)
      (fun i => c i/(x0 i)^2) (fun i => div_pos (hcp i) (sq_pos_of_pos (hxp i)))
      (normalize_recip V x0 c hxp h)) i

theorem weighted_block_expansion (V : Submodule ℝ (I→ℝ)) (x0 c v : I→ℝ)
    (hx : x0∈V) (hxp : positive x0) (hcp : positive c)
    (h : weightedReciprocalClosed V c) (hv : v∈V) :
    let W := normalize V x0
    (∑ i, ((v i/x0 i)/(block W i).card) • (x0*blockIndicator W i))=v := by
  dsimp
  let w : I→ℝ := fun i => v i/x0 i
  have he : x0*w=v := by
    funext i
    simp only [Pi.mul_apply,w]
    field_simp [(hxp i).ne']
  have hw : blockConstant (normalize V x0) w :=
    (positive_weighted_block V x0 c hx hxp hcp h w).mp (he.symm ▸ hv)
  have hsum := block_expansion (normalize V x0) w hw
  calc
    _ = x0*(∑ i, (w i/(block (normalize V x0) i).card) •
      blockIndicator (normalize V x0) i) := by
      rw [mul_sum]
      apply sum_congr rfl
      intro i hi
      funext j
      simp only [Pi.smul_apply,Pi.mul_apply,smul_eq_mul,w]
      ring
    _ = _ := by rw [hsum,he]


def normalEquiv (V : Submodule ℝ (I→ℝ)) (x0 : I→ℝ) (hp : positive x0) :
    normalize V x0 ≃ₗ[ℝ] V where
  toFun v := ⟨x0*v.val,v.property⟩
  invFun v := ⟨fun i => v.val i/x0 i,by
    change x0*(fun i => v.val i/x0 i)∈V
    have he : x0*(fun i=>v.val i/x0 i)=v.val := by
      funext i
      simp only [Pi.mul_apply]
      field_simp [(hp i).ne']
    rw [he]
    exact v.property⟩
  left_inv v := by
    apply Subtype.ext
    funext i
    change (x0 i*v.val i)/x0 i=v.val i
    field_simp [(hp i).ne']
  right_inv v := by
    apply Subtype.ext
    funext i
    change x0 i*(v.val i/x0 i)=v.val i
    field_simp [(hp i).ne']
  map_add' v w := by
    apply Subtype.ext
    funext i
    change x0 i*(v.val i+w.val i)=x0 i*v.val i+x0 i*w.val i
    ring
  map_smul' c v := by
    apply Subtype.ext
    funext i
    change x0 i*(c*v.val i)=c*(x0 i*v.val i)
    ring

theorem weighted_dimension (V : Submodule ℝ (I→ℝ)) (x0 c : I→ℝ)
    (hx : x0∈V) (hxp : positive x0) (hcp : positive c)
    (h : weightedReciprocalClosed V c) :
    Module.finrank ℝ V=Nat.card (Quotient (relation (normalize V x0))) := by
  rw [← (normalEquiv V x0 hxp).finrank_eq]
  exact dimension_blocks (normalize V x0) (normalize_one V x0 hx)
    (weighted_reciprocal_mul (normalize V x0) (normalize_one V x0 hx)
      (fun i => c i/(x0 i)^2) (fun i => div_pos (hcp i) (sq_pos_of_pos (hxp i)))
      (normalize_recip V x0 c hxp h))

omit [Fintype I] [DecidableEq I] in
theorem weighted_indicator_support (V : Submodule ℝ (I→ℝ)) (x0 : I→ℝ)
    (hp : positive x0) (i j : I) :
    (x0*blockIndicator (normalize V x0) i) j > 0 ↔ agrees (normalize V x0) i j := by
  simp only [Pi.mul_apply,blockIndicator]
  split <;> simp_all [hp j]

omit [Fintype I] [DecidableEq I] in
theorem weighted_indicator_zero (V : Submodule ℝ (I→ℝ)) (x0 : I→ℝ)
    (hp : positive x0) (i j : I) :
    (x0*blockIndicator (normalize V x0) i) j = 0 ↔ ¬agrees (normalize V x0) i j := by
  simp only [Pi.mul_apply,blockIndicator]
  split <;> simp_all [(hp j).ne']


omit [Fintype I] [DecidableEq I] in
theorem block_reciprocal (W : Submodule ℝ (I→ℝ))
    (hblock : ∀ v : I→ℝ, v∈W ↔ blockConstant W v)
    (d : I→ℝ) (hd : d∈W) :
    weightedReciprocalClosed W d := by
  intro w hw hp
  apply (hblock _).mpr
  intro i j hij
  change d i/w i=d j/w j
  rw [(hblock d).mp hd i j hij,(hblock w).mp hw i j hij]

theorem exists_positive_reciprocal_iff_blocks (W : Submodule ℝ (I→ℝ))
    (hone : (1:I→ℝ)∈W) :
    (∃ d : I→ℝ, positive d ∧ weightedReciprocalClosed W d) ↔
    ∀ v : I→ℝ, v∈W ↔ blockConstant W v := by
  constructor
  · rintro ⟨d,hd,hr⟩ v
    exact weighted_reciprocal_blocks W hone d hd hr v
  · intro hb
    exact ⟨1,fun _ => by norm_num,block_reciprocal W hb 1 hone⟩

omit [Fintype I] [DecidableEq I] in
theorem weighted_ray_disjoint (V : Submodule ℝ (I→ℝ)) (x0 : I→ℝ) (i j : I)
    (h : ¬agrees (normalize V x0) i j) (k : I) :
    (x0*blockIndicator (normalize V x0) i) k *
      (x0*blockIndicator (normalize V x0) j) k=0 := by
  simp only [Pi.mul_apply,blockIndicator]
  by_cases hi : agrees (normalize V x0) i k
  · have hj : ¬agrees (normalize V x0) j k := fun hk =>
      h (agrees_trans _ hi (agrees_symm _ hk))
    simp [hi,hj]
  · simp [hi]

omit [DecidableEq I] in
theorem weighted_ray_inner_zero (V : Submodule ℝ (I→ℝ)) (x0 : I→ℝ) (i j : I)
    (h : ¬agrees (normalize V x0) i j) :
    (∑ k, (x0*blockIndicator (normalize V x0) i) k *
        (x0*blockIndicator (normalize V x0) j) k)=0 := by
  exact sum_eq_zero fun k _ => weighted_ray_disjoint V x0 i j h k


def weightedBlockEquiv (V : Submodule ℝ (I→ℝ)) (x0 c : I→ℝ)
    (hx : x0∈V) (hxp : positive x0) (hcp : positive c)
    (h : weightedReciprocalClosed V c) :
    (Quotient (relation (normalize V x0))→ℝ) ≃ₗ[ℝ] V :=
  (blockLinearEquiv (normalize V x0) (normalize_one V x0 hx)
    (weighted_reciprocal_mul (normalize V x0) (normalize_one V x0 hx)
      (fun i => c i/(x0 i)^2) (fun i => div_pos (hcp i) (sq_pos_of_pos (hxp i)))
      (normalize_recip V x0 c hxp h))).trans (normalEquiv V x0 hxp)

theorem weightedBlockEquiv_apply (V : Submodule ℝ (I→ℝ)) (x0 c : I→ℝ)
    (hx : x0∈V) (hxp : positive x0) (hcp : positive c)
    (h : weightedReciprocalClosed V c)
    (f : Quotient (relation (normalize V x0))→ℝ) (i : I) :
    (weightedBlockEquiv V x0 c hx hxp hcp h f).val i=x0 i*f (Quotient.mk _ i) := rfl

theorem cone_iff_positive_coeffs (V : Submodule ℝ (I→ℝ)) (x0 c : I→ℝ)
    (hx : x0∈V) (hxp : positive x0) (hcp : positive c)
    (h : weightedReciprocalClosed V c)
    (f : Quotient (relation (normalize V x0))→ℝ) :
    positive (weightedBlockEquiv V x0 c hx hxp hcp h f).val ↔ ∀ q,0<f q := by
  constructor
  · intro hp q
    refine Quotient.inductionOn q ?_
    intro i
    have hi := hp i
    rw [weightedBlockEquiv_apply] at hi
    exact (mul_pos_iff_of_pos_left (hxp i)).mp hi
  · intro hf i
    rw [weightedBlockEquiv_apply]
    exact mul_pos (hxp i) (hf (Quotient.mk _ i))

theorem weightedBlockEquiv_indicator (V : Submodule ℝ (I→ℝ)) (x0 c : I→ℝ)
    (hx : x0∈V) (hxp : positive x0) (hcp : positive c)
    (h : weightedReciprocalClosed V c) (i : I) :
    (weightedBlockEquiv V x0 c hx hxp hcp h
      (fun q => if q=Quotient.mk _ i then 1 else 0)).val =
      x0*blockIndicator (normalize V x0) i := by
  funext j
  rw [weightedBlockEquiv_apply]
  simp only [Pi.mul_apply,blockIndicator]
  congr 1
  have he : Quotient.mk (relation (normalize V x0)) j=Quotient.mk _ i ↔ agrees (normalize V x0) i j :=
    ⟨fun hj => agrees_symm _ (Quotient.exact hj),fun hj => Quotient.sound (agrees_symm _ hj)⟩
  by_cases h' : agrees (normalize V x0) i j
  · rw [if_pos (he.mpr h'),if_pos h']
  · rw [if_neg (fun hj => h' (he.mp hj)),if_neg h']

end
end BlockAlgebra

#print axioms BlockAlgebra.agrees_refl
#print axioms BlockAlgebra.agrees_symm
#print axioms BlockAlgebra.agrees_trans
#print axioms BlockAlgebra.block_mem
#print axioms BlockAlgebra.block_card_pos
#print axioms BlockAlgebra.block_eq
#print axioms BlockAlgebra.separator
#print axioms BlockAlgebra.prod_mem
#print axioms BlockAlgebra.indicator_mem
#print axioms BlockAlgebra.block_expansion
#print axioms BlockAlgebra.block_algebra_iff
#print axioms BlockAlgebra.dimension_blocks
#print axioms BlockAlgebra.blocks_disjoint
#print axioms BlockAlgebra.block_cover
#print axioms BlockAlgebra.perturb_mem
#print axioms BlockAlgebra.perturb_apply
#print axioms BlockAlgebra.perturb_pos_eventual
#print axioms BlockAlgebra.weight_mem
#print axioms BlockAlgebra.diagonal_mem
#print axioms BlockAlgebra.diagMap_inj
#print axioms BlockAlgebra.reciprocal_mem
#print axioms BlockAlgebra.square_mem
#print axioms BlockAlgebra.weighted_reciprocal_mul
#print axioms BlockAlgebra.weighted_reciprocal_blocks
#print axioms BlockAlgebra.normalize_one
#print axioms BlockAlgebra.normalize_recip
#print axioms BlockAlgebra.positive_weighted_block
#print axioms BlockAlgebra.normalized_indicator
#print axioms BlockAlgebra.weighted_block_expansion
#print axioms BlockAlgebra.weighted_dimension
#print axioms BlockAlgebra.weighted_indicator_support
#print axioms BlockAlgebra.weighted_indicator_zero
#print axioms BlockAlgebra.block_reciprocal
#print axioms BlockAlgebra.exists_positive_reciprocal_iff_blocks
#print axioms BlockAlgebra.weighted_ray_disjoint
#print axioms BlockAlgebra.weighted_ray_inner_zero
#print axioms BlockAlgebra.weightedBlockEquiv_apply
#print axioms BlockAlgebra.cone_iff_positive_coeffs
#print axioms BlockAlgebra.weightedBlockEquiv_indicator
