import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

namespace CubePrefix
open Finset
open scoped BigOperators
noncomputable section

abbrev Word (q n : ℕ) := Fin n→Fin q
def children {q n : ℕ} (P : Finset (Word q n)) : Finset (Word q (n+1)) :=
  (P×ˢ(univ : Finset (Fin q))).image (fun a=>Fin.snoc a.1 a.2)

theorem snoc_pair_inj {q n : ℕ} :
    Function.Injective (fun a : Word q n × Fin q=> @Fin.snoc n (fun _=>Fin q) a.1 a.2) := by
  intro a b h
  exact Prod.ext (Fin.snoc_inj.mp h).1 (Fin.snoc_inj.mp h).2

theorem children_card {q n : ℕ} (P : Finset (Word q n)) :
    (children P).card=q*P.card := by
  unfold children
  rw [card_image_of_injective _ snoc_pair_inj,card_product,card_univ,Fintype.card_fin,Nat.mul_comm]

theorem mem_children {q n : ℕ} (P : Finset (Word q n)) (u : Word q (n+1)) :
    u∈children P ↔ Fin.init u∈P := by
  constructor
  · intro h
    obtain ⟨a,ha,rfl⟩ := mem_image.mp h
    simpa [Fin.init_snoc] using (mem_product.mp ha).1
  · intro h
    exact mem_image.mpr ⟨(Fin.init u,u (Fin.last n)),mem_product.mpr ⟨h,mem_univ _⟩,Fin.snoc_init_self _⟩

structure Tree (q : ℕ) where
  level : (n : ℕ)→Finset (Word q n)
  root : level 0=univ
  nested : ∀ n,level (n+1)⊆children (level n)

def missing {q : ℕ} (T : Tree q) (n : ℕ) := children (T.level n) \ T.level (n+1)

theorem missing_card {q : ℕ} (T : Tree q) (n : ℕ) :
    (missing T n).card=q*(T.level n).card-(T.level (n+1)).card := by
  rw [missing,card_sdiff_of_subset (T.nested n),children_card]

theorem reconstruct {q : ℕ} (T : Tree q) (n : ℕ) :
    children (T.level n) \ missing T n=T.level (n+1) := by
  unfold missing
  ext u
  simp only [mem_sdiff,not_and,not_not]
  constructor
  · rintro ⟨h1,h2⟩
    exact h2 h1
  · intro h
    exact ⟨T.nested n h,fun _=>h⟩

def fraction {q : ℕ} (T : Tree q) (n : ℕ) : ℝ := ((T.level n).card:ℝ)/q^n
def loss {q : ℕ} (T : Tree q) (n : ℕ) : ℝ := ((missing T n).card:ℝ)/q^(n+1)

theorem fraction_root {q : ℕ} (T : Tree q) : fraction T 0=1 := by
  simp [fraction,T.root]

theorem fraction_nonneg {q : ℕ} (T : Tree q) (n : ℕ) : 0≤fraction T n := by unfold fraction; positivity

theorem fraction_le_one {q : ℕ} (hq : 0<q) (T : Tree q) (n : ℕ) : fraction T n≤1 := by
  have h : (T.level n).card≤q^n := by simpa [Fintype.card_fun,Fintype.card_fin] using card_le_univ (T.level n)
  unfold fraction
  apply (div_le_iff₀ (by positivity : 0<(q:ℝ)^n)).mpr
  rw [one_mul]
  exact_mod_cast h

theorem loss_nonneg {q : ℕ} (T : Tree q) (n : ℕ) : 0≤loss T n := by unfold loss; positivity

theorem loss_telescope {q : ℕ} (hq : 0<q) (T : Tree q) (n : ℕ) :
    loss T n=fraction T n-fraction T (n+1) := by
  have hle := card_le_card (T.nested n)
  rw [children_card] at hle
  unfold loss fraction
  rw [missing_card,Nat.cast_sub hle,Nat.cast_mul,pow_succ]
  have hq' : (q:ℝ)≠0 := by exact_mod_cast hq.ne'
  have hp : (q:ℝ)^n≠0 := by positivity
  field_simp

theorem loss_le_one {q : ℕ} (hq : 0<q) (T : Tree q) (n : ℕ) :
    loss T n≤1 := by
  rw [loss_telescope hq]
  linarith [fraction_le_one hq T n,fraction_nonneg T (n+1)]

theorem loss_budget {q : ℕ} (hq : 0<q) (T : Tree q) (N : ℕ) :
    ∑ n∈range N,loss T n=1-fraction T N := by
  induction N with
  | zero => simp [fraction_root]
  | succ N ih =>
    rw [sum_range_succ,ih,loss_telescope hq]
    ring

theorem missing_prefix_inj {q : ℕ} (T U : Tree q) (N : ℕ)
    (h : ∀ n<N,missing T n=missing U n) : T.level N=U.level N := by
  induction N with
  | zero => rw [T.root,U.root]
  | succ N ih =>
    have he := ih (fun n hn=>h n (by omega))
    rw [←reconstruct T N,←reconstruct U N,he,h N (by omega)]

abbrev Trunc (q N : ℕ) := (i : Fin (N+1))→Finset (Word q i.val)
def Valid {q N : ℕ} (T : Trunc q N) : Prop :=
  T 0=univ ∧ ∀ i : Fin N, T i.succ⊆children (T i.castSucc)

def code {q N : ℕ} (T : Trunc q N) (i : Fin N) :
    Finset (Word q (i.val+1)) := children (T i.castSucc) \ T i.succ

theorem code_reconstruct {q N : ℕ} (T : Trunc q N) (hT : Valid T) (i : Fin N) :
    children (T i.castSucc) \ code T i=T i.succ := by
  unfold code
  exact Finset.sdiff_sdiff_eq_self (hT.2 i)

theorem code_inj {q N : ℕ} (T U : Trunc q N) (hT : Valid T) (hU : Valid U)
    (hc : ∀ i,code T i=code U i) : T=U := by
  funext i
  induction i using Fin.induction with
  | zero => rw [hT.1,hU.1]
  | succ i ih =>
    rw [←code_reconstruct T hT i,←code_reconstruct U hU i,ih,hc i]

