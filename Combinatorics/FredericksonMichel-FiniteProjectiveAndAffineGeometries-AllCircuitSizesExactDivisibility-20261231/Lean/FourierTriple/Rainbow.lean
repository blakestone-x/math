import AffineCompletion
import Mathlib.Algebra.Algebra.Operations
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

open Set
open scoped Pointwise
noncomputable section
namespace Rainbow
theorem exists_independent_representatives {K V : Type*} [Field K] [AddCommGroup V]
    [Module K V] [FiniteDimensional K V] (r : ℕ) (C : Fin r → Set V)
    (hC : ∀ i, Submodule.span K (C i) = ⊤) (hr : r ≤ Module.finrank K V) :
    ∃ b : Fin r → V, LinearIndependent K b ∧ ∀ i, b i ∈ C i := by
  induction r with
  | zero =>
    refine ⟨Fin.elim0, ?_, fun i => Fin.elim0 i⟩
    rw [Fintype.linearIndependent_iff]
    intro g hg i
    exact Fin.elim0 i
  | succ r ih =>
    obtain ⟨b,hb,hmem⟩ := ih (fun i => C i.succ) (fun i => hC i.succ) (by omega)
    have hdim : Module.finrank K (Submodule.span K (Set.range b)) < Module.finrank K V := by
      rw [finrank_span_eq_card hb, Fintype.card_fin]
      omega
    have hproper : Submodule.span K (Set.range b) < ⊤ :=
      Submodule.lt_top_of_finrank_lt_finrank hdim
    have hn : ¬ C 0 ⊆ Submodule.span K (Set.range b) := by
      intro hs
      have h := Submodule.span_le.mpr hs
      rw [hC 0] at h
      exact (not_le_of_gt hproper) h
    obtain ⟨x,hx,houtside⟩ := Set.not_subset.mp hn
    refine ⟨Fin.cons x b, hb.finCons houtside, ?_⟩
    intro i
    refine Fin.cases ?_ (fun j => ?_) i
    · simpa using hx
    · simpa using hmem j
#print axioms exists_independent_representatives

