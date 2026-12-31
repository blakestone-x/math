import PrimeForms.Order
namespace PrimeForms
open MvPolynomial
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {K E : Type*} [Field K] [CharZero K] [Field E] [CharZero E] {n r s q : ℕ}

noncomputable def extendLinear (f : K→+*E) (L : (Fin n→K)→ₗ[K](Fin r→K)) :
    (Fin n→E)→ₗ[E](Fin r→E) :=
  (Pi.basisFun E (Fin n)).constr E fun i j=>f (L (Pi.single i 1) j)

theorem extendLinear_single (f : K→+*E) (L : (Fin n→K)→ₗ[K](Fin r→K)) (i : Fin n) :
    extendLinear f L (Pi.single i 1)=fun j=>f (L (Pi.single i 1) j) := by
  unfold extendLinear
  simp

theorem extendLinear_on_map (f : K→+*E) (L : (Fin n→K)→ₗ[K](Fin r→K)) (x : Fin n→K) :
    extendLinear f L (fun i=>f (x i))=fun j=>f (L x j) := by
  classical
  have hx : (fun i=>f (x i))=∑ i : Fin n, f (x i) • (Pi.single i 1 : Fin n→E) :=
    (vector_sum_single (fun i=>f (x i))).symm
  rw [hx,map_sum]
  simp only [map_smul,extendLinear_single]
  have hk : L x=∑ i : Fin n, x i • L (Pi.single i 1) := by
    calc
      L x = L (∑ i : Fin n, x i • (Pi.single i 1 : Fin n→K)) := congrArg L (vector_sum_single x).symm
      _ = _ := by simp only [map_sum,map_smul]
  funext j
  rw [hk]
  simp [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,map_sum,map_mul]

theorem extendLinear_left_inverse (f : K→+*E) (L : (Fin n→K)→ₗ[K](Fin r→K))
    (J : (Fin r→K)→ₗ[K](Fin n→K)) (h : ∀ x,L (J x)=x) :
    ∀ x,extendLinear f L (extendLinear f J x)=x := by
  have hh : (extendLinear f L).comp (extendLinear f J)=LinearMap.id := by
    apply (Pi.basisFun E (Fin r)).ext
    intro i
    change extendLinear f L (extendLinear f J (Pi.basisFun E (Fin r) i))=Pi.basisFun E (Fin r) i
    rw [Pi.basisFun_apply,extendLinear_single,extendLinear_on_map,h]
    funext j
    by_cases hji : j=i <;> simp [Pi.single_apply,hji]
  intro x
  exact congrArg (fun l : (Fin r→E)→ₗ[E](Fin r→E)=>l x) hh

theorem map_linearForm (f : K→+*E) (L : (Fin r→K)→ₗ[K](Fin n→K)) (i : Fin n) :
    map f (linearForm L i)=linearForm (extendLinear f L) i := by
  simp [linearForm,extendLinear_single]

theorem map_substitute (f : K→+*E) (F : Form K n) (L : (Fin r→K)→ₗ[K](Fin n→K)) :
    map f (substitute F L)=substitute (map f F) (extendLinear f L) := by
  induction F using MvPolynomial.induction_on with
  | C a => simp [substitute]
  | add F G hF hG => simpa only [substitute,map_add] using congrArg₂ (·+·) hF hG
  | mul_X F i hF =>
    simp only [substitute,map_mul,aeval_X,map_X] at hF ⊢
    rw [hF,map_linearForm]

theorem source_radical_eq_kernel (F : Form K n) (G : Form K r)
    (L : (Fin n→K)→ₗ[K](Fin r→K)) (hL : Function.Surjective L)
    (hrep : ∀ x,eval x F=eval (L x) G) (hG : radical G=⊥) :
    radical F=LinearMap.ker L := by
  apply le_antisymm _ (source_radical_contains_kernel F G L hrep)
  intro v hv
  have hh : L v∈radical G := by
    apply (source_radical_translation G (L v)).mpr
    intro y t
    obtain ⟨x,hx⟩ := hL y
    have h := (source_radical_translation F v).mp hv x t
    rw [hrep,hrep] at h
    change eval (L (x+t • v)) G=eval (L x) G at h
    rwa [map_add,map_smul,hx] at h
  rw [hG,Submodule.mem_bot] at hh
  exact LinearMap.mem_ker.mpr hh

theorem source_order_exact (F : Form K n) (G : Form K r)
    (L : (Fin n→K)→ₗ[K](Fin r→K)) (hL : Function.Surjective L)
    (hrep : ∀ x,eval x F=eval (L x) G) (hG : radical G=⊥) :
    essentialOrder F=r := by
  have hh := LinearMap.finrank_range_add_finrank_ker L
  rw [LinearMap.range_eq_top.mpr hL,finrank_top,Module.finrank_pi,Fintype.card_fin,
    Module.finrank_pi,Fintype.card_fin] at hh
  unfold essentialOrder
  rw [source_radical_eq_kernel F G L hL hrep hG]
  omega

theorem source_order_scalar_extension (F : Form K n) (hF : F.IsHomogeneous q) (f : K→+*E) :
    essentialOrder (map f F)=essentialOrder F := by
  obtain ⟨G,L,J,hG,hR,hJ,hrep⟩ := source_reduced_form F hF
  have he : F=substitute G L := by
    by_contra h
    obtain ⟨x,hx,hz⟩ := source_nonzero_on_grid (F-substitute G L) (sub_ne_zero.mpr h) Set.univ Set.infinite_univ
    apply hz
    rw [map_sub,substitute_eval,hrep,sub_self]
  have hrep' (x : Fin n→E) : eval x (map f F)=eval (extendLinear f L x) (map f G) := by
    conv_lhs => rw [he,map_substitute,substitute_eval]
  exact source_order_exact _ _ _ (fun x=>⟨extendLinear f J x,extendLinear_left_inverse f L J hJ x⟩)
    hrep' (source_full_radical_scalar_extension G f hR)

theorem source_global_from_isotropy {p : ℕ} [Fact (Nat.Prime p)] (hq : Nat.Prime q)
    (F : Form (Padic p) n) (hF : F.IsHomogeneous q)
    (isotropy : ∀ G : Form (Padic p) (essentialOrder F),G.IsHomogeneous q →
      ∃ y,y≠0 ∧ eval y G=0) :
    ∀ z,Ratio F (PadicInt.subring p) z := by
  obtain ⟨G,L,J,hG,hR,hJ,hrep⟩ := source_reduced_form F hF
  obtain ⟨y,hy0,hy⟩ := isotropy G hG
  have hn : y∉radical G := by rwa [hR,Submodule.mem_bot]
  obtain ⟨v,hv,hvR⟩ := source_nonradical_lift F G L (fun x=>⟨J x,hJ x⟩) hrep y hy hn
  exact source_local_padic_surjectivity p hq F hF v hv hvR

end PrimeForms

#print axioms PrimeForms.extendLinear_single
#print axioms PrimeForms.extendLinear_on_map
#print axioms PrimeForms.extendLinear_left_inverse
#print axioms PrimeForms.map_linearForm
#print axioms PrimeForms.map_substitute
#print axioms PrimeForms.source_radical_eq_kernel
#print axioms PrimeForms.source_order_exact
#print axioms PrimeForms.source_order_scalar_extension
#print axioms PrimeForms.source_global_from_isotropy
