import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.TensorProduct.Finiteness
import Mathlib.Tactic

open Set
open scoped TensorProduct
namespace AllocationWitness

variable {A V : Type*} [AddCommGroup V] [Module ℚ V] [FiniteDimensional ℚ V]

def vSpan (s : Finset A) (u : A→V) : Submodule ℚ V :=
  Submodule.span ℚ (u '' (s:Set A))

def tensorSpan (s : Finset A) (u : A→V) : Submodule ℚ (V ⊗[ℚ] V) :=
  Submodule.span ℚ ((fun a => u a ⊗ₜ[ℚ] u a) '' (s:Set A))

def Unsplittable (s : Finset A) (u : A→V) : Prop :=
  ∀ U W : Submodule ℚ V, (∀ a∈s, u a∈U ∨ u a∈W) →
    vSpan s u≤U ∨ vSpan s u≤W

omit [FiniteDimensional ℚ V] in
theorem vspan_mem (s : Finset A) (u : A→V) (a : A) (ha : a∈s) :
    u a∈vSpan s u := Submodule.subset_span ⟨a,ha,rfl⟩

omit [FiniteDimensional ℚ V] in
theorem tspan_mem (s : Finset A) (u : A→V) (a : A) (ha : a∈s) :
    u a ⊗ₜ[ℚ] u a∈tensorSpan s u := Submodule.subset_span ⟨a,ha,rfl⟩

omit [FiniteDimensional ℚ V] in
theorem vspan_le (s t : Finset A) (u : A→V) (h : s⊆t) :
    vSpan s u≤vSpan t u := Submodule.span_mono (Set.image_mono h)

omit [FiniteDimensional ℚ V] in
theorem vspan_le_of_mem (s : Finset A) (u : A→V) (U : Submodule ℚ V)
    (h : ∀a∈s,u a∈U) : vSpan s u≤U := by
  apply Submodule.span_le.mpr
  rintro x ⟨a,ha,rfl⟩
  exact h a ha

def productBilinear (f g : V→ₗ[ℚ] ℚ) : V→ₗ[ℚ] (V→ₗ[ℚ] ℚ) where
  toFun x := f x • g
  map_add' x y := by simp [add_smul]
  map_smul' a x := by simp [smul_smul]

def productTensor (f g : V→ₗ[ℚ] ℚ) : V ⊗[ℚ] V →ₗ[ℚ] ℚ :=
  TensorProduct.lift (productBilinear f g)

omit [FiniteDimensional ℚ V] in
theorem product_tensor_eval (f g : V→ₗ[ℚ] ℚ) (x y : V) :
    productTensor f g (x ⊗ₜ[ℚ] y)=f x*g y := by
  simp [productTensor, productBilinear,smul_eq_mul]

theorem two_color_tensor {s W : Finset A} (u : A→V) (hW : W⊆s)
    (ht : tensorSpan W u=tensorSpan s u) (hs : Unsplittable s u)
    (c : A→Bool) :
    vSpan (W.filter (fun a=>c a=true)) u=vSpan s u ∨
    vSpan (W.filter (fun a=>c a=false)) u=vSpan s u := by
  classical
  let U := vSpan (W.filter (fun a=>c a=true)) u
  let Z := vSpan (W.filter (fun a=>c a=false)) u
  let T := vSpan s u
  have hU : U≤T := vspan_le _ _ _ ((Finset.filter_subset _ _).trans hW)
  have hZ : Z≤T := vspan_le _ _ _ ((Finset.filter_subset _ _).trans hW)
  by_contra hn
  push Not at hn
  have hU' : ¬T≤U := fun h => hn.1 (le_antisymm hU h)
  have hZ' : ¬T≤Z := fun h => hn.2 (le_antisymm hZ h)
  obtain ⟨x,hx,hxU⟩ : ∃ x∈T,x∉U := by
    by_contra h
    push Not at h
    exact hU' h
  obtain ⟨y,hy,hyZ⟩ : ∃ y∈T,y∉Z := by
    by_contra h
    push Not at h
    exact hZ' h
  obtain ⟨f,hfx,hf⟩ := Submodule.exists_dual_map_eq_bot_of_notMem (p:=U) hxU inferInstance
  obtain ⟨g,hgy,hg⟩ := Submodule.exists_dual_map_eq_bot_of_notMem (p:=Z) hyZ inferInstance
  have hfU : ∀x∈U, f x=0 := by
    intro x hx
    have hh : f x∈U.map f := ⟨x,hx,rfl⟩
    rw [hf] at hh
    exact hh
  have hgZ : ∀x∈Z, g x=0 := by
    intro x hx
    have hh : g x∈Z.map g := ⟨x,hx,rfl⟩
    rw [hg] at hh
    exact hh
  have hker : tensorSpan W u≤(productTensor f g).ker := by
    apply Submodule.span_le.mpr
    rintro z ⟨a,ha,rfl⟩
    change productTensor f g (u a ⊗ₜ[ℚ] u a)=0
    rw [product_tensor_eval]
    cases hca : c a
    · rw [hgZ _ (vspan_mem _ _ _ (Finset.mem_filter.mpr ⟨ha,hca⟩)),mul_zero]
    · rw [hfU _ (vspan_mem _ _ _ (Finset.mem_filter.mpr ⟨ha,hca⟩)),zero_mul]
  rw [ht] at hker
  have hcov : ∀a∈s,u a∈f.ker∨u a∈g.ker := by
    intro a ha
    have hh := hker (tspan_mem s u a ha)
    change productTensor f g (u a ⊗ₜ[ℚ] u a)=0 at hh
    rw [product_tensor_eval] at hh
    exact mul_eq_zero.mp hh
  rcases hs f.ker g.ker hcov with hh|hh
  · exact hfx (hh hx)
  · exact hgy (hh hy)