theorem large_multiplicative_span {K F : Type*} [Field K] [Field F] [Algebra K F]
    [Fintype F] (H : Set F) [Fintype H]
    (hone : (1:F) ∈ H) (hmul : ∀ x∈H, ∀ y∈H, x*y∈H)
    (hbig : Fintype.card H ^ 2 > Fintype.card F) :
    Submodule.span K H = ⊤ := by
  classical
  let S := Submodule.span K H
  have hSone : (1:F) ∈ S := Submodule.subset_span hone
  have hSmul : ∀ x∈S, ∀ y∈S, x*y ∈ S := by
    intro x hx y hy
    have h := Submodule.mul_mem_mul hx hy
    change x*y ∈ Submodule.span K H * Submodule.span K H at h
    rw [Submodule.span_mul_span] at h
    apply (Submodule.span_le.mpr ?_ : Submodule.span K (H*H) ≤ S) h
    rintro z ⟨a,ha,b,hb,rfl⟩
    exact Submodule.subset_span (hmul a ha b hb)
  by_contra hs
  obtain ⟨x,hx⟩ : ∃ x:F, x ∉ S := by
    by_contra! hh
    exact hs (eq_top_iff.mpr fun x _ => hh x)
  let f : S × S → F := fun ab => ab.1 + x*ab.2
  have hf : Function.Injective f := by
    intro a b hab
    by_cases h2 : a.2=b.2
    · apply Prod.ext _ h2
      apply Subtype.ext
      change (a.1:F) + x*(a.2:F) = (b.1:F) + x*(b.2:F) at hab
      rw [h2] at hab
      exact add_right_cancel hab
    · exfalso
      let d : S := a.2-b.2
      have hd : (d:F) ≠ 0 := by
        change (a.2:F)-(b.2:F) ≠ 0
        exact sub_ne_zero.mpr (fun h => h2 (Subtype.ext h))
      let m : S → S := fun y => ⟨(d:F)*(y:F),hSmul _ d.property _ y.property⟩
      have hm : Function.Injective m := by
        intro y z e
        apply Subtype.ext
        exact mul_left_cancel₀ hd (congrArg Subtype.val e)
      obtain ⟨v,hv⟩ := Finite.injective_iff_surjective.mp hm ⟨1,hSone⟩
      have hv' : (d:F)*(v:F)=1 := congrArg Subtype.val hv
      change (a.1:F) + x*(a.2:F) = (b.1:F) + x*(b.2:F) at hab
      have hxd : x*(d:F) = (b.1:F)-(a.1:F) := by
        change x*((a.2:F)-(b.2:F)) = _
        rw [mul_sub]
        linear_combination hab
      have hxeq : x=((b.1:F)-(a.1:F))*(v:F) := by
        rw [← hxd, mul_assoc, hv', mul_one]
      exact hx (hxeq ▸ hSmul _ (S.sub_mem b.1.property a.1.property) _ v.property)
  letI : Fintype S := Fintype.ofFinite _
  have hle := Fintype.card_le_of_injective f hf
  rw [Fintype.card_prod] at hle
  have hHS : Fintype.card H ≤ Fintype.card S :=
    Fintype.card_le_of_injective (fun h:H => (⟨h.1,Submodule.subset_span h.2⟩ : S))
      (fun a b e => Subtype.ext (congrArg (fun x : S => (x:F)) e))
  nlinarith
#print axioms large_multiplicative_span

theorem translated_spanning {K F : Type*} [Field K] [Field F] [Algebra K F]
    (H : Set F) (hH : Submodule.span K H = ⊤) (a:F) (ha:a≠0) :
    Submodule.span K ((fun y => a*y) '' H) = ⊤ := by
  let f := LinearMap.mulLeft K a
  change Submodule.span K (f '' H) = ⊤
  rw [← f.map_span, hH, Submodule.map_top, LinearMap.range_eq_top]
  intro y
  refine ⟨a⁻¹*y, ?_⟩
  change a*(a⁻¹*y)=y
  rw [← mul_assoc, mul_inv_cancel₀ ha, one_mul]
#print axioms translated_spanning

theorem coset_rainbow {K F : Type*} [Field K] [Field F] [Algebra K F]
    [Fintype F] [FiniteDimensional K F] (H : Set F) [Fintype H]
    (hone : (1:F) ∈ H) (hmul : ∀ x∈H, ∀ y∈H, x*y∈H)
    (hbig : Fintype.card H ^ 2 > Fintype.card F)
    (r:ℕ) (a : Fin r → F) (ha : ∀ i, a i≠0)
    (hr:r≤Module.finrank K F) :
    ∃ b:Fin r → F, LinearIndependent K b ∧ ∀ i, ∃ y∈H, b i=a i*y := by
  obtain ⟨b,hb,hmem⟩ := exists_independent_representatives r
    (fun i => (fun y => a i * y) '' H)
    (fun i => translated_spanning H (large_multiplicative_span H hone hmul hbig) (a i) (ha i)) hr
  exact ⟨b,hb,fun i => by obtain ⟨y,hy,heq⟩ := hmem i; exact ⟨y,hy,heq.symm⟩⟩
#print axioms coset_rainbow

open scoped BigOperators
def circuitVector {V : Type*} [AddCommGroup V] {ι : Type*} [Fintype ι]
    (b : ι → V) : Option ι → V :=
  fun i => i.elim (-(∑ j, b j)) b

theorem circuit_dependence {K V ι : Type*} [Field K] [AddCommGroup V] [Module K V]
    [Fintype ι] (b:ι→V) (hb:LinearIndependent K b) (a:Option ι→K) :
    (∑ i, a i • circuitVector b i) = 0 ↔ ∀ i, a i = a none := by
  classical
  rw [Fintype.sum_option]
  change a none • (-(∑ j,b j)) + (∑ j,a (some j) • b j) = 0 ↔ _
  rw [smul_neg, Finset.smul_sum, add_comm (-(∑ j, a none • b j)),
    ← sub_eq_add_neg, ← Finset.sum_sub_distrib]
  simp_rw [← sub_smul]
  rw [Fintype.linearIndependent_iff] at hb
  constructor
  · intro h i
    cases i with
    | none => rfl
    | some i => exact sub_eq_zero.mp (hb _ h i)
  · intro h
    simp [h]
#print axioms circuit_dependence

theorem extend_two_independent {K V U : Type*} [Field K] [AddCommGroup V]
    [Module K V] [AddCommGroup U] [Module K U] {r:ℕ}
    (b:Fin r→V) (hb:LinearIndependent K b) (q:V→ₗ[K] U)
    (hz:∀ i,q (b i)=0) (x y:V)
    (hxy:LinearIndependent K ![q y,q x]) :
    LinearIndependent K (Fin.cons y (Fin.cons x b)) := by
  classical
  rw [Fintype.linearIndependent_iff] at hb hxy ⊢
  intro a ha
  rw [Fin.sum_univ_succ, Fin.sum_univ_succ] at ha
  simp only [Fin.cons_zero, Fin.cons_succ] at ha
  have hp := congrArg q ha
  simp only [map_add, map_smul, map_zero, map_sum, hz, smul_zero, Finset.sum_const_zero,
    add_zero] at hp
  have hp' : (∑ i:Fin 2, ![a 0,a (Fin.succ 0)] i • ![q y,q x] i)=0 := by
    simpa [Fin.sum_univ_two] using hp
  have h0 : a 0=0 := by simpa using hxy _ hp' 0
  have h1 : a (Fin.succ 0)=0 := by simpa using hxy _ hp' 1
  simp only [h0,h1,zero_smul,zero_add] at ha
  have ht := hb _ ha
  intro i
  refine Fin.cases h0 (fun j => ?_) i
  refine Fin.cases h1 (fun j => ?_) j
  exact ht j
#print axioms extend_two_independent

/-- A complete character transversal times its multiplicative kernel tiles the group. -/
def transversalTiling {G T ι : Type*} [Group G] [Group T] (χ:G→*T)
    (c:ι→G) (hbij:Function.Bijective (χ ∘ c)) : χ.ker × ι ≃ G := by
  classical
  let e := Equiv.ofBijective (χ ∘ c) hbij
  refine { toFun := fun hi => (hi.1:G)*c hi.2
           invFun := fun g => (⟨g*(c (e.symm (χ g)))⁻¹, ?_⟩, e.symm (χ g))
           left_inv := ?_
           right_inv := ?_ }
  · change χ (g * (c (e.symm (χ g)))⁻¹)=1
    rw [map_mul,map_inv]
    have h : χ (c (e.symm (χ g)))=χ g := e.apply_symm_apply _
    rw [h,mul_inv_cancel]
  · rintro ⟨h,i⟩
    have hh : χ (h:G)=1 := h.property
    have hi : e.symm (χ ((h:G)*c i))=i := by
      rw [map_mul,hh,one_mul]
      exact e.symm_apply_apply i
    apply Prod.ext
    · apply Subtype.ext
      change (h:G)*c i*(c (e.symm (χ ((h:G)*c i))))⁻¹=(h:G)
      rw [hi,mul_assoc,mul_inv_cancel,mul_one]
    · exact hi
  · intro g
    change g*(c (e.symm (χ g)))⁻¹*c (e.symm (χ g)) = g
    rw [mul_assoc,inv_mul_cancel,mul_one]
#print axioms transversalTiling
#print axioms circuitVector
end Rainbow
