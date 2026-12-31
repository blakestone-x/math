import CosetDensity
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Algebra.Algebra.ZMod
import Mathlib.Tactic
namespace GaussBounds
open scoped BigOperators
open Finset
variable {F : Type*} [Field F] [Fintype F]
variable (p m l : ℕ) [Fact p.Prime]
abbrev PSpace := Fin m → ZMod p
abbrev QSpace := Fin l → ZMod p

variable (π : F →+ QSpace p l)
variable (embed : PSpace p m →+ F) (ρ : F →+ PSpace p m)
variable (hker : ∀ x : F, π x = 0 ↔ ∃ u : PSpace p m, embed u = x)
variable (hret : ∀ u : PSpace p m, ρ (embed u) = u)

include hret in
omit [Fintype F] in
theorem embed_injective : Function.Injective embed := by
  intro x y h
  exact (hret x).symm.trans ((congrArg ρ h).trans (hret y))

include hker in
omit [Fintype F] in
theorem embed_kernel (u : PSpace p m) : π (embed u) = 0 :=
  (hker _).mpr ⟨u,rfl⟩

include hker hret in
noncomputable def kernelEquiv : PSpace p m ≃ π.ker := by
  classical
  refine Equiv.ofBijective (fun u => (⟨embed u,embed_kernel p m l π embed hker u⟩ : π.ker)) ?_
  constructor
  · intro u v h
    exact embed_injective p m embed ρ hret (congrArg Subtype.val h)
  · intro x
    obtain ⟨u,hu⟩ := (hker (x:F)).mp x.2
    exact ⟨u,Subtype.ext hu⟩

include hret in
noncomputable def liftEmb (a : F) : PSpace p m ↪ F :=
  ⟨fun u => a + embed u, fun _ _ h =>
    embed_injective p m embed ρ hret (add_left_cancel h)⟩

noncomputable def sectionSet (χ : MulChar F ℂ) (c a : F) : Finset (PSpace p m) := by
  classical
  exact Finset.univ.filter (fun u => a + embed u ∈ cosetFiber χ c π (π a))

include hker in
theorem section_image (χ : MulChar F ℂ) (c a : F) :
    (sectionSet p m l π embed χ c a).map (liftEmb p m embed ρ hret a) =
      cosetFiber χ c π (π a) := by
  classical
  ext x
  constructor
  · intro hx
    obtain ⟨u,hu,rfl⟩ := Finset.mem_map.mp hx
    exact (Finset.mem_filter.mp hu).2
  · intro hx
    have hp : π x = π a := (Finset.mem_filter.mp (Finset.mem_filter.mp hx).1).2
    have hh : π (x-a) = 0 := by simp [map_sub,hp]
    obtain ⟨u,hu⟩ := (hker (x-a)).mp hh
    have he : a + embed u = x := by rw [hu]; abel
    exact Finset.mem_map.mpr ⟨u, Finset.mem_filter.mpr ⟨Finset.mem_univ _,by rwa [he]⟩, he⟩

include hker hret in
theorem section_card (χ : MulChar F ℂ) (c a : F) :
    (sectionSet p m l π embed χ c a).card = (cosetFiber χ c π (π a)).card := by
  rw [←section_image p m l π embed ρ hker hret χ c a,Finset.card_map]

noncomputable def extensionChar (t : PSpace p m) : AddChar F ℂ where
  toFun x := FourierTriple.charVector p m t (ρ x)
  map_zero_eq_one' := by simp [FourierTriple.charVector,FourierTriple.dotProd,FourierTriple.char1_zero]
  map_add_eq_mul' x y := by
    simp [FourierTriple.charVector,FourierTriple.dotProd_add_right,FourierTriple.char1_add]

include hret in
omit [Fintype F] in
theorem extension_at_embed (t u : PSpace p m) :
    extensionChar p m ρ t (embed u) = FourierTriple.charVector p m t u := by
  change FourierTriple.charVector p m t (ρ (embed u)) = _
  rw [hret u]

include hker hret in
omit [Fintype F] in
theorem extension_nontrivial_kernel (t : PSpace p m) (ht : t ≠ 0) :
    ∃ x : F, π x = 0 ∧ extensionChar p m ρ t x ≠ 1 := by
  classical
  have hn : ∃ j : Fin m, t j ≠ 0 := by
    by_contra! h
    apply ht
    funext j
    exact h j
  obtain ⟨j,hj⟩ := hn
  let u : PSpace p m := Pi.single j 1
  refine ⟨embed u, embed_kernel p m l π embed hker u,?_⟩
  rw [extension_at_embed p m embed ρ hret,FourierTriple.charVector]
  have hd : FourierTriple.dotProd p m t u = t j := by
    unfold FourierTriple.dotProd
    rw [Finset.sum_eq_single j]
    · simp [u]
    · intro i hi hij
      simp [u,Pi.single_eq_of_ne hij]
    · simp
  rw [hd]
  intro he
  exact hj ((FourierTriple.char1_eq_one p _).mp he)

