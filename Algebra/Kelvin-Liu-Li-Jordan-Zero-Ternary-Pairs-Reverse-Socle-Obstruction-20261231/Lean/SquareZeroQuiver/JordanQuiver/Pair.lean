import JordanQuiver.Factor
namespace JordanQuiver
noncomputable section
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {K V E : Type*} [Field K] {src dst : E→V}
local notation "R" => Q K src dst

def Smap (δ τ : Lin K R) : Lin K R := (2:K)⁻¹ • (δ+τ)
def central (z : R) : Prop := ∀ a:R,z*a=a*z
def JDer (L : Lin K R) : Prop := ∀ x y : R,L (jord x y)=jord (L x) y+jord x (L y)
def Der (L : Lin K R) : Prop := ∀ x y : R,L (x*y)=L x*y+x*L y

def inner (z : R) : Lin K R := LinearMap.mulLeft K z - LinearMap.mulRight K z
@[simp] theorem inner_apply (z x : R) : inner z x=z*x-x*z := rfl

theorem inner_der (z : R) : Der (inner z) := by
  intro x y; simp only [inner_apply]; noncomm_ring

theorem Der_JDer (L : Lin K R) (h : Der L) : JDer L := by
  intro x y
  unfold jord
  rw [map_add,h x y,h y x]
  abel

theorem Der_add (L M : Lin K R) (hL : Der L) (hM : Der M) : Der (L+M) := by
  intro x y
  simp only [LinearMap.add_apply,hL x y,hM x y,add_mul,mul_add]
  abel

theorem Der_smul (L : Lin K R) (hL : Der L) (c : K) : Der (c•L) := by
  intro x y
  simp [hL x y,smul_add]

theorem JDer_sub (L M : Lin K R) (hL : JDer L) (hM : JDer M) : JDer (L-M) := by
  intro x y
  rw [LinearMap.sub_apply,hL x y,hM x y]
  simp only [LinearMap.sub_apply,jord,sub_mul,mul_sub]
  abel

theorem S_B_average (δ τ : Lin K R) (x y : R) :
    Bmap (Smap δ τ) (Smap δ τ) x y=(2:K)⁻¹ • (Bmap δ τ x y+Bmap δ τ y x) := by
  apply extQ <;> intro i <;> simp [Bmap_apply,jord,Smap] <;> ring

theorem complementary (p : R) (hp : p*p=p) :
    p*(1-p)=0 ∧ (1-p)*p=0 ∧ (1-p)*(1-p)=1-p := by
  constructor
  · simp [mul_sub,hp]
  constructor
  · simp [sub_mul,hp]
  · simp [sub_mul,mul_sub,hp]

/-- Centrality with respect to an idempotent follows by projecting the
zero equation onto its complementary off-diagonal blocks. -/
theorem projected_zero (S : Lin K R) (p : R) (hp : p*p=p)
    (h : Bmap S S p (1-p)=0) : p*S 1*(1-p)=0 := by
  let q := 1-p
  rcases complementary p hp with ⟨hpq,hqp,hqq⟩
  change p*q=0 at hpq; change q*p=0 at hqp; change q*q=q at hqq
  change Bmap S S p q=0 at h
  have hsum : S p+S q=S 1 := by rw [← map_add]; congr 1; dsimp [q]; abel
  have he : p*(Bmap S S p q)*q = p*S 1*q := by
    rw [← hsum]
    calc
      p*(Bmap S S p q)*q =
        (p*S p)*(q*q)+(p*q)*S p*q+(p*p)*S q*q+(p*S q)*(p*q) := by
          simp only [Bmap_apply,jord]; noncomm_ring
      _=p*(S p+S q)*q := by rw [hqq,hpq,hp]; simp [mul_add,add_mul]
  rw [h, mul_zero,zero_mul] at he
  exact he.symm

