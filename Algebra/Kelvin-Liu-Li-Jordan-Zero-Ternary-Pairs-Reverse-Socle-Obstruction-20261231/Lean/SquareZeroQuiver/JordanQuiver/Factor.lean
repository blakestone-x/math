import JordanQuiver.Algebra
namespace JordanQuiver
noncomputable section
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {K V E : Type*} [Field K] {src dst : E→V}
local notation "R" => Q K src dst
abbrev Lin (K : Type*) [Field K] (A : Type*) [AddCommGroup A] [Module K A] := A→ₗ[K]A

def jord (x y : R) : R := x*y+y*x

def Jmap : R→ₗ[K]R→ₗ[K]R := LinearMap.mk₂ K jord
  (by intro x y z; unfold jord; rw [add_mul,mul_add]; abel)
  (by intro c x y; simp [jord,smul_add])
  (by intro x y z; unfold jord; rw [mul_add,add_mul]; abel)
  (by intro c x y; simp [jord,smul_add])

def Bmap (δ τ : Lin K R) : R→ₗ[K]R→ₗ[K]R := LinearMap.mk₂ K
  (fun x y => jord (δ x) y+jord x (τ y))
  (by intro x y z; simp [jord,add_mul,mul_add]; abel)
  (by intro c x y; simp [jord,smul_add])
  (by intro x y z; simp [jord,add_mul,mul_add]; abel)
  (by intro c x y; simp [jord,smul_add])

@[simp] theorem Jmap_apply (x y : R) : Jmap x y=jord x y := rfl
@[simp] theorem Bmap_apply (δ τ : Lin K R) (x y : R) : Bmap δ τ x y=jord (δ x) y+jord x (τ y) := rfl

def JZero (δ τ : Lin K R) : Prop := ∀ x y : R, jord x y=0 → Bmap δ τ x y=0

def gamma (δ τ : Lin K R) : Lin K R := (2:K)⁻¹ • (Bmap δ τ).flip 1

theorem gamma_apply (δ τ : Lin K R) (x : R) : gamma δ τ x=(2:K)⁻¹ • Bmap δ τ x 1 := rfl

theorem two_cancel (h2 : (2:K)≠0) (x y : R) : (2:K) • x=(2:K) • y → x=y := by
  intro h
  have hh := congrArg (fun a : R => (2:K)⁻¹ • a) h
  simpa [smul_smul,h2] using hh

theorem half_two (h2 : (2:K)≠0) (x : R) : (2:K)⁻¹ • (x+x)=x := by
  rw [← two_smul K,smul_smul,inv_mul_cancel₀ h2,one_smul]

variable [DecidableEq V] [DecidableEq E] [Fintype V] [Fintype E]

theorem linear_eq_basis {M : Type*} [AddCommMonoid M] [Module K M]
    (f g : R→ₗ[K]M) (hD : ∀ v,f (idemp v)=g (idemp v)) (hA : ∀ e,f (arrow e)=g (arrow e)) :
    f=g := by
  ext x
  rw [basis_expansion x]; simp [map_sum,hD,hA]

theorem bilinear_eq_basis (B C : R→ₗ[K]R→ₗ[K]R)
    (hDD : ∀ v w : V,B (idemp v) (idemp w)=C (idemp v) (idemp w))
    (hDA : ∀ (v:V) (e:E),B (idemp v) (arrow e)=C (idemp v) (arrow e))
    (hAD : ∀ (e:E) (v:V),B (arrow e) (idemp v)=C (arrow e) (idemp v))
    (hAA : ∀ e f : E,B (arrow e) (arrow f)=C (arrow e) (arrow f)) : B=C := by
  apply linear_eq_basis B C
  · intro v; exact linear_eq_basis _ _ (hDD v) (hDA v)
  · intro e; exact linear_eq_basis _ _ (hAD e) (hAA e)

theorem jord_idemp (v w : V) : jord (idemp v:R) (idemp w) =
    if v=w then (2:K) • idemp v else 0 := by
  by_cases h:v=w
  · subst w; simp [jord,idemp_mul,two_smul]
  · simp [jord,idemp_mul,h,Ne.symm h]

theorem jord_arrow (hl : ∀ e,src e≠dst e) (v : V) (e : E) :
    jord (idemp v:R) (arrow e)=if v=src e ∨ v=dst e then arrow e else 0 := by
  have hne := hl e
  by_cases h1:v=src e <;> by_cases h2:v=dst e <;> simp_all [jord,idemp_arrow,arrow_idemp,eq_comm]