include hker hret in
theorem section_fourier (χ : MulChar F ℂ) (c a : F) (t : PSpace p m) :
    cosetWeight χ c π (π a) (extensionChar p m ρ t) =
      extensionChar p m ρ t a *
        FourierTriple.hat (FourierTriple.primeDual p m) (sectionSet p m l π embed χ c a) t := by
  classical
  rw [cosetWeight_eq_sum, ←section_image p m l π embed ρ hker hret χ c a, Finset.sum_map]
  unfold FourierTriple.hat
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro u hu
  change extensionChar p m ρ t (a + embed u) =
    extensionChar p m ρ t a * FourierTriple.charVector p m t u
  rw [AddChar.map_add_eq_mul,extension_at_embed p m embed ρ hret]

include hker hret in
include hker hret in
theorem section_fourier_bound
    (χ : MulChar F ℂ) (k : ℕ) (hk : 0 < k) (hχ : χ^k=1)
    (c : F) (hc : c ≠ 0) (a : F) (t : PSpace p m) (ht : t ≠ 0) :
    ‖FourierTriple.hat (FourierTriple.primeDual p m) (sectionSet p m l π embed χ c a) t‖ ≤
      Real.sqrt (Fintype.card F) := by
  have h := coset_fourier_bound (FourierTriple.primeDual p l) χ k hk hχ c hc π (π a)
    (extensionChar p m ρ t) (extension_nontrivial_kernel p m l π embed ρ hker hret t ht)
  rw [section_fourier p m l π embed ρ hker hret χ c a t,norm_mul,
    AddChar.norm_apply,one_mul] at h
  exact h

include hker hret in
theorem section_dense
    (χ : MulChar F ℂ) (k : ℕ) (hk : 0 < k) (hχ : χ^k=1)
    (horder : ∀ j : Fin k, (j:ℕ) ≠ 0 → χ^(j:ℕ) ≠ 1)
    (c : F) (hc : c ≠ 0) (a : F) (ha : π a ≠ 0)
    (hsurj : Function.Surjective π)
    (hsize : Real.sqrt (Fintype.card F) < (Fintype.card (PSpace p m):ℝ)/(2*(k:ℝ))) :
    (Fintype.card (PSpace p m):ℝ)/(2*(k:ℝ)) <
      ((sectionSet p m l π embed χ c a).card:ℝ) := by
  have hcard := Fintype.card_congr (kernelEquiv p m l π embed ρ hker hret)
  rw [hcard] at hsize ⊢
  rw [section_card p m l π embed ρ hker hret]
  exact coset_dense_threshold (FourierTriple.primeDual p l) χ k hk hχ horder c hc π hsurj
    (π a) ha hsize

include hker hret in
/-- Exact triple-completion in prescribed nonzero additive quotient fibers.
    The splitting is explicit input; all character, density, and Fourier
    estimates are discharged. This is the algebraic core of the high-rank
    projective construction. -/