theorem tensor_witness_exists (s : Finset A) (u : A→V) :
    ∃ W : Finset A, W⊆s ∧ tensorSpan W u=tensorSpan s u ∧
      W.card≤Module.finrank ℚ (V ⊗[ℚ] V) := by
  classical
  let t : Set (V ⊗[ℚ] V) := (fun a => u a ⊗ₜ[ℚ] u a) '' (s:Set A)
  obtain ⟨B,hB,hcard,hspan,_⟩ := Submodule.exists_finset_span_eq_linearIndepOn ℚ t
  have hh : ∀ x : ↥B, ∃ a∈s, u a ⊗ₜ[ℚ] u a=x.val := fun x => hB x.property
  choose w hws hw using hh
  let W := (Finset.univ : Finset ↥B).image w
  have hWs : W⊆s := by
    intro a ha
    obtain ⟨x,_,rfl⟩ := Finset.mem_image.mp ha
    exact hws x
  have he : ((fun a => u a ⊗ₜ[ℚ] u a) '' (W:Set A))=(B:Set (V ⊗[ℚ] V)) := by
    ext z
    constructor
    · rintro ⟨a,ha,rfl⟩
      obtain ⟨x,_,rfl⟩ := Finset.mem_image.mp ha
      change u (w x) ⊗ₜ[ℚ] u (w x) ∈ (B:Set (V ⊗[ℚ] V))
      rw [hw]
      exact x.property
    · intro hz
      let x : ↥B := ⟨z,hz⟩
      exact ⟨w x,Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩,hw x⟩
  refine ⟨W,hWs,?_ ,?_⟩
  · unfold tensorSpan
    rw [he]
    exact hspan
  · calc
      W.card≤(Finset.univ : Finset ↥B).card := Finset.card_image_le
      _ = B.card := by simp
      _ = Module.finrank ℚ (Submodule.span ℚ t) := hcard
      _ ≤ _ := Submodule.finrank_le _

def GoodPartition (s : Finset A) (u : A→V) (P : Finset (Finset A)) : Prop :=
  (∀ t∈P,t.Nonempty ∧ t⊆s ∧ Unsplittable t u) ∧
  (∀ a∈s,∃ t∈P,a∈t) ∧
  ∀ t∈P,∀ t'∈P,t≠t'→Disjoint t t'

theorem vspan_rank_pos (s : Finset A) (u : A→V) (hs : s.Nonempty)
    (hn : ∀a∈s,u a≠0) : 0<Module.finrank ℚ (vSpan s u) := by
  obtain ⟨a,ha⟩ := hs
  exact Module.finrank_pos_iff_exists_ne_zero.mpr
    ⟨⟨u a,vspan_mem s u a ha⟩,fun h => hn a ha (congrArg Subtype.val h)⟩

open Classical in
theorem proper_split (s : Finset A) (u : A→V) (h : ¬Unsplittable s u) :
    ∃ s₁ s₂ : Finset A, s₁⊆s ∧ s₂⊆s ∧ Disjoint s₁ s₂ ∧ s₁∪s₂=s ∧
      Module.finrank ℚ (vSpan s₁ u)<Module.finrank ℚ (vSpan s u) ∧
      Module.finrank ℚ (vSpan s₂ u)<Module.finrank ℚ (vSpan s u) := by
  classical
  unfold Unsplittable at h
  push Not at h
  obtain ⟨U,Z,hcov,hU,hZ⟩ := h
  let s₁ := s.filter (fun a => u a∈U)
  let s₂ := s.filter (fun a => u a∉U)
  have h₁ : s₁⊆s := Finset.filter_subset _ _
  have h₂ : s₂⊆s := Finset.filter_subset _ _
  have hd : Disjoint s₁ s₂ := Finset.disjoint_left.mpr fun a h1 h2 =>
    (Finset.mem_filter.mp h2).2 (Finset.mem_filter.mp h1).2
  have hu : s₁∪s₂=s := by
    ext a
    simp [s₁,s₂]
    tauto
  have h1U : vSpan s₁ u≤U := vspan_le_of_mem _ _ _ (fun a ha => (Finset.mem_filter.mp ha).2)
  have h2Z : vSpan s₂ u≤Z := vspan_le_of_mem _ _ _ (fun a ha =>
    (hcov a (Finset.mem_filter.mp ha).1).resolve_left (Finset.mem_filter.mp ha).2)
  refine ⟨s₁,s₂,h₁,h₂,hd,hu,?_,?_⟩
  · apply Submodule.finrank_lt_finrank_of_lt
    exact lt_of_le_not_ge (vspan_le _ _ _ h₁) (fun hh => hU (hh.trans h1U))
  · apply Submodule.finrank_lt_finrank_of_lt
    exact lt_of_le_not_ge (vspan_le _ _ _ h₂) (fun hh => hZ (hh.trans h2Z))

