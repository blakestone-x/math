import CoxDuffyComplexDensity
open Set Filter
open scoped Topology
namespace CoxDuffyRealDensity
open CoxDuffy
noncomputable section

def LL (x : ℝ) := Real.log (1+1/x)
def HH (x : ℝ) := Real.log (x+2)/LL x

theorem LL_pos {x : ℝ} (hx : 0<x) : 0<LL x := by
  unfold LL
  exact Real.log_pos (by have hp := one_div_pos.mpr hx; linarith)

theorem LL_upper {x : ℝ} (hx : 0<x) : LL x≤1/x := by
  unfold LL
  have h := Real.log_le_sub_one_of_pos (show 0<1+1/x by positivity)
  linarith

theorem LL_drop {x y : ℝ} (hx : 0<x) (hxy : x≤y) :
    (y-x)/(y*(x+1)) ≤ LL x-LL y := by
  have hy : 0<y := lt_of_lt_of_le hx hxy
  have ha : 0<1+1/x := by positivity
  have hb : 0<1+1/y := by positivity
  have h := Real.log_le_sub_one_of_pos (div_pos hb ha)
  rw [Real.log_div hb.ne' ha.ne'] at h
  have he : 1-(1+1/y)/(1+1/x) = (y-x)/(y*(x+1)) := by
    field_simp
    ring
  unfold LL
  linarith