theorem triple_coset_completion
    (χ : MulChar F ℂ) (k : ℕ) (hk : 0 < k) (hχ : χ^k=1)
    (horder : ∀ j : Fin k, (j:ℕ) ≠ 0 → χ^(j:ℕ) ≠ 1)
    (c₁ c₂ c₃ : F) (hc₁ : c₁ ≠ 0) (hc₂ : c₂ ≠ 0) (hc₃ : c₃ ≠ 0)
    (a₁ a₂ a₃ : F) (ha₁ : π a₁ ≠ 0) (ha₂ : π a₂ ≠ 0) (ha₃ : π a₃ ≠ 0)
    (ha : a₁+a₂+a₃=0)
    (hsurj : Function.Surjective π)
    (hthreshold : Real.sqrt (Fintype.card F) * (Fintype.card (PSpace p m):ℝ) <
      ((Fintype.card (PSpace p m):ℝ)/(2*(k:ℝ)))^2)
    (x : PSpace p m) :
    ∃ x₁ ∈ cosetFiber χ c₁ π (π a₁),
      ∃ x₂ ∈ cosetFiber χ c₂ π (π a₂),
        ∃ x₃ ∈ cosetFiber χ c₃ π (π a₃), x₁+x₂+x₃=embed x := by
  classical
  let r : ℝ := (Fintype.card (PSpace p m):ℝ)/(2*(k:ℝ))
  let δ : ℝ := Real.sqrt (Fintype.card F)
  have hr : 0 < r := by positivity
  have hδ : 0 ≤ δ := by positivity
  have hrL : r ≤ (Fintype.card (PSpace p m):ℝ) := by
    unfold r
    apply div_le_self (by positivity)
    have hk' : (1:ℝ) ≤ k := by exact_mod_cast hk
    linarith
  have hsize : δ < r := by
    by_contra! hh
    exact (not_lt_of_ge (show r^2 ≤ δ * (Fintype.card (PSpace p m):ℝ) from
      by rw [pow_two]; exact mul_le_mul hh hrL hr.le hδ)) hthreshold
  let A := sectionSet p m l π embed χ c₁ a₁
  let B := sectionSet p m l π embed χ c₂ a₂
  let C := sectionSet p m l π embed χ c₃ a₃
  have hA := section_dense p m l π embed ρ hker hret χ k hk hχ horder c₁ hc₁ a₁ ha₁ hsurj hsize
  have hB := section_dense p m l π embed ρ hker hret χ k hk hχ horder c₂ hc₂ a₂ ha₂ hsurj hsize
  have hC := section_dense p m l π embed ρ hker hret χ k hk hχ horder c₃ hc₃ a₃ ha₃ hsurj hsize
  have hF : ∀ t : PSpace p m, t ≠ 0 → ‖FourierTriple.hat (FourierTriple.primeDual p m) C t‖ ≤ δ :=
    fun t ht => section_fourier_bound p m l π embed ρ hker hret χ k hk hχ c₃ hc₃ a₃ t ht
  obtain ⟨u,hu,v,hv,w,hw,he⟩ :=
    FourierTriple.prime_dense_triple_cover p m A B C δ r hδ hr hA.le hB.le hC.le hF hthreshold x
  refine ⟨a₁+embed u,(Finset.mem_filter.mp hu).2,
    a₂+embed v,(Finset.mem_filter.mp hv).2,
    a₃+embed w,(Finset.mem_filter.mp hw).2,?_⟩
  have hh := congrArg embed he
  simp only [map_add] at hh
  calc
    _ = (a₁+a₂+a₃)+(embed u+embed v+embed w) := by abel
    _ = _ := by rw [ha,hh,zero_add]


section Split
variable {p : ℕ} [Fact p.Prime] [Module (ZMod p) F]

/-- Every finite prime-field subspace has the split additive coordinates
required by the triple-completion theorem, with no arbitrary splitting axiom. -/
theorem exists_prime_split (W : Submodule (ZMod p) F) :
    ∃ (π : F →+ (Fin (Module.finrank (ZMod p) (F ⧸ W)) → ZMod p))
      (embed : (Fin (Module.finrank (ZMod p) W) → ZMod p) →+ F)
      (ρ : F →+ (Fin (Module.finrank (ZMod p) W) → ZMod p)),
      Function.Surjective π ∧
      (∀ x : F, π x = 0 ↔ ∃ u, embed u = x) ∧
      (∀ u, ρ (embed u) = u) := by
  classical
  letI : Module.Finite (ZMod p) W := Module.Finite.of_finite
  letI : Module.Finite (ZMod p) (F ⧸ W) := Module.Finite.of_finite
  let eW := (Module.finBasis (ZMod p) W).equivFun
  let eQ := (Module.finBasis (ZMod p) (F ⧸ W)).equivFun
  obtain ⟨g,hg⟩ := W.subtype.exists_leftInverse_of_injective W.ker_subtype
  let π' := eQ.toLinearMap.comp W.mkQ
  let embed' := W.subtype.comp eW.symm.toLinearMap
  let ρ' := eW.toLinearMap.comp g
  refine ⟨π'.toAddMonoidHom,embed'.toAddMonoidHom,ρ'.toAddMonoidHom,
    eQ.surjective.comp W.mkQ_surjective,?_,?_⟩
  · intro x
    have hx : W.mkQ x = 0 ↔ x ∈ W := by
      rw [←LinearMap.mem_ker,W.ker_mkQ]
    constructor
    · intro h
      have hn : eQ (W.mkQ x) = 0 := h
      have hq : W.mkQ x = 0 := eQ.injective (hn.trans eQ.map_zero.symm)
      refine ⟨eW ⟨x,hx.mp hq⟩, ?_⟩
      change ((eW.symm (eW ⟨x,hx.mp hq⟩)) : F) = x
      simp
    · rintro ⟨u,rfl⟩
      change eQ (W.mkQ (eW.symm u : F)) = 0
      have hm : W.mkQ (eW.symm u : F) = 0 := by
        rw [←LinearMap.mem_ker,W.ker_mkQ]
        exact (eW.symm u).2
      rw [hm,eQ.map_zero]
  · intro u
    change eW (g (W.subtype (eW.symm u))) = u
    have hge := LinearMap.congr_fun hg (eW.symm u)
    rw [LinearMap.comp_apply,LinearMap.id_apply] at hge
    rw [hge,eW.apply_symm_apply]