omit [FiniteDimensional ℚ V] in
open Classical in
theorem combine_partitions (s s₁ s₂ : Finset A) (u : A→V) (P₁ P₂ : Finset (Finset A))
    (h₁ : s₁⊆s) (h₂ : s₂⊆s) (hd : Disjoint s₁ s₂) (hu : s₁∪s₂=s)
    (hP₁ : GoodPartition s₁ u P₁) (hP₂ : GoodPartition s₂ u P₂) :
    GoodPartition s u (P₁∪P₂) := by
  classical
  refine ⟨?_,?_,?_⟩
  · intro t ht
    rcases Finset.mem_union.mp ht with ht|ht
    · obtain ⟨hn,hs,hh⟩ := hP₁.1 t ht
      exact ⟨hn,hs.trans h₁,hh⟩
    · obtain ⟨hn,hs,hh⟩ := hP₂.1 t ht
      exact ⟨hn,hs.trans h₂,hh⟩
  · intro a ha
    rw [← hu] at ha
    rcases Finset.mem_union.mp ha with ha|ha
    · obtain ⟨t,ht,hat⟩ := hP₁.2.1 a ha
      exact ⟨t,Finset.mem_union_left _ ht,hat⟩
    · obtain ⟨t,ht,hat⟩ := hP₂.2.1 a ha
      exact ⟨t,Finset.mem_union_right _ ht,hat⟩
  · intro t ht t' ht' hne
    rcases Finset.mem_union.mp ht with ht|ht <;> rcases Finset.mem_union.mp ht' with ht'|ht'
    · exact hP₁.2.2 t ht t' ht' hne
    · exact Disjoint.mono (hP₁.1 t ht).2.1 (hP₂.1 t' ht').2.1 hd
    · exact Disjoint.mono (hP₂.1 t ht).2.1 (hP₁.1 t' ht').2.1 hd.symm
    · exact hP₂.2.2 t ht t' ht' hne

theorem terminal_partition (s : Finset A) (u : A→V) (hn : ∀a∈s,u a≠0) :
    ∃ P : Finset (Finset A), GoodPartition s u P ∧
      P.card≤2^(Module.finrank ℚ (vSpan s u)-1) := by
  classical
  generalize hr : Module.finrank ℚ (vSpan s u)=n
  induction n using Nat.strong_induction_on generalizing s with
  | h n ih =>
    by_cases hz : s.Nonempty
    · by_cases ht : Unsplittable s u
      · refine ⟨{s}, ⟨?_,?_,?_⟩,by simp; exact Nat.one_le_iff_ne_zero.2 (pow_ne_zero _ (by decide))⟩
        · intro t ht'
          rw [Finset.mem_singleton] at ht'
          subst t
          exact ⟨hz,Finset.Subset.rfl,ht⟩
        · intro a ha
          exact ⟨s,Finset.mem_singleton_self _,ha⟩
        · intro t ht₁ t' ht₂ hne
          rw [Finset.mem_singleton] at ht₁ ht₂
          exact (hne (ht₁.trans ht₂.symm)).elim
      · obtain ⟨s₁,s₂,h₁,h₂,hd,hu,hr₁,hr₂⟩ := proper_split s u ht
        have hn₁ : s₁.Nonempty := by
          by_contra hh
          rw [Finset.not_nonempty_iff_eq_empty.mp hh,Finset.empty_union] at hu
          rw [hu] at hr₂
          omega
        have hn₂ : s₂.Nonempty := by
          by_contra hh
          rw [Finset.not_nonempty_iff_eq_empty.mp hh,Finset.union_empty] at hu
          rw [hu] at hr₁
          omega
        have hpos₁ := vspan_rank_pos s₁ u hn₁ (fun a ha => hn a (h₁ ha))
        have hpos₂ := vspan_rank_pos s₂ u hn₂ (fun a ha => hn a (h₂ ha))
        obtain ⟨P₁,hP₁,hc₁⟩ := ih _ (hr₁.trans_eq hr) s₁ (fun a ha => hn a (h₁ ha)) rfl
        obtain ⟨P₂,hP₂,hc₂⟩ := ih _ (hr₂.trans_eq hr) s₂ (fun a ha => hn a (h₂ ha)) rfl
        refine ⟨P₁∪P₂,combine_partitions s s₁ s₂ u P₁ P₂ h₁ h₂ hd hu hP₁ hP₂,?_⟩
        have hn2 : 2≤n := by omega
        have hm₁ : 2^(Module.finrank ℚ (vSpan s₁ u)-1) ≤ 2^(n-2) :=
          Nat.pow_le_pow_right (by decide) (by omega)
        have hm₂ : 2^(Module.finrank ℚ (vSpan s₂ u)-1) ≤ 2^(n-2) :=
          Nat.pow_le_pow_right (by decide) (by omega)
        calc
          _ ≤ P₁.card+P₂.card := Finset.card_union_le _ _
          _ ≤ 2^(n-2)+2^(n-2) := Nat.add_le_add (hc₁.trans hm₁) (hc₂.trans hm₂)
          _ = 2^(n-1) := by rw [show n-1=(n-2)+1 by omega,pow_succ]; omega
    · rw [Finset.not_nonempty_iff_eq_empty.mp hz]
      exact ⟨∅,by simp [GoodPartition],by simp⟩