theorem HH_continuousOn : ContinuousOn HH (Ioi 0) := by
  have hL : ContinuousOn LL (Ioi 0) := by
    unfold LL
    apply Real.continuousOn_log.comp
    · exact continuousOn_const.add (continuousOn_const.div continuousOn_id (fun x hx => hx.ne'))
    · intro x hx
      simp only [mem_compl_iff,mem_singleton_iff]
      have h : 0<1+1/x := by have hx' : 0<x := hx; positivity
      exact h.ne'
  unfold HH
  apply ContinuousOn.div
  · apply Real.continuousOn_log.comp
    · exact continuousOn_id.add continuousOn_const
    · intro x hx
      simp only [mem_compl_iff,mem_singleton_iff]
      have hx' : 0<x := hx
      linarith
  · exact hL
  · intro x hx
    exact (LL_pos hx).ne'

/-- Direct finite-difference lower bound, avoiding differentiability/limit assumptions. -/
theorem HH_growth {x y : ℝ} (hx : 1≤x) (hxy : x≤y) :
    (y-x)/2*Real.log (x+2) ≤ HH y-HH x := by
  have hxp : 0<x := by linarith
  have hyp : 0<y := lt_of_lt_of_le hxp hxy
  have hlx := LL_pos hxp
  have hly := LL_pos hyp
  have hlog : 0<Real.log (x+2) := Real.log_pos (by linarith)
  have hlogle : Real.log (x+2)≤Real.log (y+2) := Real.log_le_log (by linarith) (by linarith)
  have hD := LL_drop hxp hxy
  have hden : 0<y*(x+1) := by positivity
  have hprod : LL x*LL y ≤ (1/x)*(1/y) :=
    mul_le_mul (LL_upper hxp) (LL_upper hyp) hly.le (by positivity)
  have hab : (y-x)/2*(LL x*LL y) ≤ (y-x)/(y*(x+1)) := by
    calc
      _ ≤ (y-x)/2*((1/x)*(1/y)) := mul_le_mul_of_nonneg_left hprod (div_nonneg (sub_nonneg.mpr hxy) (by norm_num))
      _ ≤ _ := by
        apply (le_div_iff₀ hden).mpr
        have hxy' : 0≤y-x := sub_nonneg.mpr hxy
        have hh : (1/x)*(1/y)*(y*(x+1)) = (x+1)/x := by
          field_simp
          ring
        have hc : (x+1)/x≤2 := (div_le_iff₀ hxp).mpr (by linarith)
        calc
          (y-x)/2*((1/x)*(1/y))*(y*(x+1)) = (y-x)/2*((x+1)/x) := by rw [mul_assoc,hh]
          _ ≤ (y-x)/2*2 := mul_le_mul_of_nonneg_left hc (by positivity)
          _ = y-x := by ring
  have hl : (y-x)/2 ≤ (LL x-LL y)/(LL x*LL y) :=
    (le_div_iff₀ (mul_pos hlx hly)).mpr (le_trans hab hD)
  calc
    _ ≤ ((LL x-LL y)/(LL x*LL y))*Real.log (x+2) := mul_le_mul_of_nonneg_right hl hlog.le
    _ = Real.log (x+2)/LL y-Real.log (x+2)/LL x := by field_simp; ring
    _ ≤ HH y-HH x := by
      unfold HH
      exact sub_le_sub_right (div_le_div_of_nonneg_right hlogle hly.le) _

theorem HH_to_root {x : ℝ} (hx : 0<x) (m : ℕ) (hm : HH x=(m:ℝ)) :
    value m 0 (1-x:ℝ)=0 := by
  have hL := LL_pos hx
  have he : Real.log (x+2)=(m:ℝ)*LL x := (div_eq_iff hL.ne').mp hm
  have hep := congrArg Real.exp he
  unfold LL at hep
  rw [Real.exp_log (by positivity : 0<x+2),Real.exp_nat_mul,Real.exp_log (by positivity : 0<1+1/x)] at hep
  have hpow : (x+1)^m=(x+2)*x^m := by
    have hh : (1+1/x:ℝ)=(x+1)/x := by field_simp
    rw [hh,div_pow] at hep
    exact (div_eq_iff (pow_ne_zero _ hx.ne')).mp hep.symm
  have hbracket : (1-x-2:ℝ)^m+(1-x-3)*(1-x-1)^m = 0 := by
    rw [show (1-x-2:ℝ)=-(x+1) by ring,show (1-x-3:ℝ)=-(x+2) by ring,
      show (1-x-1:ℝ)=-x by ring]
    rw [neg_pow,neg_pow,hpow]
    ring
  unfold value
  simp only [add_zero,pow_zero,mul_one]
  rw [hbracket,mul_zero]

def realRootSet : Set ℝ := {w | ∃ m j : ℕ, (sourcePolynomial m 0 j).eval w=0}

/-- Full density of actual real roots of the iterated-source family. -/
theorem real_density : Dense realRootSet := by
  rw [Metric.dense_iff]
  intro ξ ε hε
  let δ := ε/2
  have hδ : 0<δ := by dsimp [δ]; positivity
  obtain ⟨j,hj⟩ := exists_nat_gt (ξ+Real.exp (2/δ)+1)
  let x := 1+(j:ℝ)-ξ
  have hx : 1≤x := by unfold x; linarith [Real.exp_pos (2/δ)]
  have hexp : Real.exp (2/δ)<x+2 := by unfold x; linarith
  have hlog : 2/δ<Real.log (x+2) := by
    have hh := Real.log_lt_log (Real.exp_pos (2/δ)) hexp
    rwa [Real.log_exp] at hh
  have hg := HH_growth hx (show x≤x+δ by linarith)
  have hlarge : HH x+1<HH (x+δ) := by
    have hh : 1<δ/2*Real.log (x+2) := by
      have ht := mul_lt_mul_of_pos_left hlog (show 0<δ/2 by positivity)
      have hmul : δ/2*(2/δ)=1 := by field_simp
      rwa [hmul] at ht
    rw [show x+δ-x=δ by ring] at hg
    linarith
  let m := ⌈HH x⌉₊
  have hxpos : 0<x := by linarith
  have hHx : 0≤HH x := div_nonneg (Real.log_pos (by linarith)).le (LL_pos hxpos).le
  have hmlo : HH x≤(m:ℝ) := Nat.le_ceil _
  have hmhi : (m:ℝ)<HH x+1 := Nat.ceil_lt_add_one hHx
  have hcont : ContinuousOn HH (Icc x (x+δ)) :=
    HH_continuousOn.mono (fun y hy => lt_of_lt_of_le hxpos hy.1)
  obtain ⟨y,hy,he⟩ := intermediate_value_Icc (show x≤x+δ by linarith) hcont
    (show (m:ℝ)∈Icc (HH x) (HH (x+δ)) from ⟨hmlo,by linarith⟩)
  let w := 1+(j:ℝ)-y
  have hd : dist w ξ<ε := by
    rw [Real.dist_eq]
    have heq : w-ξ=x-y := by unfold w x; ring
    rw [heq,abs_of_nonpos (sub_nonpos.mpr hy.1)]
    have hp := hy.2
    change y ≤ x + ε/2 at hp
    calc
      -(x-y) ≤ ε/2 := by linarith only [hp]
      _ < ε := by linarith
  refine ⟨w,Metric.mem_ball.mpr hd,m,j,?_⟩
  rw [source_eval]
  unfold shiftedValue
  have hw : w-(j:ℝ)=1-y := by unfold w; ring
  rw [hw,HH_to_root (lt_of_lt_of_le hxpos hy.1) m he,mul_zero]


def IterV (α : Type*) : ℕ → Type _
  | 0 => α
  | j+1 => Option (IterV α j)

instance iterFintype (α : Type*) [Fintype α] (j : ℕ) : Fintype (IterV α j) := by
  induction j with
  | zero => exact ‹Fintype α›
  | succ j ih =>
    change Fintype (Option (IterV α j))
    exact inferInstance

instance iterDecidableEq (α : Type*) [DecidableEq α] (j : ℕ) : DecidableEq (IterV α j) := by
  induction j with
  | zero => exact ‹DecidableEq α›
  | succ j ih =>
    change DecidableEq (Option (IterV α j))
    exact inferInstance

def iterArc {α : Type*} (R : α → α → Prop) :
    (j : ℕ) → IterV α j → IterV α j → Prop
  | 0 => R
  | j+1 => sourceArc (iterArc R j)

def iterRank {α : Type*} (r : α → ℕ) (j : ℕ) : IterV α j → ℕ :=
  match j with
  | 0 => r
  | j+1 => sourceRank (iterRank r j)

theorem iter_rank {α : Type*} (R : α → α → Prop) (r : α → ℕ)
    (h : ∀ x y, R x y → r x<r y) (j : ℕ) :
    ∀ x y, iterArc R j x y → iterRank r j x < iterRank r j y := by
  induction j with
  | zero => exact h
  | succ j ih => exact source_rank _ ih

theorem iter_count {α : Type*} [Fintype α] [DecidableEq α] (R : α → α → Prop)
    (k j : ℕ) :
    Fintype.card {f : IterV α j → Fin (k+j) // good (iterArc R j) f} =
      (∏ i ∈ Finset.range j, (k+i+1))*Fintype.card {f : α → Fin k // good R f} := by
  induction j with
  | zero => simp [IterV,iterArc]
  | succ j ih =>
    change Fintype.card {f : Option (IterV α j) → Fin ((k+j)+1) // good (sourceArc (iterArc R j)) f} = _
    rw [universal_source_count,ih,Finset.prod_range_succ]
    ring

theorem iter_poly_count (m n k j : ℕ) (hk : 4≤k) :
    (sourcePolynomial m n j).eval ((k+j:ℕ):ℝ) =
      (Fintype.card {f : IterV (V m n) j → Fin (k+j) // good (iterArc Arc j) f}:ℝ) := by
  rw [source_eval,iter_count]
  unfold shiftedValue
  simp only [Nat.cast_add,add_sub_cancel_right,Nat.cast_mul,Nat.cast_prod]
  rw [value_matches m n k hk]
  have hprod : (∏ i ∈ Finset.range j, ((k:ℝ)+(j:ℝ)-(i:ℝ))) =
      ∏ i ∈ Finset.range j, ((k:ℝ)+(i:ℝ)+1) := by
    apply Finset.prod_nbij' (fun i => j-1-i) (fun i => j-1-i)
    · intro i hi
      simp only [Finset.mem_range] at hi ⊢
      omega
    · intro i hi
      simp only [Finset.mem_range] at hi ⊢
      omega
    · intro i hi
      simp only [Finset.mem_range] at hi
      omega
    · intro i hi
      simp only [Finset.mem_range] at hi
      omega
    · intro i hi
      simp only [Finset.mem_range] at hi
      rw [Nat.cast_sub (by omega : i≤j-1),Nat.cast_sub (by omega : 1≤j)]
      push_cast
      ring
  rw [hprod]
  simp only [Nat.cast_add,Nat.cast_one]
  rfl

theorem iter_gadget_acyclic (m n j : ℕ) :
    ∃ r : IterV (V m n) j → ℕ, ∀ x y, iterArc Arc j x y → r x<r y :=
  ⟨iterRank rank j,iter_rank Arc rank (fun _ _ h => arc_rank h) j⟩

/-- Full theorem with actual finite graph counting semantics and rank
certificate for each member of the dense family. -/
theorem actual_real_density :
    Dense realRootSet ∧
    (∀ m j, ∀ k : ℕ, 4≤k →
      (sourcePolynomial m 0 j).eval ((k+j:ℕ):ℝ) =
      (Fintype.card {f : IterV (V m 0) j → Fin (k+j) // good (iterArc Arc j) f}:ℝ)) ∧
    (∀ m j, ∃ r : IterV (V m 0) j → ℕ, ∀ x y, iterArc Arc j x y → r x<r y) :=
  ⟨real_density,fun m j k hk => iter_poly_count m 0 k j hk,fun m j => iter_gadget_acyclic m 0 j⟩


/-- A star-shaped tree decomposition certificate: any vertex present in two
distinct bags must be present in the central bag, which is exactly the
connected-bag condition on the star tree. -/
structure StarDecomposition {β I : Type*} (R : β → β → Prop) (c : I)
    (bag : I → Finset β) (maxSize : ℕ) : Prop where
  covers : ∀ v, ∃ b, v ∈ bag b
  edges : ∀ x y, R x y → ∃ b, x ∈ bag b ∧ y ∈ bag b
  connected : ∀ v b b', b≠b' → v ∈ bag b → v ∈ bag b' → v ∈ bag c
  size : ∀ b, (bag b).card≤maxSize

inductive BagId (m n : ℕ)
  | main | tail | U (i : Fin m) | W (j : Fin n)
  deriving DecidableEq,Fintype

def bag {m n : ℕ} : BagId m n → Finset (V m n)
  | .main => {.a,.b,.d}
  | .tail => {.b,.c,.d}
  | .U i => {.u i,.d}
  | .W j => {.a,.w j,.d}

set_option grind.warning false in
theorem star_gadget (m n : ℕ) : StarDecomposition (@Arc m n) (BagId.main) bag 3 := by
  constructor
  · intro v
    cases v with
    | a => exact ⟨.main,by simp [bag]⟩
    | b => exact ⟨.main,by simp [bag]⟩
    | c => exact ⟨.tail,by simp [bag]⟩
    | d => exact ⟨.main,by simp [bag]⟩
    | u i => exact ⟨.U i,by simp [bag]⟩
    | w j => exact ⟨.W j,by simp [bag]⟩
  · intro x y h
    cases h with
    | ab => exact ⟨.main,by simp [bag]⟩
    | bc => exact ⟨.tail,by simp [bag]⟩
    | cd => exact ⟨.tail,by simp [bag]⟩
    | ud i => exact ⟨.U i,by simp [bag]⟩
    | wa j => exact ⟨.W j,by simp [bag]⟩
    | wd j => exact ⟨.W j,by simp [bag]⟩
  · intro v b b' h hb hb'
    cases b <;> cases b' <;> simp [bag] at hb hb' ⊢ <;> grind
  · intro b
    cases b <;> simp [bag,Finset.card_insert_of_not_mem]

def sourceBag {β I : Type*} [DecidableEq β] (bag : I → Finset β) (b : I) :
    Finset (Option β) := insert none ((bag b).image some)

theorem source_star {β I : Type*} [DecidableEq β] {R : β → β → Prop}
    {c : I} {bag : I → Finset β} {h : ℕ} (D : StarDecomposition R c bag h) :
    StarDecomposition (sourceArc R) c (sourceBag bag) (h+1) := by
  constructor
  · intro v
    cases v with
    | none => exact ⟨c,by simp [sourceBag]⟩
    | some v =>
      obtain ⟨b,hb⟩ := D.covers v
      exact ⟨b,by simp [sourceBag,hb]⟩
  · intro x y hx
    cases x with
    | none =>
      cases y with
      | none => exact False.elim hx
      | some y =>
        obtain ⟨b,hb⟩ := D.covers y
        exact ⟨b,by simp [sourceBag,hb]⟩
    | some x =>
      cases y with
      | none => exact False.elim hx
      | some y =>
        obtain ⟨b,h1,h2⟩ := D.edges x y hx
        exact ⟨b,by simp [sourceBag,h1,h2]⟩
  · intro v b b' hne hb hb'
    cases v with
    | none => simp [sourceBag]
    | some v =>
      simp [sourceBag] at hb hb' ⊢
      exact D.connected _ _ _ hne hb hb'
  · intro b
    unfold sourceBag
    rw [Finset.card_insert_of_not_mem (by simp),
      Finset.card_image_of_injective _ (Option.some_injective β)]
    exact Nat.add_le_add_right (D.size b) _

theorem treewidth_certificates (m n : ℕ) :
    StarDecomposition (@Arc m n) BagId.main bag 3 ∧
    StarDecomposition (sourceArc (@Arc m n)) BagId.main (sourceBag bag) 4 :=
  ⟨star_gadget m n, source_star (star_gadget m n)⟩


/-- Combined full Section 3 conclusions with explicit families. The two dense
sets are formed from genuine oriented chromatic polynomials, as witnessed
by the checked finite-color counting equalities in the other declarations. -/
theorem all_density_and_width :
    Dense CoxDuffyDensity.rootSet ∧ Dense realRootSet ∧
      (∀ m n, StarDecomposition (@Arc m n) BagId.main bag 3 ∧
        StarDecomposition (sourceArc (@Arc m n)) BagId.main (sourceBag bag) 4) :=
  ⟨CoxDuffyDensity.complex_density,real_density,treewidth_certificates⟩

end
end CoxDuffyRealDensity