theorem jord_comm (x y : R) : jord x y=jord y x := by unfold jord; abel

theorem jord_two_arrow (e f : E) : jord (arrow e:R) (arrow f)=0 := by simp [jord,arrow_mul]

def factorB (δ τ : Lin K R) : R→ₗ[K]R→ₗ[K]R := LinearMap.mk₂ K
  (fun x y => gamma δ τ (jord x y))
  (by intro x y z; simp [jord,add_mul,mul_add]; abel)
  (by intro c x y; simp [jord,smul_add])
  (by intro x y z; simp [jord,add_mul,mul_add]; abel)
  (by intro c x y; simp [jord,smul_add])
@[simp] theorem factorB_apply (δ τ : Lin K R) (x y : R) : factorB δ τ x y=gamma δ τ (jord x y) := rfl

theorem Bsum_right (δ τ : Lin K R) (x : R) :
    Bmap δ τ x 1=∑ v:V,Bmap δ τ x (idemp v) := by
  rw [one_expansion (K:=K) (src:=src) (dst:=dst),map_sum]

theorem Bsum_idemp (δ τ : Lin K R) (hz : JZero δ τ) (v : V) :
    Bmap δ τ (idemp v) 1=Bmap δ τ (idemp v) (idemp v) := by
  rw [Bsum_right]
  have h : ∀ w:V,w≠v→Bmap δ τ (idemp v) (idemp w)=0 := by
    intro w hn; apply hz; simp [jord_idemp,Ne.symm hn]
  exact Finset.sum_eq_single v (by intro w _ hw; exact h w hw) (by simp)

theorem B_incident (δ τ : Lin K R) (hz : JZero δ τ) (hl : ∀ e,src e≠dst e) (e : E) :
    Bmap δ τ (idemp (src e)) (arrow e)=Bmap δ τ (idemp (dst e)) (arrow e) ∧
    Bmap δ τ (arrow e) (idemp (src e))=Bmap δ τ (arrow e) (idemp (dst e)) ∧
    Bmap δ τ (idemp (src e)) (arrow e)=Bmap δ τ (arrow e) (idemp (dst e)) := by
  let p : R := idemp (src e)
  let q : R := idemp (dst e)
  let f : R := arrow e
  have hpf : jord p f=f := by simp [p,f,jord_arrow hl]
  have hqf : jord q f=f := by simp [q,f,jord_arrow hl]
  have hfp : jord f p=f := by rw [jord_comm,hpf]
  have hfq : jord f q=f := by rw [jord_comm,hqf]
  have hpq : jord p q=0 := by simp [p,q,jord_idemp,hl]
  have hff : jord f f=0 := by simp [f,jord_two_arrow]
  have h1 : jord (p-q) f=0 := by simp [jord,sub_mul,mul_sub,p,q,f,idemp_arrow,arrow_idemp,hl,Ne.symm (hl e)]
  have h2 : jord f (p-q)=0 := by rw [jord_comm,h1]
  have h3 : jord (p+f) (q-f)=0 := by
    change Jmap (p+f) (q-f)=0
    rw [map_add,LinearMap.add_apply,map_sub,map_sub]
    simp only [Jmap_apply,hpq,hpf,hfq,hff]
    abel
  have hB1 := hz _ _ h1
  have hB2 := hz _ _ h2
  have hB3 := hz _ _ h3
  have hBpq := hz _ _ hpq
  have hBff := hz _ _ hff
  rw [map_sub,LinearMap.sub_apply] at hB1
  rw [map_sub] at hB2
  rw [map_add,LinearMap.add_apply,map_sub,map_sub,hBpq,hBff] at hB3
  refine ⟨sub_eq_zero.mp hB1,sub_eq_zero.mp hB2,?_⟩
  exact (sub_eq_zero.mp (show Bmap δ τ f q-Bmap δ τ p f=0 by abel_nf at hB3 ⊢; exact hB3)).symm