theorem tensor_witness_square (s : Finset A) (u : A→V) :
    ∃ W : Finset A, W⊆s ∧ tensorSpan W u=tensorSpan s u ∧
      W.card≤(Module.finrank ℚ V)^2 := by
  obtain ⟨W,hW,ht,hcard⟩ := tensor_witness_exists s u
  exact ⟨W,hW,ht,by simpa [Module.finrank_tensorProduct,pow_two] using hcard⟩

section IntegerCramer

open Matrix

theorem integer_cramer_ambient {m n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix m n ℤ) (x : m→ℤ) (c : n→ℚ) (e : n→m)
    (h : (A.map (Int.castRingHom ℚ))*ᵥ c = fun i => (x i:ℚ)) :
    ∃ z : n→ℤ, ∀ i, (A.submatrix e id).det*x i = (A*ᵥ z) i := by
  let B : Matrix n n ℤ := A.submatrix e id
  let z : n→ℤ := B.adjugate *ᵥ (x ∘ e)
  let Bq : Matrix n n ℚ := B.map (Int.castRingHom ℚ)
  have hB : Bq *ᵥ c = fun i => (x (e i):ℚ) := by
    funext i
    exact congrFun h (e i)
  have hz : (fun i => (z i:ℚ)) = (B.det:ℚ) • c := by
    calc
      _ = Bq.adjugate *ᵥ (fun i => (x (e i):ℚ)) := by
        have hAdj : B.adjugate.map (Int.castRingHom ℚ)=Bq.adjugate :=
          (Int.castRingHom ℚ).map_adjugate B
        funext i
        have hh := RingHom.map_mulVec (Int.castRingHom ℚ) B.adjugate (x ∘ e) i
        change (z i:ℚ) = (B.adjugate.map (Int.castRingHom ℚ) *ᵥ (fun i=>(x (e i):ℚ))) i at hh
        rwa [hAdj] at hh
      _ = (B.det:ℚ) • c := by
        rw [← hB,Matrix.mulVec_mulVec,Matrix.adjugate_mul,Matrix.smul_mulVec,Matrix.one_mulVec]
        have hdet : Bq.det=(B.det:ℚ) := ((Int.castRingHom ℚ).map_det B).symm
        rw [hdet]
  refine ⟨z,?_⟩
  intro i
  have hh := RingHom.map_mulVec (Int.castRingHom ℚ) A z i
  change ((A*ᵥ z) i:ℚ) = ((A.map (Int.castRingHom ℚ))*ᵥ (fun j => (z j:ℚ))) i at hh
  rw [hz,Matrix.mulVec_smul,h] at hh
  change ((A*ᵥ z) i:ℚ) = (B.det:ℚ)*(x i:ℚ) at hh
  exact_mod_cast hh.symm

theorem integer_cramer_linear {m n : Type*} [Fintype n] [DecidableEq n]
    {F : Type*} [Field F] [CharZero F]
    (A : Matrix m n ℤ) (x : m→ℤ) (c : n→ℚ) (e : n→m)
    (h : (A.map (Int.castRingHom ℚ))*ᵥ c = fun i => (x i:ℚ))
    (f : (m→F)→ₗ[F] F) :
    ∃ z : n→ℤ, ((A.submatrix e id).det:F)*f (fun i=>(x i:F)) =
      ∑ j, (z j:F)*f (fun i => (A i j:F)) := by
  obtain ⟨z,hz⟩ := integer_cramer_ambient A x c e h
  refine ⟨z,?_⟩
  have he : ((A.submatrix e id).det:F) • (fun i=>(x i:F)) =
      ∑ j, (z j:F) • (fun i => (A i j:F)) := by
    funext i
    have hh := congrArg (fun n : ℤ => (n:F)) (hz i)
    simp only [Pi.smul_apply,smul_eq_mul,Finset.sum_apply]
    change (((A.submatrix e id).det:F)*(x i:F)) = ∑ j, (z j:F)*(A i j:F)
    simp [mulVec,dotProduct] at hh
    rw [hh]
    apply Finset.sum_congr rfl
    intro j _
    ring
  have hh := congrArg f he
  simpa [smul_eq_mul] using hh

end IntegerCramer

section Valuation

variable {F : Type*} [Field F] [CharZero F]

structure IntValuation (F : Type*) [Field F] [CharZero F] where
  val : F→WithTop ℤ
  zero : val 0=⊤
  mul : ∀x y, val (x*y)=val x+val y
  add : ∀x y, min (val x) (val y)≤val (x+y)
  int_nonneg : ∀ z : ℤ, 0≤val (z:F)

