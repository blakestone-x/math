import PrimeForms.Extension
namespace PrimeForms
open MvPolynomial
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {K : Type*} [Field K] [CharZero K] {n q r : ℕ}

theorem vector_sum_single (x : Fin n→K) : (∑ j : Fin n, x j • (Pi.single j (1:K) : Fin n→K))=x := by
  classical
  funext i
  simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
  rw [Finset.sum_eq_single i]
  · simp
  · intro j hj hji; simp [Ne.symm hji]
  · simp

noncomputable def linearForm (L : (Fin r→K)→ₗ[K](Fin n→K)) (i : Fin n) : Form K r :=
  ∑ j,C (L (Pi.single j 1) i)*X j

theorem linearForm_eval (L : (Fin r→K)→ₗ[K](Fin n→K)) (i : Fin n) (x : Fin r→K) :
    eval x (linearForm L i)=L x i := by
  classical
  have h := congrArg (fun y=>L y i) (vector_sum_single x)
  simp only [map_sum,map_smul,Finset.sum_apply,Pi.smul_apply,smul_eq_mul] at h
  unfold linearForm
  simp only [map_sum,map_mul,eval_C,eval_X]
  rw [←h]
  apply Finset.sum_congr rfl
  intro j hj
  ring

noncomputable def substitute (F : Form K n) (L : (Fin r→K)→ₗ[K](Fin n→K)) : Form K r :=
  aeval (linearForm L) F

theorem substitute_eval (F : Form K n) (L : (Fin r→K)→ₗ[K](Fin n→K)) (x : Fin r→K) :
    eval x (substitute F L)=eval (L x) F := by
  induction F using MvPolynomial.induction_on with
  | C a => simp [substitute]
  | add f g hf hg =>
    simp only [substitute,map_add] at hf hg ⊢
    rw [hf,hg]
  | mul_X f i hf =>
    simp only [substitute,map_mul,aeval_X,eval_X,linearForm_eval] at hf ⊢
    rw [hf]

theorem substitute_homogeneous (F : Form K n) (hF : F.IsHomogeneous q)
    (L : (Fin r→K)→ₗ[K](Fin n→K)) : (substitute F L).IsHomogeneous q := by
  have h1 (i : Fin n) : (linearForm L i).IsHomogeneous 1 := by
    unfold linearForm
    exact IsHomogeneous.sum _ _ _ (fun j hj=>(isHomogeneous_X K j).C_mul _)
  simpa [substitute] using hF.aeval (linearForm L) h1

noncomputable def essentialOrder (F : Form K n) : ℕ := n-Module.finrank K (radical F)