theorem commute_idemp_of_zero (S : Lin K R) (p : R) (hp : p*p=p)
    (h : JZero S S) : p*S 1=S 1*p := by
  let q := 1-p
  rcases complementary p hp with ⟨hpq,hqp,hqq⟩
  have hJ : jord p q=0 := by simp [jord,q,hpq,hqp]
  have hJ' : jord q p=0 := by unfold jord at *; rw [add_comm]; exact hJ
  have hpS := projected_zero S p hp (h _ _ hJ)
  have hqS := projected_zero S q hqq (by simpa [q] using h _ _ hJ')
  have h1 : p*S 1=p*S 1*p := by
    rw [mul_sub,mul_one,sub_eq_zero] at hpS; exact hpS
  have h2 : S 1*p=p*S 1*p := by
    have hqS' : (1-p)*S 1*p=0 := by simpa [q] using hqS
    rw [sub_mul,one_mul,sub_mul,sub_eq_zero] at hqS'; exact hqS'
  exact h1.trans h2.symm

variable [DecidableEq V] [DecidableEq E] [Fintype V] [Fintype E]

theorem central_S (S : Lin K R) (h : JZero S S) (hl : ∀ e,src e≠dst e) :
    central (S 1) := by
  have hD : ∀ v:V,idemp v*S 1=S 1*idemp v := fun v =>
    commute_idemp_of_zero S (idemp v) (by simp [idemp_mul]) h
  have hA : ∀ e:E,arrow e*S 1=S 1*arrow e := by
    intro e
    have he : (idemp (src e)+arrow e:R)*(idemp (src e)+arrow e)=idemp (src e)+arrow e := by
      simp [add_mul,mul_add,idemp_mul,idemp_arrow,arrow_idemp,arrow_mul,Ne.symm (hl e)]
    have hh := commute_idemp_of_zero S _ he h
    rw [add_mul,mul_add,hD] at hh
    exact add_left_cancel hh
  intro x
  have hf : (LinearMap.mulLeft K (S 1) : Lin K R)=LinearMap.mulRight K (S 1) := by
    apply linear_eq_basis
    · intro v; exact (hD v).symm
    · intro e; exact (hA e).symm
  exact DFunLike.congr_fun hf x

theorem B_symmetric (δ τ : Lin K R) (hz : JZero δ τ) (hl : ∀ e,src e≠dst e) (h2 : (2:K)≠0)
    (x y : R) : Bmap δ τ x y=Bmap δ τ y x := by
  rw [factorization δ τ hz hl h2,factorB_apply,factorB_apply,jord_comm]

theorem B_S_eq (δ τ : Lin K R) (hz : JZero δ τ) (hl : ∀ e,src e≠dst e) (h2 : (2:K)≠0)
    (x y : R) : Bmap (Smap δ τ) (Smap δ τ) x y=Bmap δ τ x y := by
  rw [S_B_average,← B_symmetric δ τ hz hl h2 x y,half_two h2]

theorem S_zero (δ τ : Lin K R) (hz : JZero δ τ) (hl : ∀ e,src e≠dst e) (h2 : (2:K)≠0) :
    JZero (Smap δ τ) (Smap δ τ) := by
  intro x y h; rw [B_S_eq δ τ hz hl h2]; exact hz _ _ h

theorem central_sum (δ τ : Lin K R) (hz : JZero δ τ) (hl : ∀ e,src e≠dst e) (h2 : (2:K)≠0) :
    central (δ 1+τ 1) := by
  have hc := central_S (Smap δ τ) (S_zero δ τ hz hl h2) hl
  have he : (2:K) • Smap δ τ 1=δ 1+τ 1 := by
    simp [Smap,smul_smul,h2]
  rw [← he]; intro x
  rw [smul_mul_assoc,mul_smul_comm,hc x]

def normS (δ τ : Lin K R) : Lin K R := Smap δ τ-LinearMap.mulLeft K ((Smap δ τ) 1)

theorem gamma_formula (δ τ : Lin K R) (hz : JZero δ τ) (hl : ∀ e,src e≠dst e) (h2 : (2:K)≠0)
    (x : R) : gamma δ τ x=Smap δ τ x+Smap δ τ 1*x := by
  let S := Smap δ τ
  have hc := central_S S (S_zero δ τ hz hl h2) hl
  have hB := DFunLike.congr_fun (DFunLike.congr_fun (factorization δ τ hz hl h2) x) 1
  change Bmap δ τ x 1=gamma δ τ (jord x 1) at hB
  rw [← B_S_eq δ τ hz hl h2 x 1] at hB
  change Bmap S S x 1=gamma δ τ (jord x 1) at hB
  have hj : jord x 1=(2:K) • x := by simp [jord,two_smul]
  rw [hj,map_smul,Bmap_apply,jord,jord,mul_one,one_mul] at hB
  apply two_cancel h2
  change (2:K) • gamma δ τ x=(2:K) • (S x+S 1*x)
  rw [← hB,smul_add,two_smul,two_smul,← hc x]

theorem normS_JDer (δ τ : Lin K R) (hz : JZero δ τ) (hl : ∀ e,src e≠dst e) (h2 : (2:K)≠0) :
    JDer (normS δ τ) := by
  intro x y
  let S := Smap δ τ
  let s := S 1
  have hc := central_S S (S_zero δ τ hz hl h2) hl
  have hB := DFunLike.congr_fun (DFunLike.congr_fun (factorization δ τ hz hl h2) x) y
  change Bmap δ τ x y=gamma δ τ (jord x y) at hB
  rw [← B_S_eq δ τ hz hl h2 x y,gamma_formula δ τ hz hl h2,Bmap_apply] at hB
  change jord (S x) y+jord x (S y)=S (jord x y)+s*jord x y at hB
  have hL (a b : R) : jord (s*a) b=s*jord a b := by
    unfold jord; rw [mul_add,mul_assoc,←mul_assoc b s a,←hc b,mul_assoc]
  have hR (a b : R) : jord a (s*b)=s*jord a b := by rw [jord_comm a (s*b),hL,jord_comm b a]
  change S (jord x y)-s*jord x y=jord (S x-s*x) y+jord x (S y-s*y)
  have h1 : jord (S x-s*x) y=jord (S x) y-jord (s*x) y := by simp [jord,sub_mul,mul_sub]; abel
  have h2' : jord x (S y-s*y)=jord x (S y)-jord x (s*y) := by simp [jord,sub_mul,mul_sub]; abel
  rw [h1,h2',hL,hR]
  rw [← sub_eq_iff_eq_add] at hB
  rw [← hB]; abel

theorem normalized_equal (δ τ : Lin K R) (hz : JZero δ τ) (hl : ∀ e,src e≠dst e) (h2 : (2:K)≠0)
    (x : R) : δ x-δ 1*x=τ x-x*τ 1 := by
  have hc := central_sum δ τ hz hl h2 x
  have hb := B_symmetric δ τ hz hl h2 x 1
  rw [Bmap_apply,Bmap_apply,jord,jord,jord,jord,mul_one,one_mul,mul_one,one_mul] at hb
  apply two_cancel h2
  rw [two_smul,two_smul]
  have hsum : (δ 1+τ 1)*x=x*(δ 1+τ 1) := hc
  rw [add_mul,mul_add] at hsum
  apply extQ
  · intro v
    have h1 := congrArg (fun z : R => d z v) hb
    have h2' := congrArg (fun z : R => d z v) hsum
    simp at h1 h2' ⊢
    linear_combination h1-h2'
  · intro e
    have h1 := congrArg (fun z : R => a z e) hb
    have h2' := congrArg (fun z : R => a z e) hsum
    simp at h1 h2' ⊢
    linear_combination h1-h2'

end
end JordanQuiver

#print axioms JordanQuiver.inner_apply
#print axioms JordanQuiver.inner_der
#print axioms JordanQuiver.Der_JDer
#print axioms JordanQuiver.Der_add
#print axioms JordanQuiver.Der_smul
#print axioms JordanQuiver.JDer_sub
#print axioms JordanQuiver.S_B_average
#print axioms JordanQuiver.complementary
#print axioms JordanQuiver.projected_zero
#print axioms JordanQuiver.commute_idemp_of_zero
#print axioms JordanQuiver.central_S
#print axioms JordanQuiver.B_symmetric
#print axioms JordanQuiver.B_S_eq
#print axioms JordanQuiver.S_zero
#print axioms JordanQuiver.central_sum
#print axioms JordanQuiver.gamma_formula
#print axioms JordanQuiver.normS_JDer
#print axioms JordanQuiver.normalized_equal