end Split

/-- Existence of exact-order complex multiplicative character for every
divisor of the nonzero field population. Built directly from cyclicity
and a primitive complex root of unity. -/
theorem exists_mulChar_exact (k : ℕ) (hk : 0 < k) (hd : k ∣ Fintype.card F - 1) :
    ∃ χ : MulChar F ℂ, χ^k=1 ∧ ∀ j : Fin k, (j:ℕ) ≠ 0 → χ^(j:ℕ) ≠ 1 := by
  classical
  let ζ : ℂ := Complex.exp (2*Real.pi*Complex.I/k)
  have hζ : IsPrimitiveRoot ζ k := Complex.isPrimitiveRoot_exp k hk.ne'
  let u : ℂˣ := (hζ.isUnit hk.ne').unit
  have hu : (u:ℂ)=ζ := (hζ.isUnit hk.ne').unit_spec
  have hup : u^k=1 := by
    apply Units.ext
    push_cast
    rw [hu,hζ.pow_eq_one]
  obtain ⟨g : Fˣ,hg⟩ := IsCyclic.exists_generator (α := Fˣ)
  have hgcard : orderOf g = Fintype.card Fˣ := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hg,Nat.card_eq_fintype_card]
  have hd' : orderOf u ∣ orderOf g := by
    rw [hgcard,Fintype.card_units]
    exact (orderOf_dvd_of_pow_eq_one hup).trans hd
  let φ := monoidHomOfForallMemZpowers hg hd'
  let χ := MulChar.ofUnitHom φ
  have hval : χ (g:F) = ζ := by
    change MulChar.ofUnitHom φ (g:F) = ζ
    rw [MulChar.ofUnitHom_eq,MulChar.equivToUnitHom_symm_coe]
    change ((monoidHomOfForallMemZpowers hg hd') g:ℂ)=ζ
    rw [monoidHomOfForallMemZpowers_apply_gen,hu]
  have hg0 : (g:F) ≠ 0 := isUnit_iff_ne_zero.mp g.isUnit
  have hpower : χ^k=1 := by
    apply MulChar.equivToUnitHom.injective
    rw [MonoidHom.eq_iff_eq_on_generator hg]
    apply Units.ext
    rw [MulChar.coe_equivToUnitHom,MulChar.coe_equivToUnitHom,
      mulChar_power_at_unit χ hg0,MulChar.one_apply_coe,hval,hζ.pow_eq_one]
  refine ⟨χ,hpower,?_⟩
  intro j hj hh
  have hh' := congrArg (fun ξ : MulChar F ℂ => ξ (g:F)) hh
  simp only [mulChar_power_at_unit χ hg0, MulChar.one_apply_coe, hval] at hh'
  have hdj := (hζ.pow_eq_one_iff_dvd j).mp hh'
  exact hj (Nat.eq_zero_of_dvd_of_lt hdj j.isLt)

end GaussBounds

#print axioms GaussBounds.PSpace
#print axioms GaussBounds.QSpace
#print axioms GaussBounds.embed_injective
#print axioms GaussBounds.embed_kernel
#print axioms GaussBounds.kernelEquiv
#print axioms GaussBounds.liftEmb
#print axioms GaussBounds.sectionSet
#print axioms GaussBounds.section_image
#print axioms GaussBounds.section_card
#print axioms GaussBounds.extensionChar
#print axioms GaussBounds.extension_at_embed
#print axioms GaussBounds.extension_nontrivial_kernel
#print axioms GaussBounds.section_fourier
#print axioms GaussBounds.section_fourier_bound
#print axioms GaussBounds.section_dense
#print axioms GaussBounds.triple_coset_completion
#print axioms GaussBounds.exists_prime_split
#print axioms GaussBounds.exists_mulChar_exact