theorem fixed_cardinality_sets {α : Type*} [Fintype α] [DecidableEq α] (m : ℕ) :
    Nat.card {S : Finset α // S.card=m} = Nat.choose (Fintype.card α) m := by
  classical
  let e : {S : Finset α // S.card=m} ≃ ↥((univ : Finset α).powersetCard m) :=
    Equiv.subtypeEquivRight (fun S=>by simp [mem_powersetCard])
  rw [Nat.card_congr e,Nat.card_eq_fintype_card,Fintype.card_coe,card_powersetCard,card_univ]

abbrev CountClass {q N : ℕ} (m : Fin N→ℕ) :=
  {T : Trunc q N // Valid T ∧ ∀ i,(code T i).card=m i}
abbrev MissingCode {q N : ℕ} (m : Fin N→ℕ) :=
  (i : Fin N)→{S : Finset (Word q (i.val+1)) // S.card=m i}

theorem fixed_count_encoding {q N : ℕ} (m : Fin N→ℕ) :
    Nat.card (CountClass (q:=q) m)≤∏ i : Fin N,Nat.choose (q^(i.val+1)) (m i) := by
  classical
  let f : CountClass (q:=q) m→MissingCode (q:=q) m := fun T i=>⟨code T.val i,T.property.2 i⟩
  have hi : Function.Injective f := by
    intro T U he
    apply Subtype.ext
    apply code_inj T.val U.val T.property.1 U.property.1
    intro i
    exact congrArg Subtype.val (congrFun he i)
  have h := Nat.card_le_card_of_injective f hi
  apply h.trans_eq
  rw [Nat.card_eq_fintype_card,Fintype.card_pi]
  apply prod_congr rfl
  intro i _
  rw [←Nat.card_eq_fintype_card,fixed_cardinality_sets,Fintype.card_fun,Fintype.card_fin,Fintype.card_fin]

theorem count_vector_bound (q N : ℕ) :
    Nat.card {m : Fin N→ℕ // ∀ i,m i≤q^(i.val+1)} =
      ∏ i : Fin N,(q^(i.val+1)+1) := by
  classical
  let e : {m : Fin N→ℕ // ∀ i,m i≤q^(i.val+1)} ≃ ((i : Fin N)→Fin (q^(i.val+1)+1)) :=
    ⟨fun m i=>⟨m.val i,by have h:=m.property i; omega⟩,
      fun m=>⟨fun i=>(m i).val,fun i=>by change (m i).val≤q^(i.val+1); have h:=(m i).isLt; omega⟩,
      fun m=>rfl,fun m=>rfl⟩
  rw [Nat.card_congr e,Nat.card_eq_fintype_card,Fintype.card_pi]
  simp

def H (x : ℝ) : ℝ := (Real.negMulLog x+Real.negMulLog (1-x))/Real.log 2

theorem H_zero : H 0=0 := by simp [H]
theorem H_symm (x : ℝ) : H (1-x)=H x := by
  unfold H
  rw [show 1-(1-x)=x by ring,add_comm]
theorem H_nonneg (x : ℝ) (hx : x∈Set.Icc 0 1) : 0≤H x := by
  unfold H
  have h1 := Real.negMulLog_nonneg hx.1 hx.2
  have h2 := Real.negMulLog_nonneg (show 0≤1-x by linarith [hx.2]) (show 1-x≤1 by linarith [hx.1])
  positivity

theorem H_half : H (1/2)=1 := by
  unfold H
  rw [show (1:ℝ)-1/2=1/2 by ring]
  simp only [Real.negMulLog_def]
  rw [Real.log_div (by norm_num : (1:ℝ)≠0) (by norm_num : (2:ℝ)≠0),Real.log_one]
  have h : Real.log 2≠0 := (Real.log_pos (by norm_num)).ne'
  field_simp [h]
  ring

theorem H_continuous : Continuous H := by
  unfold H
  fun_prop

theorem H_strictConcave : StrictConcaveOn ℝ (Set.Icc 0 1) H := by
  refine ⟨convex_Icc _ _,?_⟩
  intro x hx y hy hxy a b ha hb hab
  have h1 := Real.strictConcaveOn_negMulLog.2 (show x∈Set.Ici 0 from hx.1)
    (show y∈Set.Ici 0 from hy.1) hxy ha hb hab
  have h2 := Real.concaveOn_negMulLog.2
    (show (1-x)∈Set.Ici 0 from by have := hx.2; change (0:ℝ)≤1-x; linarith)
    (show (1-y)∈Set.Ici 0 from by have := hy.2; change (0:ℝ)≤1-y; linarith)
    ha.le hb.le hab
  simp only [smul_eq_mul] at h1 h2 ⊢
  rw [show a*(1-x)+b*(1-y)=1-(a*x+b*y) by nlinarith] at h2
  unfold H
  rw [show a*((Real.negMulLog x+Real.negMulLog (1-x))/Real.log 2)+
      b*((Real.negMulLog y+Real.negMulLog (1-y))/Real.log 2)=
      (a*(Real.negMulLog x+Real.negMulLog (1-x))+b*(Real.negMulLog y+Real.negMulLog (1-y)))/Real.log 2 by ring]
  exact div_lt_div_of_pos_right (by linarith) (Real.log_pos (by norm_num))

theorem H_strictMono : StrictMonoOn H (Set.Icc 0 (1/2)) := by
  intro x hx y hy hxy
  have hx' : x<1/2 := hxy.trans_le hy.2
  let b := (y-x)/(1-2*x)
  let a := 1-b
  have hden : 0<1-2*x := by linarith
  have hb : 0<b := div_pos (sub_pos.mpr hxy) hden
  have hbhalf : b≤1/2 := by
    apply (div_le_iff₀ hden).mpr
    linarith [hy.2]
  have ha : 0<a := by dsimp [a]; linarith
  have hab : a+b=1 := by dsimp [a]; ring
  have hh := H_strictConcave.2 (show x∈Set.Icc 0 1 from ⟨hx.1,by linarith [hx.2]⟩)
    (show 1-x∈Set.Icc 0 1 from ⟨by linarith [hx.2],by linarith [hx.1]⟩)
    (show x≠1-x by linarith) ha hb hab
  have hcomb : a*x+b*(1-x)=y := by
    dsimp [a,b]
    have hden' : 1-x*2≠0 := by linarith
    field_simp [hden.ne',hden']
    ring
  simp only [smul_eq_mul] at hh
  rw [H_symm,hcomb,←add_mul,hab,one_mul] at hh
  exact hh

theorem H_le_one (x : ℝ) (hx : x∈Set.Icc 0 1) : H x≤1 := by
  by_cases h : x≤1/2
  · rw [←H_half]
    exact H_strictMono.monotoneOn ⟨hx.1,h⟩ ⟨by norm_num,le_rfl⟩ h
  · have hh : 1-x≤1/2 := by linarith
    calc
      H x=H (1-x) := (H_symm x).symm
      _ ≤ H (1/2) := H_strictMono.monotoneOn ⟨by linarith [hx.2],hh⟩ ⟨by norm_num,le_rfl⟩ hh
      _=1 := H_half

theorem H_inverse_exists (x : ℝ) (hx : x∈Set.Icc 0 1) :
    ∃ y : ℝ, y∈Set.Icc 0 (1/2) ∧ H y=x := by
  have h := intermediate_value_Icc (a:=0) (b:=1/2) (by norm_num : (0:ℝ)≤1/2) H_continuous.continuousOn
  rw [H_zero,H_half] at h
  exact h hx

def invH (x : ℝ) : ℝ := if h : x∈Set.Icc 0 1 then Classical.choose (H_inverse_exists x h) else 0

theorem invH_spec (x : ℝ) (hx : x∈Set.Icc 0 1) :
    invH x∈Set.Icc 0 (1/2) ∧ H (invH x)=x := by
  unfold invH
  rw [dif_pos hx]
  exact Classical.choose_spec (H_inverse_exists x hx)

theorem invH_le_of_entropy_le (x y : ℝ) (hx : x∈Set.Icc 0 1) (hy : y∈Set.Icc 0 (1/2))
    (h : x≤H y) : invH x≤y := by
  by_contra! hh
  have hi := invH_spec x hx
  have hlt := H_strictMono hy hi.1 hh
  rw [hi.2] at hlt
  linarith

def foldedLoss {q : ℕ} (T : Tree q) (n : ℕ) : ℝ :=
  min (loss T n) (1-loss T n)

theorem folded_bounds {q : ℕ} (hq : 0<q) (T : Tree q) (n : ℕ) :
    foldedLoss T n∈Set.Icc 0 (1/2) := by
  have h1 := loss_nonneg T n
  have h2 := loss_le_one hq T n
  unfold foldedLoss
  constructor
  · exact le_min h1 (by linarith)
  · by_cases h : loss T n≤1/2
    · exact (min_le_left _ _).trans h
    · exact (min_le_right _ _).trans (by linarith)

theorem folded_entropy {q : ℕ} (T : Tree q) (n : ℕ) :
    H (foldedLoss T n)=H (loss T n) := by
  unfold foldedLoss
  by_cases h : loss T n≤1-loss T n
  · rw [min_eq_left h]
  · rw [min_eq_right (le_of_not_ge h),H_symm]

theorem folded_sum_le {q : ℕ} (hq : 0<q) (T : Tree q) (N : ℕ) :
    ∑ i∈range N,foldedLoss T i≤1 := by
  calc
    _ ≤ ∑ i∈range N,loss T i := sum_le_sum fun i _=>min_le_left _ _
    _ = 1-fraction T N := loss_budget hq T N
    _ ≤ 1 := by linarith [fraction_nonneg T N]

def weighted (r : ℝ) (d : ℕ→ℝ) : ℕ→ℝ
  | 0=>0
  | n+1=>r*weighted r d n+(1-r)*d n

theorem weighted_mem (r B : ℝ) (d : ℕ→ℝ) (hr : r∈Set.Icc 0 1) (hB : 0≤B)
    (hd : ∀ i,d i∈Set.Icc 0 B) (n : ℕ) :
    weighted r d n∈Set.Icc 0 B := by
  induction n with
  | zero => exact ⟨le_rfl,hB⟩
  | succ n ih =>
    constructor
    · exact add_nonneg (mul_nonneg hr.1 ih.1) (mul_nonneg (sub_nonneg.mpr hr.2) (hd n).1)
    · change r*weighted r d n+(1-r)*d n≤B
      have h1 := mul_le_mul_of_nonneg_left ih.2 hr.1
      have h2 := mul_le_mul_of_nonneg_left (hd n).2 (sub_nonneg.mpr hr.2)
      linarith

theorem weighted_Jensen (r : ℝ) (d : ℕ→ℝ) (hr : r∈Set.Icc 0 1)
    (hd : ∀ i,d i∈Set.Icc 0 (1/2)) (n : ℕ) :
    weighted r (fun i=>H (d i)) n≤H (weighted r d n) := by
  induction n with
  | zero => simp [weighted,H_zero]
  | succ n ih =>
    have hmass := weighted_mem r (1/2) d hr (by norm_num) hd n
    have h1 : weighted r d n∈Set.Icc 0 1 := ⟨hmass.1,by linarith [hmass.2]⟩
    have h2 : d n∈Set.Icc 0 1 := ⟨(hd n).1,by linarith [(hd n).2]⟩
    have hJ := H_strictConcave.concaveOn.2 h1 h2 hr.1 (sub_nonneg.mpr hr.2)
      (show r+(1-r)=1 by ring)
    simp only [smul_eq_mul] at hJ
    change r*weighted r (fun i=>H (d i)) n+(1-r)*H (d n)≤H (r*weighted r d n+(1-r)*d n)
    exact (add_le_add (mul_le_mul_of_nonneg_left ih hr.1) le_rfl).trans hJ

theorem weighted_sum_identity (r : ℝ) (d : ℕ→ℝ) (N : ℕ) :
    (1-r)*(∑ i∈range N,weighted r d (i+1))+r*weighted r d N =
      (1-r)*∑ i∈range N,d i := by
  induction N with
  | zero => simp [weighted]
  | succ N ih =>
    rw [sum_range_succ,sum_range_succ,weighted]
    linear_combination ih

theorem weighted_sum_le (r B : ℝ) (d : ℕ→ℝ) (hr : 0≤r ∧ r<1) (hB : 0≤B)
    (hd : ∀ i,d i∈Set.Icc 0 B) (N : ℕ) :
    ∑ i∈range N,weighted r d (i+1)≤∑ i∈range N,d i := by
  have he := weighted_sum_identity r d N
  have hm := weighted_mem r B d ⟨hr.1,hr.2.le⟩ hB hd N
  have h1 := mul_nonneg hr.1 hm.1
  apply (le_of_mul_le_mul_left _ (show 0<1-r by linarith [hr.2]))
  linarith

theorem weighted_explicit (r : ℝ) (d : ℕ→ℝ) (N : ℕ) :
    weighted r d (N+1)=(1-r)*∑ i∈range (N+1),r^(N-i)*d i := by
  induction N with
  | zero => simp [weighted]
  | succ N ih =>
    change r*weighted r d (N+1)+(1-r)*d (N+1)=(1-r)*∑ i∈range (N+1+1),r^(N+1-i)*d i
    rw [ih]
    conv_rhs => rw [sum_range_succ,Nat.sub_self,pow_zero,one_mul]
    have hsum : (∑ i∈range (N+1),r^(N+1-i)*d i)=r*∑ i∈range (N+1),r^(N-i)*d i := by
      rw [mul_sum]
      apply sum_congr rfl
      intro i hi
      rw [show N+1-i=(N-i)+1 by have := mem_range.mp hi; omega,pow_succ]
      ring
    rw [hsum]
    ring

def entropyMass {q : ℕ} (T : Tree q) (n : ℕ) : ℝ :=
  weighted (1/(q:ℝ)) (fun i=>H (loss T i)) n
def lossMass {q : ℕ} (T : Tree q) (n : ℕ) : ℝ :=
  weighted (1/(q:ℝ)) (foldedLoss T) n

theorem entropy_eq_folded {q : ℕ} (T : Tree q) (n : ℕ) :
    entropyMass T n=weighted (1/(q:ℝ)) (fun i=>H (foldedLoss T i)) n := by
  unfold entropyMass
  congr 1
  funext i
  rw [folded_entropy]

theorem entropy_inverse_budget {q : ℕ} (hq : 2≤q) (T : Tree q) (N : ℕ) :
    ∑ i∈range N, invH (entropyMass T (i+1))≤1 := by
  let r : ℝ := 1/(q:ℝ)
  have hq' : (1:ℝ)<q := by exact_mod_cast (show 1<q by omega)
  have hr : 0≤r ∧ r<1 := ⟨by dsimp [r]; positivity,by dsimp [r]; exact (div_lt_one (by positivity)).mpr hq'⟩
  have hfold := folded_bounds (q:=q) (by omega) T
  have hH (i : ℕ) : H (loss T i)∈Set.Icc 0 1 := by
    have hm : loss T i∈Set.Icc 0 1 := ⟨loss_nonneg T i,loss_le_one (by omega) T i⟩
    exact ⟨H_nonneg _ hm,H_le_one _ hm⟩
  have hpoint (i : ℕ) : invH (entropyMass T i)≤lossMass T i := by
    apply invH_le_of_entropy_le
    · exact weighted_mem r 1 (fun i=>H (loss T i)) ⟨hr.1,hr.2.le⟩ (by norm_num) hH i
    · exact weighted_mem r (1/2) (foldedLoss T) ⟨hr.1,hr.2.le⟩ (by norm_num) hfold i
    · rw [entropy_eq_folded]
      exact weighted_Jensen r (foldedLoss T) ⟨hr.1,hr.2.le⟩ hfold i
  calc
    _ ≤ ∑ i∈range N,lossMass T (i+1) := sum_le_sum fun i _=>hpoint (i+1)
    _ ≤ ∑ i∈range N,foldedLoss T i := weighted_sum_le r (1/2) (foldedLoss T) hr (by norm_num) hfold N
    _ ≤ 1 := folded_sum_le (by omega) T N

theorem entropy_inverse_series {q : ℕ} (hq : 2≤q) (T : Tree q) :
    Summable (fun i=>invH (entropyMass T (i+1))) ∧ ∑' i,invH (entropyMass T (i+1))≤1 := by
  have hnon (n : ℕ) : 0 ≤ invH (entropyMass T (n+1)) := by
    have hq' : (1:ℝ)<q := by exact_mod_cast (show 1<q by omega)
    have hr : (1/(q:ℝ))∈Set.Icc 0 1 :=
      ⟨by positivity,(div_le_one (by positivity)).mpr hq'.le⟩
    have hH (i : ℕ) : H (loss T i)∈Set.Icc 0 1 := by
      have hm : loss T i∈Set.Icc 0 1 := ⟨loss_nonneg T i,loss_le_one (by omega) T i⟩
      exact ⟨H_nonneg _ hm,H_le_one _ hm⟩
    exact (invH_spec _ (weighted_mem _ 1 _ hr (by norm_num) hH _)).1.1
  have hs := summable_of_sum_range_le hnon (entropy_inverse_budget hq T)
  exact ⟨hs,hs.tsum_le_of_sum_range_le (entropy_inverse_budget hq T)⟩

theorem entropy_upper (y : ℝ) (hy : 0<y) (hy1 : y<1) :
    H y≤y*(Real.log (1/y)+1)/Real.log 2 := by
  have hy2 : 0<1-y := by linarith
  have h := Real.log_le_sub_one_of_pos (show 0<(1:ℝ)/(1-y) by positivity)
  rw [Real.log_div one_ne_zero hy2.ne',Real.log_one,zero_sub] at h
  have hh := mul_le_mul_of_nonneg_left h hy2.le
  rw [show (1-y)*(1/(1-y)-1)=y by field_simp [hy2.ne']; ring] at hh
  unfold H
  simp only [Real.negMulLog_def]
  rw [Real.log_div one_ne_zero hy.ne',Real.log_one,zero_sub]
  exact div_le_div_of_nonneg_right (by linarith) (Real.log_nonneg (by norm_num))

theorem entropy_sqrt_upper (y : ℝ) (hy : 0<y) (hy1 : y≤1/2) :
    H y≤(3/Real.log 2)*Real.sqrt y := by
  let s := Real.sqrt y
  have hs : 0<s := Real.sqrt_pos.2 hy
  have hsq : s^2=y := Real.sq_sqrt hy.le
  have hs1 : s≤1 := by
    by_contra! h
    nlinarith
  have hl : Real.log (1/y)=2*Real.log (1/s) := by
    rw [Real.log_div one_ne_zero hy.ne',Real.log_div one_ne_zero hs.ne']
    dsimp [s]
    rw [Real.log_sqrt hy.le]
    simp
    ring
  have hlog := Real.log_le_sub_one_of_pos (show 0<(1:ℝ)/s by positivity)
  have hlog' : Real.log (1/y)≤2/s := by rw [hl,show 2/s=2*(1/s) by ring]; linarith
  have hh := mul_le_mul_of_nonneg_left hlog' hy.le
  rw [show y*(2/s)=2*s by rw [←hsq]; field_simp [hs.ne']] at hh
  have hys : y≤s := by nlinarith
  have h := entropy_upper y hy (by linarith)
  apply h.trans
  rw [show (3/Real.log 2)*Real.sqrt y=3*s/Real.log 2 by dsimp [s]; ring]
  apply div_le_div_of_nonneg_right _ (Real.log_nonneg (by norm_num))
  linarith

def invConst : ℝ := (3+2*|Real.log (3/Real.log 2)|)/Real.log 2

theorem invConst_pos : 0 < invConst := by
  unfold invConst
  exact div_pos (by positivity) (Real.log_pos (by norm_num))

theorem inverse_entropy_lower (x : ℝ) (hx : 0<x) (hx1 : x≤1) :
    x/(invConst*Real.log (Real.exp 1+1/x)) ≤ invH x := by
  let y := invH x
  have hs := invH_spec x ⟨hx.le,hx1⟩
  have hy : 0<y := by
    by_contra! h
    have h0 : y=0 := le_antisymm h hs.1.1
    have hxy : H y=x := hs.2
    rw [h0,H_zero] at hxy
    linarith
  have hy1 : y≤1/2 := hs.1.2
  have hxy : H y=x := hs.2
  let B : ℝ := 3/Real.log 2
  have hB : 0<B := div_pos (by norm_num) (Real.log_pos (by norm_num))
  have h1 : x≤B*Real.sqrt y := by rw [←hxy]; exact entropy_sqrt_upper y hy hy1
  have hsq := Real.sq_sqrt hy.le
  have hx2 : x^2≤B^2*y := by
    have h := (sq_le_sq₀ hx.le (by positivity : 0≤B*Real.sqrt y)).mpr h1
    rw [mul_pow,hsq] at h
    exact h
  have hdiv : 1/y≤B^2/x^2 := by
    apply (div_le_div_iff₀ hy (sq_pos_of_pos hx)).mpr
    simpa [one_mul] using hx2
  have hlog := Real.log_le_log (by positivity : (0:ℝ)<1/y) hdiv
  rw [Real.log_div one_ne_zero hy.ne',Real.log_div (pow_ne_zero _ hB.ne') (pow_ne_zero _ hx.ne'),
    Real.log_pow,Real.log_pow,Real.log_one] at hlog
  let L := Real.log (Real.exp 1+1/x)
  have hL1 : 1≤L := by
    dsimp [L]
    calc
      1=Real.log (Real.exp 1) := (Real.log_exp 1).symm
      _≤Real.log (Real.exp 1+1/x) := Real.log_le_log (Real.exp_pos _) (by linarith [show (0:ℝ)≤1/x by positivity])
  have hLx : -Real.log x≤L := by
    dsimp [L]
    have hh := Real.log_le_log (by positivity : (0:ℝ)<1/x) (show 1/x≤Real.exp 1+1/x by linarith [Real.exp_pos (1:ℝ)])
    rwa [Real.log_div one_ne_zero hx.ne',Real.log_one,zero_sub] at hh
  have hlog' : Real.log (1/y)+1 ≤ (3+2*|Real.log B|)*L := by
    rw [Real.log_div one_ne_zero hy.ne',Real.log_one,zero_sub]
    have h1 := le_abs_self (Real.log B)
    have h2 := mul_le_mul_of_nonneg_left hL1 (show 0≤|Real.log B| by positivity)
    norm_num at hlog h2
    calc
      -Real.log y + 1 ≤ 2*|Real.log B|+2*L+1 := by linarith
      _ ≤ (3+2*|Real.log B|)*L := by rw [add_mul,mul_assoc]; linarith
  have hupper := entropy_upper y hy (by linarith)
  rw [hxy] at hupper
  have hmul := mul_le_mul_of_nonneg_left hlog' hy.le
  have hlog2 := Real.log_pos (by norm_num : (1:ℝ)<2)
  have hbound := hupper.trans (div_le_div_of_nonneg_right hmul hlog2.le)
  have hC := invConst_pos
  apply (div_le_iff₀ (mul_pos hC (by linarith : 0<L))).mpr
  change x≤y*(invConst*L)
  unfold invConst
  dsimp [B] at hbound
  convert hbound using 1
  ring

abbrev ParentChoice {q n : ℕ} (P : Finset (Word q n)) (m : ℕ) :=
  {S : Finset (Word q n) // S⊆P ∧ S.card=m}
abbrev PruneChoice {q n : ℕ} (P : Finset (Word q n)) (m : ℕ) :=
  Σ S : ParentChoice P m, (u : (S.val : Finset (Word q n)))→Fin q

def deleted {q n : ℕ} (P : Finset (Word q n)) (m : ℕ) (c : PruneChoice P m) :
    Finset (Word q (n+1)) :=
  (univ : Finset c.1.val).image (fun u=>Fin.snoc u.val (c.2 u))

theorem deleted_card {q n : ℕ} (P : Finset (Word q n)) (m : ℕ) (c : PruneChoice P m) :
    (deleted P m c).card=m := by
  unfold deleted
  have hi : Function.Injective (fun u : c.1.val=> @Fin.snoc n (fun _=>Fin q) u.val (c.2 u)) := by
    intro u v h
    exact Subtype.ext (Fin.snoc_inj.mp h).1
  rw [card_image_of_injective _ hi,card_univ,Fintype.card_coe,c.1.property.2]

theorem deleted_subset {q n : ℕ} (P : Finset (Word q n)) (m : ℕ) (c : PruneChoice P m) :
    deleted P m c⊆children P := by
  intro u hu
  obtain ⟨a,ha,rfl⟩ := mem_image.mp hu
  exact (mem_children P _).mpr (by rw [Fin.init_snoc]; exact c.1.property.1 a.property)

theorem deleted_parent_image {q n : ℕ} (P : Finset (Word q n)) (m : ℕ) (c : PruneChoice P m) :
    (deleted P m c).image Fin.init=c.1.val := by
  ext u
  constructor
  · intro hu
    obtain ⟨v,hv,he⟩ := mem_image.mp hu
    obtain ⟨a,_,rfl⟩ := mem_image.mp hv
    rw [Fin.init_snoc] at he
    exact he ▸ a.property
  · intro hu
    exact mem_image.mpr ⟨Fin.snoc u (c.2 ⟨u,hu⟩),mem_image.mpr ⟨⟨u,hu⟩,mem_univ _,rfl⟩,Fin.init_snoc _ _⟩

theorem deleted_inj {q n : ℕ} (P : Finset (Word q n)) (m : ℕ) :
    Function.Injective (deleted P m) := by
  intro c d h
  rcases c with ⟨C,c⟩
  rcases d with ⟨D,d⟩
  have hCD : C=D := by
    apply Subtype.ext
    rw [←deleted_parent_image P m ⟨C,c⟩,←deleted_parent_image P m ⟨D,d⟩,h]
  subst D
  have he : c=d := by
    funext u
    have hmem : @Fin.snoc n (fun _=>Fin q) u.val (c u)∈deleted P m ⟨C,c⟩ :=
      mem_image.mpr ⟨u,mem_univ _,rfl⟩
    rw [h] at hmem
    obtain ⟨v,hv,he⟩ := mem_image.mp hmem
    change @Fin.snoc n (fun _=>Fin q) v.val (d v)=@Fin.snoc n (fun _=>Fin q) u.val (c u) at he
    have he' := Fin.snoc_inj.mp he
    have huv : v=u := Subtype.ext he'.1
    subst v
    exact he'.2.symm
  subst d
  rfl

def retained {q n : ℕ} (P : Finset (Word q n)) (m : ℕ) (c : PruneChoice P m) :=
  children P \ deleted P m c

theorem retained_card {q n : ℕ} (P : Finset (Word q n)) (m : ℕ) (c : PruneChoice P m) :
    (retained P m c).card=q*P.card-m := by
  rw [retained,card_sdiff_of_subset (deleted_subset P m c),children_card,deleted_card]

theorem retained_inj {q n : ℕ} (P : Finset (Word q n)) (m : ℕ) :
    Function.Injective (retained P m) := by
  intro c d h
  apply deleted_inj P m
  have h1 : children P \ retained P m c=deleted P m c := Finset.sdiff_sdiff_eq_self (deleted_subset P m c)
  have h2 : children P \ retained P m d=deleted P m d := Finset.sdiff_sdiff_eq_self (deleted_subset P m d)
  rw [←h1,←h2,h]

theorem parent_choice_card {q n : ℕ} (P : Finset (Word q n)) (m : ℕ) :
    Nat.card (ParentChoice P m)=Nat.choose P.card m := by
  classical
  let e : ParentChoice P m ≃ ↥(P.powersetCard m) := Equiv.subtypeEquivRight
    (fun S=>by simp [mem_powersetCard])
  rw [Nat.card_congr e,Nat.card_eq_fintype_card,Fintype.card_coe,card_powersetCard]

theorem prune_choice_card {q n : ℕ} (P : Finset (Word q n)) (m : ℕ) :
    Nat.card (PruneChoice P m)=Nat.choose P.card m*q^m := by
  classical
  rw [Nat.card_eq_fintype_card,Fintype.card_sigma]
  have he (S : ParentChoice P m) : Fintype.card ((u : S.val)→Fin q)=q^m := by
    rw [Fintype.card_fun,Fintype.card_fin,Fintype.card_coe,S.property.2]
  simp_rw [he]
  rw [sum_const,card_univ,nsmul_eq_mul,←Nat.card_eq_fintype_card,parent_choice_card]
  rfl

theorem exact_prune_outcomes {q n : ℕ} (P : Finset (Word q n)) (m : ℕ) :
    Nat.card (Set.range (retained P m))=Nat.choose P.card m*q^m := by
  rw [←Nat.card_congr (Equiv.ofInjective _ (retained_inj P m)),prune_choice_card]

theorem retains_every_parent {q n : ℕ} (hq : 2≤q) (P : Finset (Word q n)) (m : ℕ)
    (c : PruneChoice P m) (u : Word q n) (hu : u∈P) :
    ∃ a : Fin q,Fin.snoc u a∈retained P m c := by
  classical
  have he (a : Fin q) : Fin.snoc u a∈children P := (mem_children P _).mpr (by simpa using hu)
  by_cases h : u∈c.1.val
  · let b := c.2 ⟨u,h⟩
    let a0 : Fin q := ⟨0,by omega⟩
    let a : Fin q := if b=a0 then ⟨1,by omega⟩ else a0
    have hab : a≠b := by
      dsimp [a]
      split
      · rename_i hb
        rw [hb]
        intro he
        have hval := congrArg Fin.val he
        simp [a0] at hval
      · rename_i hb
        exact Ne.symm hb
    refine ⟨a,mem_sdiff.mpr ⟨he a,?_⟩⟩
    intro hh
    obtain ⟨v,hv,hEq⟩ := mem_image.mp hh
    have he' := Fin.snoc_inj.mp hEq
    have he'' : v=(⟨u,h⟩ : c.1.val) := Subtype.ext he'.1
    subst v
    exact hab he'.2.symm
  · let a : Fin q := ⟨0,by omega⟩
    refine ⟨a,mem_sdiff.mpr ⟨he a,?_⟩⟩
    intro hh
    obtain ⟨v,hv,hEq⟩ := mem_image.mp hh
    have he' := (Fin.snoc_inj.mp hEq).1
    exact h (he' ▸ v.property)

def gaugeLog (x : ℝ) := Real.log (Real.exp 1+1/x)
def chi (x : ℝ) : ℝ := if 0<x then min 1 (x/gaugeLog x) else 0

theorem gaugeLog_ge_one (x : ℝ) (hx : 0<x) : 1≤gaugeLog x := by
  unfold gaugeLog
  calc
    1=Real.log (Real.exp 1) := (Real.log_exp 1).symm
    _≤_ := Real.log_le_log (Real.exp_pos _) (by linarith [show (0:ℝ)≤1/x by positivity])

theorem gaugeLog_antitone (x y : ℝ) (hx : 0<x) (hxy : x≤y) : gaugeLog y≤gaugeLog x := by
  have hy : 0<y := hx.trans_le hxy
  unfold gaugeLog
  apply Real.log_le_log (by positivity)
  exact add_le_add le_rfl (div_le_div_of_nonneg_left (by norm_num) hx hxy)

theorem gaugeLog_scale (a x : ℝ) (ha : 0<a) (hx : 0<x) :
    gaugeLog (a*x)≤(1+|Real.log a|)*gaugeLog x := by
  have hL := gaugeLog_ge_one x hx
  by_cases h : 1≤a
  · have hx' : x≤a*x := by nlinarith
    have h1 := gaugeLog_antitone x (a*x) hx hx'
    have h2 := mul_nonneg (abs_nonneg (Real.log a)) (by linarith : 0≤gaugeLog x)
    rw [add_mul,one_mul]
    linarith
  · have hax : 0<a*x := mul_pos ha hx
    have he : Real.exp 1+1/(a*x)≤(Real.exp 1+1/x)/a := by
      apply (le_div_iff₀ ha).mpr
      rw [show (Real.exp 1+1/(a*x))*a=Real.exp 1*a+1/x by field_simp [ha.ne',hx.ne']]
      have hmul := mul_le_mul_of_nonneg_left (show a≤1 by linarith) (Real.exp_pos 1).le
      linarith
    have hh := Real.log_le_log (by positivity : 0<Real.exp 1+1/(a*x)) he
    rw [Real.log_div (by positivity : Real.exp 1+1/x≠0) ha.ne'] at hh
    change gaugeLog (a*x)≤gaugeLog x-Real.log a at hh
    have h2 := neg_le_abs (Real.log a)
    have h3 := mul_le_mul_of_nonneg_left hL (abs_nonneg (Real.log a))
    rw [add_mul,one_mul]
    linarith

theorem chi_nonneg (x : ℝ) : 0≤chi x := by
  unfold chi
  split
  · rename_i hx
    exact le_min (by norm_num) (div_nonneg hx.le (by linarith [gaugeLog_ge_one x hx]))
  · exact le_rfl

theorem entropy_dominates_chi (a u x : ℝ) (ha : 0<a) (hu : 0≤u)
    (hx : 0≤x) (hx1 : x≤1) (hax : a*u≤x) :
    chi u≤(invConst*(1+|Real.log a|)/a)*invH x := by
  by_cases hz : u=0
  · subst u
    have h := (invH_spec x ⟨hx,hx1⟩).1.1
    simp [chi]
    exact mul_nonneg (div_nonneg (mul_nonneg invConst_pos.le (by positivity)) ha.le) h
  · have hu' : 0<u := lt_of_le_of_ne hu (Ne.symm hz)
    have hax' : 0<a*u := mul_pos ha hu'
    have hx' : 0<x := hax'.trans_le hax
    have hC := invConst_pos
    let B := 1+|Real.log a|
    have hB : 0<B := by dsimp [B]; positivity
    have hLux := (gaugeLog_antitone (a*u) x hax' hax).trans (gaugeLog_scale a u ha hu')
    have hLu : 0<gaugeLog u := by linarith [gaugeLog_ge_one u hu']
    have hLx : 0<gaugeLog x := by linarith [gaugeLog_ge_one x hx']
    have hDiv : (a*u)/(invConst*B*gaugeLog u)≤x/(invConst*gaugeLog x) := by
      have h1 := mul_le_mul_of_nonneg_left hLux hC.le
      have h2 := mul_le_mul hax h1 (mul_nonneg hC.le hLx.le) hx'.le
      apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
      simpa [mul_assoc] using h2
    have hI := inverse_entropy_lower x hx' hx1
    change x / (invConst*gaugeLog x) ≤ invH x at hI
    calc
      chi u≤u/gaugeLog u := by rw [chi,if_pos hu']; exact min_le_right _ _
      _ = (invConst*B/a)*((a*u)/(invConst*B*gaugeLog u)) := by field_simp [ha.ne',hC.ne',hB.ne',hLu.ne']
      _ ≤ (invConst*B/a)*invH x := mul_le_mul_of_nonneg_left (hDiv.trans hI) (div_nonneg (mul_nonneg hC.le hB.le) ha.le)

theorem entropy_good_levels {q : ℕ} (hq : 2≤q) (T : Tree q)
    (u : ℕ→ℝ) (hu : ∀ i,0≤u i) (I : Set ℕ) [DecidablePred (·∈I)]
    (hdiv : ¬Summable (fun i=>if i∈I then chi (u i) else 0))
    (eps : ℝ) (heps : 0<eps) (J : ℕ) :
    ∃ i≥J, i∈I ∧ entropyMass T (i+1)≤eps*u i := by
  classical
  obtain ⟨hs,hs'⟩ := entropy_inverse_series hq T
  have hq' : (1:ℝ)<q := by exact_mod_cast (show 1<q by omega)
  have hr : (1/(q:ℝ))∈Set.Icc 0 1 := ⟨by positivity,(div_le_one (by positivity)).mpr hq'.le⟩
  have hH (i : ℕ) : H (loss T i)∈Set.Icc 0 1 := by
    have hm : loss T i∈Set.Icc 0 1 := ⟨loss_nonneg T i,loss_le_one (by omega) T i⟩
    exact ⟨H_nonneg _ hm,H_le_one _ hm⟩
  have hE (i : ℕ) : entropyMass T (i+1)∈Set.Icc 0 1 :=
    weighted_mem _ 1 _ hr (by norm_num) hH _
  have hI (i : ℕ) : 0 ≤ invH (entropyMass T (i+1)) := (invH_spec _ (hE i)).1.1
  by_contra! hbad
  let C := invConst*(1+|Real.log eps|)/eps
  have hC : 0≤C := div_nonneg (mul_nonneg invConst_pos.le (by positivity)) heps.le
  have hbound (n : ℕ) : (if J+n∈I then chi (u (J+n)) else 0)≤C*invH (entropyMass T (J+n+1)) := by
    split
    · rename_i hi
      have he : eps*u (J+n)<entropyMass T (J+n+1) := hbad (J+n) (by omega) hi
      exact entropy_dominates_chi eps (u (J+n)) _ heps (hu _) (hE _).1 (hE _).2 he.le
    · exact mul_nonneg hC (hI _)
  have hsC : Summable (fun n=>C*invH (entropyMass T (J+n+1))) := by
    have htail := (summable_nat_add_iff (f:=fun n=>invH (entropyMass T (n+1))) J).mpr hs
    simpa [Nat.add_comm J] using htail.mul_left C
  have htail : Summable (fun n=>if J+n∈I then chi (u (J+n)) else 0) := by
    apply Summable.of_nonneg_of_le _ hbound hsC
    intro n
    split
    · exact chi_nonneg _
    · exact le_rfl
  apply hdiv
  apply (summable_nat_add_iff J).mp
  simpa [Nat.add_comm J] using htail

end
end CubePrefix
#print axioms CubePrefix.snoc_pair_inj
#print axioms CubePrefix.children_card
#print axioms CubePrefix.mem_children
#print axioms CubePrefix.missing_card
#print axioms CubePrefix.reconstruct
#print axioms CubePrefix.fraction_root
#print axioms CubePrefix.fraction_nonneg
#print axioms CubePrefix.fraction_le_one
#print axioms CubePrefix.loss_nonneg
#print axioms CubePrefix.loss_telescope
#print axioms CubePrefix.loss_le_one
#print axioms CubePrefix.loss_budget
#print axioms CubePrefix.missing_prefix_inj
#print axioms CubePrefix.code_reconstruct
#print axioms CubePrefix.code_inj
#print axioms CubePrefix.fixed_cardinality_sets
#print axioms CubePrefix.fixed_count_encoding
#print axioms CubePrefix.count_vector_bound
#print axioms CubePrefix.H_zero
#print axioms CubePrefix.H_symm
#print axioms CubePrefix.H_nonneg
#print axioms CubePrefix.H_half
#print axioms CubePrefix.H_continuous
#print axioms CubePrefix.H_strictConcave
#print axioms CubePrefix.H_strictMono
#print axioms CubePrefix.H_le_one
#print axioms CubePrefix.H_inverse_exists
#print axioms CubePrefix.invH_spec
#print axioms CubePrefix.invH_le_of_entropy_le
#print axioms CubePrefix.folded_bounds
#print axioms CubePrefix.folded_entropy
#print axioms CubePrefix.folded_sum_le
#print axioms CubePrefix.weighted_mem
#print axioms CubePrefix.weighted_Jensen
#print axioms CubePrefix.weighted_sum_identity
#print axioms CubePrefix.weighted_sum_le
#print axioms CubePrefix.weighted_explicit
#print axioms CubePrefix.entropy_eq_folded
#print axioms CubePrefix.entropy_inverse_budget
#print axioms CubePrefix.entropy_inverse_series
#print axioms CubePrefix.entropy_upper
#print axioms CubePrefix.entropy_sqrt_upper
#print axioms CubePrefix.invConst_pos
#print axioms CubePrefix.inverse_entropy_lower
#print axioms CubePrefix.deleted_card
#print axioms CubePrefix.deleted_subset
#print axioms CubePrefix.deleted_parent_image
#print axioms CubePrefix.deleted_inj
#print axioms CubePrefix.retained_card
#print axioms CubePrefix.retained_inj
#print axioms CubePrefix.parent_choice_card
#print axioms CubePrefix.prune_choice_card
#print axioms CubePrefix.exact_prune_outcomes
#print axioms CubePrefix.retains_every_parent
#print axioms CubePrefix.gaugeLog_ge_one
#print axioms CubePrefix.gaugeLog_antitone
#print axioms CubePrefix.gaugeLog_scale
#print axioms CubePrefix.chi_nonneg
#print axioms CubePrefix.entropy_dominates_chi
#print axioms CubePrefix.entropy_good_levels
