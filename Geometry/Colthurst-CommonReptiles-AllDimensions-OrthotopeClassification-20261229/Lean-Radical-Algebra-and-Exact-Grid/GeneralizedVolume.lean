import RealLines
namespace Orthotope
open scoped BigOperators
variable {J : Type*} [Fintype J]

theorem multiset_scaled_line_invariant (L : (J→ℚ)→ₗ[ℚ] ℝ) (M : Multiset (J→ℚ))
    (hL : ∀ v∈M,L v≠0) (r : ℝˣ) (f : (J→ℚ)→(J→ℚ))
    (hscale : ∀ v∈M,L (f v)=(r:ℝ)*L v)
    (k : ℚ) (hk : k≠0)
    (H : ∀ z : J→ℚ,(M.map (fun v=>∑ j,v j*z j)).prod =
      k*((M.map f).map (fun v=>∑ j,v j*z j)).prod) :
    (M.map (vectorLine L)).map (fun x=>lineClass r*x)=M.map (vectorLine L) := by
  have hM : ∀ v∈M,∃ j,v j≠0 := by
    intro v hv
    by_contra! he
    have hz:v=0 := funext he
    exact hL v hv (by rw [hz,L.map_zero])
  have hN : ∀ v∈M.map f,∃ j,v j≠0 := by
    intro w hw
    obtain ⟨v,hv,rfl⟩:=Multiset.mem_map.mp hw
    by_contra! he
    have hz:f v=0 := funext he
    have h:=hscale v hv
    rw [hz,L.map_zero] at h
    exact (mul_ne_zero r.ne_zero (hL v hv)) h.symm
  have hclasses:=evaluated_product_lineClasses L M (M.map f) hM hN k hk H
  rw [Multiset.map_map] at hclasses ⊢
  rw [hclasses]
  apply Multiset.map_congr rfl
  intro v hv
  change lineClass r * vectorLine L v=vectorLine L (f v)
  exact (vectorLine_scaled L r v (f v) (hL v hv) (hscale v hv)).symm

theorem count_invariant_of_map_eq {G : Type*} [Group G] [DecidableEq G] (M : Multiset G) (r : G)
    (H : M.map (fun x=>r*x)=M) : ∀ x,M.count (r*x)=M.count x := by
  intro x
  have hinj : Function.Injective (fun x:G=>r*x):=fun a b h=>mul_left_cancel h
  have he:=Multiset.count_map_eq_count' (fun x:G=>r*x) M hinj x
  rw [H] at he
  exact he

theorem generator_closure_invariant {G : Type*} [Group G] [DecidableEq G] (M : Multiset G) (S : Set G)
    (H : ∀ r∈S,∀ x,M.count (r*x)=M.count x) :
    Invariant (Subgroup.closure S) M := by
  intro h
  obtain ⟨r,hr⟩:=h
  change ∀ x,M.count (r*x)=M.count x
  induction hr using Subgroup.closure_induction with
  | mem r hr => exact H r hr
  | one => intro x; simp
  | mul a b _ _ ha hb =>
    intro x
    rw [mul_assoc,ha,hb]
  | inv b _ hb =>
    intro x
    have he:=hb (b⁻¹*x)
    rw [mul_inv_cancel_left] at he
    exact he.symm

theorem generalized_volume_radical_divides (L : (J→ℚ)→ₗ[ℚ] ℝ) (M : Multiset (J→ℚ)) (hM : M≠0)
    (hL : ∀ v∈M,L v≠0) (S : Set ℝˣ)
    (H : ∀ r∈S,∃ f : (J→ℚ)→(J→ℚ), (∀ v∈M,L (f v)=(r:ℝ)*L v) ∧
      ∃ k : ℚ,k≠0 ∧ ∀ z : J→ℚ,(M.map (fun v=>∑ j,v j*z j)).prod =
        k*((M.map f).map (fun v=>∑ j,v j*z j)).prod) :
    Finite (Subgroup.closure (lineClass '' S)) ∧ Nat.card (Subgroup.closure (lineClass '' S)) ∣ M.card := by
  classical
  let N:=M.map (vectorLine L)
  have hN : N≠0 := by
    intro he
    have hc := congrArg Multiset.card he
    change (M.map (vectorLine L)).card=0 at hc
    rw [Multiset.card_map,Multiset.card_eq_zero] at hc
    exact hM hc
  have hinv : Invariant (Subgroup.closure (lineClass '' S)) N := by
    apply generator_closure_invariant
    intro r hr
    obtain ⟨u,hu,rfl⟩:=hr
    obtain ⟨f,hf,k,hk,hvol⟩:=H u hu
    apply count_invariant_of_map_eq
    exact multiset_scaled_line_invariant L M hL u f hf k hk hvol
  have hh:=invariant_group_dvd (Subgroup.closure (lineClass '' S)) N hN hinv
  simpa [N] using hh

end Orthotope
#print axioms Orthotope.multiset_scaled_line_invariant
#print axioms Orthotope.count_invariant_of_map_eq
#print axioms Orthotope.generator_closure_invariant
#print axioms Orthotope.generalized_volume_radical_divides