theorem Bsum_arrow (δ τ : Lin K R) (hz : JZero δ τ) (hl : ∀ e,src e≠dst e) (e : E) :
    Bmap δ τ (arrow e) 1=Bmap δ τ (arrow e) (idemp (src e))+
      Bmap δ τ (arrow e) (idemp (dst e)) := by
  rw [Bsum_right]
  let F : V→R := fun v=>Bmap δ τ (arrow e) (idemp v)
  have h : ∀ v:V,v≠src e→v≠dst e→F v=0 := by
    intro v h1 h2
    apply hz
    rw [jord_comm,jord_arrow hl]
    simp [h1,h2]
  change ∑ v:V,F v=F (src e)+F (dst e)
  rw [← Finset.sum_pair (hl e)]
  symm; apply Finset.sum_subset (Finset.subset_univ _)
  intro v _ hv
  have hh : v≠src e ∧ v≠dst e := by simpa using hv
  exact h v hh.1 hh.2

theorem gamma_idemp (δ τ : Lin K R) (hz : JZero δ τ) (h2 : (2:K)≠0) (v:V) :
    gamma δ τ ((2:K) • idemp v)=Bmap δ τ (idemp v) (idemp v) := by
  rw [map_smul,gamma_apply,Bsum_idemp δ τ hz,smul_smul,mul_inv_cancel₀ h2,one_smul]

theorem gamma_arrow (δ τ : Lin K R) (hz : JZero δ τ) (hl : ∀ e,src e≠dst e)
    (h2 : (2:K)≠0) (e:E) :
    gamma δ τ (arrow e)=Bmap δ τ (arrow e) (idemp (src e)) := by
  rw [gamma_apply,Bsum_arrow δ τ hz hl]
  have h := (B_incident δ τ hz hl e).2.1
  rw [← h,half_two h2]

theorem factorization (δ τ : Lin K R) (hz : JZero δ τ) (hl : ∀ e,src e≠dst e)
    (h2 : (2:K)≠0) : Bmap δ τ=factorB δ τ := by
  apply bilinear_eq_basis
  · intro v w; by_cases h:v=w
    · subst w; rw [factorB_apply,jord_idemp,if_pos rfl,gamma_idemp δ τ hz h2]
    · rw [factorB_apply,jord_idemp,if_neg h,map_zero]; exact hz _ _ (by simp [jord_idemp,h])
  · intro v e
    by_cases h:v=src e ∨ v=dst e
    · rw [factorB_apply,jord_arrow hl,if_pos h,gamma_arrow δ τ hz hl h2]
      have hh := B_incident δ τ hz hl e
      rcases h with rfl|rfl
      · exact hh.2.2.trans hh.2.1.symm
      · exact hh.1.symm.trans (hh.2.2.trans hh.2.1.symm)
    · rw [factorB_apply,jord_arrow hl,if_neg h,map_zero]; exact hz _ _ (by simp [jord_arrow hl,h])
  · intro e v
    by_cases h:v=src e ∨ v=dst e
    · rw [factorB_apply,jord_comm,jord_arrow hl,if_pos h,gamma_arrow δ τ hz hl h2]
      rcases h with rfl|rfl
      · rfl
      · exact (B_incident δ τ hz hl e).2.1.symm
    · rw [factorB_apply,jord_comm,jord_arrow hl,if_neg h,map_zero]; exact hz _ _ (by rw [jord_comm,jord_arrow hl,if_neg h])
  · intro e f; rw [factorB_apply,jord_two_arrow,map_zero]; exact hz _ _ (jord_two_arrow e f)

end
end JordanQuiver

#print axioms JordanQuiver.Jmap_apply
#print axioms JordanQuiver.Bmap_apply
#print axioms JordanQuiver.gamma_apply
#print axioms JordanQuiver.two_cancel
#print axioms JordanQuiver.half_two
#print axioms JordanQuiver.linear_eq_basis
#print axioms JordanQuiver.bilinear_eq_basis
#print axioms JordanQuiver.jord_idemp
#print axioms JordanQuiver.jord_arrow
#print axioms JordanQuiver.jord_comm
#print axioms JordanQuiver.jord_two_arrow
#print axioms JordanQuiver.factorB_apply
#print axioms JordanQuiver.Bsum_right
#print axioms JordanQuiver.Bsum_idemp
#print axioms JordanQuiver.B_incident
#print axioms JordanQuiver.Bsum_arrow
#print axioms JordanQuiver.gamma_idemp
#print axioms JordanQuiver.gamma_arrow
#print axioms JordanQuiver.factorization