theorem valuation_sum_lower (v : IntValuation F) {n : Type*} (S : Finset n)
    (a : n→F) (h : WithTop ℤ) (ha : ∀ i∈S,h≤v.val (a i)) :
    h≤v.val (∑ i∈S,a i) := by
  classical
  induction S using Finset.induction_on with
  | empty => simp [v.zero]
  | insert i S hi ih =>
    rw [Finset.sum_insert hi]
    apply le_trans (le_min (ha i (Finset.mem_insert_self _ _))
      (ih (fun j hj => ha j (Finset.mem_insert_of_mem hj)))) (v.add _ _)

theorem valuation_linear_combination (v : IntValuation F) {n : Type*} [Fintype n]
    (a : n→F) (z : n→ℤ) (h : WithTop ℤ) (ha : ∀i,h≤v.val (a i)) :
    h≤v.val (∑ i, (z i:F)*a i) := by
  apply valuation_sum_lower v
  intro i _
  rw [v.mul]
  calc
    h = 0+h := by simp
    _ ≤ _ := add_le_add (v.int_nonneg _) (ha i)

open Matrix in
theorem valuation_cramer_bound {m n : Type*} [Fintype n] [DecidableEq n]
    (v : IntValuation F) (A : Matrix m n ℤ) (x : m→ℤ) (c : n→ℚ) (e : n→m)
    (h : (A.map (Int.castRingHom ℚ))*ᵥ c = fun i => (x i:ℚ))
    (f : (m→F)→ₗ[F] F) (δ a b : ℤ)
    (hdet : v.val ((A.submatrix e id).det:F)=δ)
    (hx : v.val (f (fun i=>(x i:F)))=a)
    (hcols : ∀ j, (b:WithTop ℤ)≤v.val (f (fun i=>(A i j:F)))) :
    b-a≤δ := by
  obtain ⟨z,hz⟩ := integer_cramer_linear A x c e h f
  have hh := valuation_linear_combination v (fun j => f (fun i=>(A i j:F))) z (b:WithTop ℤ) hcols
  rw [← hz,v.mul,hdet,hx] at hh
  have h' : b≤δ+a := by exact_mod_cast hh
  omega

theorem charge_arithmetic (a s t δ : ℤ) (hs : s≤2*t) (hδ : 0≤δ)
    (hval : a<0 → min 0 (a+t)-a≤δ) :
    s≤2*δ+2*max 0 (a+t) := by
  by_cases ha : a<0
  · have hh := hval ha
    by_cases h : a+t≤0
    · rw [min_eq_right h] at hh
      rw [max_eq_left h]
      omega
    · rw [min_eq_left (by omega : 0≤a+t)] at hh
      rw [max_eq_right (by omega : 0≤a+t)]
      omega
  · have hh : t≤max 0 (a+t) := by omega
    omega

open Matrix in
theorem determinant_spread_charge {m n : Type*} [Fintype n] [DecidableEq n]
    (v : IntValuation F) (A : Matrix m n ℤ) (x : m→ℤ) (c : n→ℚ) (e : n→m)
    (h : (A.map (Int.castRingHom ℚ))*ᵥ c = fun i => (x i:ℚ))
    (f : (m→F)→ₗ[F] F) (δ a s t : ℤ) (hs : s≤2*t)
    (hdet : v.val ((A.submatrix e id).det:F)=δ)
    (hx : a<0 → v.val (f (fun i=>(x i:F)))=a)
    (hcols : ∀ j, (min 0 (a+t):WithTop ℤ)≤v.val (f (fun i=>(A i j:F)))) :
    s≤2*δ+2*max 0 (a+t) := by
  apply charge_arithmetic a s t δ hs
  · have hh := v.int_nonneg (A.submatrix e id).det
    rw [hdet] at hh
    exact_mod_cast hh
  · intro ha
    have hc := valuation_cramer_bound v A x c e h f δ a (min 0 (a+t)) hdet (hx ha)
    apply hc
    intro j
    exact mod_cast hcols j

end Valuation
section PairSelection

theorem allocation_high_side (a b m₀ m₁ s : ℤ)
    (hs : a+b=m₀+m₁+s) :
    m₀+(s+1)/2≤a ∨ m₁+(s+1)/2≤b := by omega

theorem allocation_two_color_side (s W : Finset A) (u : A→V) (hW : W⊆s)
    (ht : tensorSpan W u=tensorSpan s u) (hu : Unsplittable s u)
    (a b : A→ℤ) (m₀ m₁ spread : ℤ)
    (hconst : ∀ w∈W,a w+b w=m₀+m₁+spread) :
    ∃ J : Bool, ∃ H⊆W, vSpan H u=vSpan s u ∧
      ∀ w∈H, (if J then m₀+(spread+1)/2≤a w else m₁+(spread+1)/2≤b w) := by
  classical
  let c : A→Bool := fun w => decide (m₀+(spread+1)/2≤a w)
  rcases two_color_tensor u hW ht hu c with h|h
  · refine ⟨true,W.filter (fun w=>c w=true),Finset.filter_subset _ _,h,?_⟩
    intro w hw
    simpa [c] using (Finset.mem_filter.mp hw).2
  · refine ⟨false,W.filter (fun w=>c w=false),Finset.filter_subset _ _,h,?_⟩
    intro w hw
    have hmem := Finset.mem_filter.mp hw
    have hn : ¬m₀+(spread+1)/2≤a w := by simpa [c] using hmem.2
    have hh := allocation_high_side (a w) (b w) m₀ m₁ spread
      (hconst w hmem.1)
    exact hh.resolve_left hn