theorem source_reduced_form (F : Form K n) (hF : F.IsHomogeneous q) :
    ∃ G : Form K (essentialOrder F),∃ L : (Fin n→K)→ₗ[K](Fin (essentialOrder F)→K),
      ∃ J : (Fin (essentialOrder F)→K)→ₗ[K](Fin n→K),
      G.IsHomogeneous q ∧ radical G=⊥ ∧ (∀ x,L (J x)=x) ∧
        (∀ x,eval x F=eval (L x) G) := by
  classical
  let R := radical F
  obtain ⟨W,hW⟩ := Submodule.exists_isCompl R
  have hrank := Submodule.finrank_add_eq_of_isCompl hW
  rw [Module.finrank_pi,Fintype.card_fin] at hrank
  have hdim : Module.finrank K W=essentialOrder F := by unfold essentialOrder; change _=n-Module.finrank K R; omega
  let e : (Fin (essentialOrder F)→K)≃ₗ[K] W := LinearEquiv.ofFinrankEq _ _ (by rw [Module.finrank_pi,Fintype.card_fin,hdim])
  let A := R.prodEquivOfIsCompl W hW
  let J := W.subtype.comp e.toLinearMap
  let L := e.symm.toLinearMap.comp ((LinearMap.snd K R W).comp A.symm.toLinearMap)
  let G := substitute F J
  have hJ (x : Fin (essentialOrder F)→K) : J x=(e x : Fin n→K) := rfl
  have hL (x : Fin n→K) : L x=e.symm (A.symm x).2 := rfl
  have hsplit (x : Fin n→K) : x=((A.symm x).1 : Fin n→K)+((A.symm x).2 : Fin n→K) := by
    exact (A.apply_symm_apply x).symm
  have hproj (x : Fin (essentialOrder F)→K) : L (J x)=x := by
    rw [hL,hJ]
    have h0 : A (0,e x)= (e x : Fin n→K) := by change (0:Fin n→K)+(e x : Fin n→K)=_; simp
    rw [←h0,A.symm_apply_apply]
    exact e.symm_apply_apply x
  have hrep (x : Fin n→K) : eval x F=eval (L x) G := by
    change eval x F=eval (L x) (substitute F J)
    rw [substitute_eval,hL,hJ,e.apply_symm_apply]
    have hr : ((A.symm x).1 : Fin n→K)∈radical F := (A.symm x).1.property
    have hh := (source_radical_translation F _).mp hr ((A.symm x).2 : Fin n→K) 1
    have he : (fun i => ((A.symm x).2 : Fin n→K) i+1*((A.symm x).1 : Fin n→K) i)=x := by
      funext i
      have heq := congrFun (hsplit x).symm i
      simpa only [one_mul,Pi.add_apply,add_comm] using heq
    rwa [he] at hh
  have hG : radical G=⊥ := by
    apply le_antisymm _ bot_le
    intro x hx
    rw [Submodule.mem_bot]
    have hJrad : J x∈radical F := by
      apply (source_radical_translation F _).mpr
      intro y t
      have hh := (source_radical_translation G x).mp hx (L y) t
      have he : (fun i=>y i+t*J x i)=y+t • J x := rfl
      rw [he,hrep,hrep,map_add,map_smul,hproj]
      exact hh
    have hJw : J x∈W := by rw [hJ]; exact (e x).property
    have hJ0 : J x=0 := by
      have hm : J x∈R⊓W := ⟨hJrad,hJw⟩
      rw [hW.inf_eq_bot,Submodule.mem_bot] at hm
      exact hm
    have he0 : e x=0 := by
      apply Subtype.ext
      exact (hJ x).symm.trans hJ0
    exact e.injective (he0.trans e.map_zero.symm)
  exact ⟨G,L,J,substitute_homogeneous F hF J,hG,hproj,hrep⟩

theorem source_radical_contains_kernel (F : Form K n) (G : Form K r)
    (L : (Fin n→K)→ₗ[K](Fin r→K)) (hrep : ∀ x,eval x F=eval (L x) G) :
    LinearMap.ker L≤radical F := by
  intro v hv
  apply (source_radical_translation F v).mpr
  intro x t
  have he : (fun i=>x i+t*v i)=x+t • v := rfl
  rw [he,hrep,hrep,map_add,map_smul,LinearMap.mem_ker.mp hv,smul_zero,add_zero]

theorem source_order_lower (F : Form K n) (G : Form K r)
    (L : (Fin n→K)→ₗ[K](Fin r→K)) (hrep : ∀ x,eval x F=eval (L x) G) :
    essentialOrder F≤r := by
  have hker := Submodule.finrank_mono (source_radical_contains_kernel F G L hrep)
  have hdim := LinearMap.finrank_range_add_finrank_ker L
  have hr := Submodule.finrank_le (LinearMap.range L)
  rw [Module.finrank_pi,Fintype.card_fin] at hdim hr
  unfold essentialOrder
  omega

end PrimeForms

#print axioms PrimeForms.vector_sum_single
#print axioms PrimeForms.linearForm_eval
#print axioms PrimeForms.substitute_eval
#print axioms PrimeForms.substitute_homogeneous
#print axioms PrimeForms.source_reduced_form
#print axioms PrimeForms.source_radical_contains_kernel
#print axioms PrimeForms.source_order_lower