theorem adaptive_sign (a b : ℤ) (active₀ active₁ : Bool)
    (h₀n : active₀=false → a<0) (h₁n : active₁=false → b<0)
    (h₀p : active₀=true → 0≤a) (h₁p : active₁=true → 0≤b)
    (hpass₀ : active₀=true → a=0)
    (hpass₁ : active₀=false → active₁=true → b=0) :
    (0≤a+b → active₀=true ∧ active₁=true ∧ a=0) ∧
    (a+b<0 → a≤0 ∧ b≤0) := by
  cases active₀ <;> cases active₁ <;> simp_all <;> omega

omit [FiniteDimensional ℚ V] in
theorem witness_positive_charge (W : Finset A) (a : A→ℤ) (h : ℤ)
    (w : A) (hw : w∈W) (hh : h≤a w) :
    max 0 h≤∑ w∈W,max 0 (a w) := by
  have h0 : max 0 h≤max 0 (a w) := max_le_max le_rfl hh
  exact h0.trans (Finset.single_le_sum (fun i _ => le_max_left _ _) hw)

omit [FiniteDimensional ℚ V] in
open Classical in
theorem positive_charge_sum {P R : Type*} (S : Finset P) (B : Finset R) (base : P→R)
    (spread : P→ℝ) (ram : P→ℝ) (vp logp : R→ℝ) (positive : P→A→ℝ)
    (W : Finset A) (d L : ℝ)
    (hbase : ∀i∈S, base i∈B)
    (hspread : ∀i∈S, spread i≤2*ram i*vp (base i)+2*∑ w∈W,positive i w)
    (hlog : ∀p∈B,0≤logp p) (hvp : ∀p∈B,0≤vp p)
    (hram : ∀p∈B, (∑ i∈S.filter (fun i=>base i=p),ram i)≤d)
    (hpos : ∀w∈W, (∑ i∈S,positive i w*logp (base i))≤L) :
    (∑ i∈S,spread i*logp (base i))≤2*d*(∑ p∈B,vp p*logp p)+2*(W.card:ℝ)*L := by
  classical
  have h₁ : (∑ i∈S,spread i*logp (base i))≤
      ∑ i∈S,(2*ram i*vp (base i)+2*∑ w∈W,positive i w)*logp (base i) :=
    Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_right (hspread i hi) (hlog _ (hbase i hi))
  have he₁ : (∑ i∈S, (2*ram i*vp (base i))*logp (base i)) =
      ∑ p∈B,2*(∑ i∈S.filter (fun i=>base i=p),ram i)*vp p*logp p := by
    rw [← Finset.sum_fiberwise_of_maps_to hbase (fun i=>2*ram i*vp (base i)*logp (base i))]
    apply Finset.sum_congr rfl
    intro p hp
    simp only [Finset.mul_sum,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i hi
    rw [(Finset.mem_filter.mp hi).2]
  have h₂ : (∑ i∈S, (2*ram i*vp (base i))*logp (base i))≤
      2*d*(∑ p∈B,vp p*logp p) := by
    rw [he₁,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro p hp
    have hh := mul_le_mul_of_nonneg_right (hram p hp) (mul_nonneg (hvp p hp) (hlog p hp))
    nlinarith
  have he₂ : (∑ i∈S,(2*∑ w∈W,positive i w)*logp (base i)) =
      2*∑ w∈W,∑ i∈S,positive i w*logp (base i) := by
    simp only [Finset.mul_sum,Finset.sum_mul]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro w hw
    apply Finset.sum_congr rfl
    intro i hi
    ring
  have h₃ : (∑ i∈S,(2*∑ w∈W,positive i w)*logp (base i))≤2*(W.card:ℝ)*L := by
    rw [he₂]
    have hh : (∑ w∈W,∑ i∈S,positive i w*logp (base i))≤(W.card:ℝ)*L := by
      calc
        _ ≤ ∑ _w∈W,L := Finset.sum_le_sum hpos
        _ = _ := by simp [nsmul_eq_mul]
    linarith
  simp_rw [add_mul,Finset.sum_add_distrib] at h₁
  linarith

end PairSelection
section MinorSelection
open Matrix

theorem nonzero_row_minor {m n : Type*} [Fintype m] [Fintype n] [DecidableEq n]
    (B : Matrix m n ℚ) (hB : LinearIndependent ℚ B.col) :
    ∃ e : n→m, (B.submatrix e id).det≠0 := by
  classical
  have ht : LinearIndependent ℚ B.transpose.row := by simpa using hB
  have hRank := ht.rank_matrix
  rw [Matrix.rank_transpose,Matrix.rank_eq_finrank_span_row] at hRank
  obtain ⟨f,hf,_,hlin⟩ := Submodule.exists_fun_fin_finrank_span_eq ℚ (Set.range B.row)
  choose e he using hf
  let E := Fintype.equivFinOfCardEq hRank.symm
  let e' : n→m := e ∘ E
  have hh : LinearIndependent ℚ (B.submatrix e' id).row := by
    have h' := hlin.comp E E.injective
    convert h' using 1
    funext i
    exact he (E i)
  have hUnit := Matrix.linearIndependent_rows_iff_isUnit.mp hh
  exact ⟨e', (isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det _).mp hUnit))⟩

theorem integer_minor_cramer {m n : Type*} [Fintype m] [Fintype n] [DecidableEq n]
    (A : Matrix m n ℤ) (x : m→ℤ)
    (hA : LinearIndependent ℚ (A.map (Int.castRingHom ℚ)).col)
    (hx : (fun i => (x i:ℚ))∈Submodule.span ℚ (Set.range (A.map (Int.castRingHom ℚ)).col)) :
    ∃ e : n→m, (A.submatrix e id).det≠0 ∧
      ∃ z : n→ℤ, ∀ i, (A.submatrix e id).det*x i=(A*ᵥ z) i := by
  obtain ⟨e,he⟩ := nonzero_row_minor (A.map (Int.castRingHom ℚ)) hA
  have hdet : (A.submatrix e id).det≠0 := by
    intro hh
    have h' : ((A.map (Int.castRingHom ℚ)).submatrix e id).det=((A.submatrix e id).det:ℚ) :=
      ((Int.castRingHom ℚ).map_det (A.submatrix e id)).symm
    rw [h',hh] at he
    norm_num at he
  rw [← Matrix.range_mulVecLin] at hx
  obtain ⟨c,hc⟩ := hx
  exact ⟨e,hdet,integer_cramer_ambient A x c e hc⟩

end MinorSelection

section BitFixture
def bitAllocation {r : ℕ} (k : ℤ) (b : Fin r→Bool) (j : Fin r) : ℤ :=
  if b j then -k else 0

theorem bit_pair_sum {r : ℕ} (k : ℤ) (b : Fin r→Bool) (j : Fin r) :
    bitAllocation k b j+bitAllocation k (fun i=> !(b i)) j= -k := by
  cases h : b j <;> simp [bitAllocation,h]

theorem bit_separation {r : ℕ} (k : ℤ) (hk : 0≤k) (b c : Fin r→Bool) (hne : b≠c) :
    ∃ j, |bitAllocation k b j-bitAllocation k c j|=k := by
  have hh : ∃ j, b j≠c j := by
    by_contra h
    push Not at h
    exact hne (funext h)
  obtain ⟨j,hj⟩ := hh
  refine ⟨j,?_⟩
  cases hb : b j <;> cases hc : c j <;> simp_all [bitAllocation,abs_of_nonneg hk]

theorem bit_classes_needed (r : ℕ) (k B : ℤ) (hk : 0≤k) (hB : B<k)
    (P : Finset (Finset (Fin r→Bool)))
    (hcover : ∀ b : Fin r→Bool, ∃ T∈P,b∈T)
    (hspread : ∀ T∈P,∀ b∈T,∀ c∈T,∀j,|bitAllocation k b j-bitAllocation k c j|≤B) :
    2^r≤P.card := by
  classical
  have hcard : ∀ T∈P,T.card≤1 := by
    intro T hT
    apply Finset.card_le_one.mpr
    intro b hb c hc
    by_contra hne
    obtain ⟨j,hj⟩ := bit_separation k hk b c hne
    have h := hspread T hT b hb c hc j
    rw [hj] at h
    omega
  have hc : (Finset.univ : Finset (Fin r→Bool)) ⊆ P.biUnion id := by
    intro b _
    obtain ⟨T,hT,hb⟩ := hcover b
    exact Finset.mem_biUnion.mpr ⟨T,hT,hb⟩
  calc
    2^r = (Finset.univ : Finset (Fin r→Bool)).card := by simp
    _ ≤ (P.biUnion id).card := Finset.card_le_card hc
    _ ≤ ∑ T∈P,T.card := Finset.card_biUnion_le
    _ ≤ ∑ _T∈P,1 := Finset.sum_le_sum hcard
    _ = P.card := by simp

end BitFixture
theorem terminal_partition_rank_bound (s : Finset A) (u : A→V)
    (hn : ∀ a∈s,u a≠0) (r : ℕ) (hr : Module.finrank ℚ V≤r+1) :
    ∃ P : Finset (Finset A), GoodPartition s u P ∧ P.card≤2^r := by
  obtain ⟨P,hP,hc⟩ := terminal_partition s u hn
  refine ⟨P,hP,hc.trans ?_⟩
  apply Nat.pow_le_pow_right (by decide)
  have h := Submodule.finrank_le (vSpan s u)
  omega

open Classical in
theorem tensor_witness_color_ready (s : Finset A) (u : A→V) (hs : Unsplittable s u) :
    ∃ W : Finset A, W⊆s ∧ W.card≤(Module.finrank ℚ V)^2 ∧
      ∀ c : A→Bool,
        vSpan (W.filter (fun a=>c a=true)) u=vSpan s u ∨
        vSpan (W.filter (fun a=>c a=false)) u=vSpan s u := by
  classical
  obtain ⟨W,hW,ht,hc⟩ := tensor_witness_square s u
  exact ⟨W,hW,hc,fun c=>two_color_tensor u hW ht hs c⟩

section CountTuples

theorem allocation_count {C P : Type*} [Fintype C] [Fintype P]
    (alloc : C→P→ℤ) (lo : P→ℤ) (spread : P→ℕ)
    (hlo : ∀ c p, lo p≤alloc c p)
    (hhi : ∀ c p, alloc c p≤lo p+spread p) :
    Nat.card (Set.range alloc) ≤ 2^(∑ p,spread p) := by
  classical
  let F := fun a : Set.range alloc => fun p : P =>
    (⟨(a.val p-lo p).toNat,by
      obtain ⟨c,hc⟩ := a.property
      have hh := congrFun hc p
      have hl := hlo c p
      have hu := hhi c p
      omega⟩ : Fin (spread p+1))
  have hF : Function.Injective F := by
    intro a b he
    apply Subtype.ext
    funext p
    have hh := congrArg Fin.val (congrFun he p)
    change (a.val p-lo p).toNat=(b.val p-lo p).toNat at hh
    obtain ⟨c,hc⟩ := a.property
    obtain ⟨c',hc'⟩ := b.property
    have h1 := congrFun hc p
    have h2 := congrFun hc' p
    have hl := hlo c p
    have hl' := hlo c' p
    omega
  calc
    Nat.card (Set.range alloc) ≤ Nat.card (∀ p : P, Fin (spread p+1)) :=
      Nat.card_le_card_of_injective F hF
    _ = ∏ p,(spread p+1) := by simp [Nat.card_eq_fintype_card]
    _ ≤ ∏ p,2^(spread p) := by
      apply Finset.prod_le_prod (fun p _ => Nat.zero_le _)
      intro p _
      let k := spread p
      change k+1≤2^k
      induction k with
      | zero => simp
      | succ k ih => rw [pow_succ]; omega
    _ = _ := by rw [Finset.prod_pow_eq_pow_sum]

end CountTuples

section DeterminantBound
open Matrix

theorem det_entry_bound {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℤ) (T : ℤ) (h : ∀i j, |A i j|≤T) :
    |A.det|≤(Fintype.card n).factorial*T^(Fintype.card n) := by
  classical
  rw [Matrix.det_apply]
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  calc
    _ ≤ ∑ _σ : Equiv.Perm n,T^(Fintype.card n) := by
      apply Finset.sum_le_sum
      intro σ _
      have hsign : |(Equiv.Perm.sign σ:ℤ)|=1 := by
        rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h|h <;> simp [h]
      change |(Equiv.Perm.sign σ:ℤ)*(∏ i,A (σ i) i)|≤_
      rw [abs_mul,hsign,one_mul,Finset.abs_prod]
      calc
        _ ≤ ∏ _i : n,T := Finset.prod_le_prod (fun i _=>abs_nonneg _) (fun i _=>h _ _)
        _ = _ := by simp
    _ = _ := by simp [Fintype.card_perm]

end DeterminantBound
end AllocationWitness

#print axioms AllocationWitness.vspan_mem
#print axioms AllocationWitness.tspan_mem
#print axioms AllocationWitness.vspan_le
#print axioms AllocationWitness.vspan_le_of_mem
#print axioms AllocationWitness.product_tensor_eval
#print axioms AllocationWitness.two_color_tensor
#print axioms AllocationWitness.tensor_witness_exists
#print axioms AllocationWitness.vspan_rank_pos
#print axioms AllocationWitness.proper_split
#print axioms AllocationWitness.combine_partitions
#print axioms AllocationWitness.terminal_partition
#print axioms AllocationWitness.tensor_witness_square
#print axioms AllocationWitness.integer_cramer_ambient
#print axioms AllocationWitness.integer_cramer_linear
#print axioms AllocationWitness.valuation_sum_lower
#print axioms AllocationWitness.valuation_linear_combination
#print axioms AllocationWitness.valuation_cramer_bound
#print axioms AllocationWitness.charge_arithmetic
#print axioms AllocationWitness.determinant_spread_charge
#print axioms AllocationWitness.allocation_high_side
#print axioms AllocationWitness.allocation_two_color_side
#print axioms AllocationWitness.adaptive_sign
#print axioms AllocationWitness.witness_positive_charge
#print axioms AllocationWitness.positive_charge_sum
#print axioms AllocationWitness.nonzero_row_minor
#print axioms AllocationWitness.integer_minor_cramer
#print axioms AllocationWitness.bit_pair_sum
#print axioms AllocationWitness.bit_separation
#print axioms AllocationWitness.bit_classes_needed
#print axioms AllocationWitness.terminal_partition_rank_bound
#print axioms AllocationWitness.tensor_witness_color_ready
#print axioms AllocationWitness.allocation_count
#print axioms AllocationWitness.det_entry_bound
