import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
namespace UniversalMagma
open BigOperators
variable {K I : Type*} [Field K] [Fintype I] [DecidableEq I]
abbrev Tag (I : Type*) := Option (I × I × I)
abbrev Sym (I : Type*) := Option (Tag I × I)
def table : Sym I → Sym I → Sym I
| some (some (i,j,k),a), some (s,b) => if a=i ∧ b=j then some (s,k) else none
| _, _ => none
noncomputable def product (x y : Sym I → K) : Sym I → K :=
 fun w => ∑ u, ∑ v, if table u v = w then x u*y v else 0
noncomputable def coeff (mu : I → I → I → K) : Tag I → K
| none => 1
| some (i,j,k) => mu i j k
noncomputable def embed (mu : I → I → I → K) (x : I → K) : Sym I → K
| some (r,i) => coeff mu r * x i
| none => -(∑ z : Tag I × I, coeff mu z.1 * x z.2)
noncomputable def givenMul (mu : I → I → I → K) (x y : I → K) : I → K :=
 fun k => ∑ i, ∑ j, mu i j k*x i*y j
omit [DecidableEq I] in
theorem embed_left (mu : I → I → I → K) (x : I → K) (i : I) :
 embed mu x (some (none,i)) = x i := by simp [embed,coeff]
omit [DecidableEq I] in
theorem embed_injective (mu : I → I → I → K) : Function.Injective (embed mu) := by
 intro x y h
 funext i
 simpa [embed,coeff] using congrFun h (some (none,i))
omit [DecidableEq I] in
theorem embed_add (mu : I → I → I → K) (x y : I → K) :
 embed mu (x+y)=embed mu x+embed mu y := by
 funext u
 cases u with
 | none => simp [embed, mul_add, Finset.sum_add_distrib, add_comm]
 | some u => simp [embed,mul_add]
omit [DecidableEq I] in
theorem embed_smul (mu : I → I → I → K) (a : K) (x : I → K) :
 embed mu (a • x)=a • embed mu x := by
 funext u
 cases u with
 | none => simp [embed, Finset.mul_sum, mul_left_comm]
 | some u => simp [embed,mul_left_comm]
omit [DecidableEq I] in
theorem embed_sum_zero (mu : I → I → I → K) (x : I → K) :
 (∑ u, embed mu x u) = 0 := by
 rw [Fintype.sum_option]
 simp [embed]
theorem product_sum (x y : Sym I → K) :
 (∑ u, product x y u) = (∑ u, x u)*(∑ v, y v) := by
 unfold product
 calc
   (∑ u, ∑ a, ∑ b, if table a b = u then x a*y b else 0) =
     ∑ a, ∑ b, ∑ u, if table a b = u then x a*y b else 0 := by
       rw [Finset.sum_comm]
       apply Finset.sum_congr rfl
       intro a _
       rw [Finset.sum_comm]
   _ = ∑ a, ∑ b, x a*y b := by simp
   _ = _ := by rw [Finset.sum_mul]; simp_rw [Finset.mul_sum]
theorem product_embed_some (mu : I → I → I → K) (x y : I → K) (r : Tag I) (k : I) :
 product (embed mu x) (embed mu y) (some (r,k)) = embed mu (givenMul mu x y) (some (r,k)) := by
  unfold product
  rw [Fintype.sum_option]
  simp only [table, reduceCtorEq, if_false, Finset.sum_const_zero, zero_add]
  rw [Fintype.sum_prod_type]
  rw [Fintype.sum_option]
  simp only [reduceCtorEq, if_false, Finset.sum_const_zero, zero_add]
  simp only [Fintype.sum_prod_type]
  simp [embed,coeff,givenMul]
  simp only [Fintype.sum_prod_type]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [Finset.sum_eq_single k]
  · rw [Finset.sum_eq_single i]
    · rw [Finset.sum_eq_single r]
      · rw [Finset.sum_eq_single j]
        · simp; ring
        · intro j' _ hj'; simp [hj']
        · simp
      · intro r' _ hr'; simp [hr']
      · simp
    · intro i' _ hi'; simp [hi']
    · simp
  · intro k' _ hk'; simp [hk']
  · simp
theorem product_embed (mu : I → I → I → K) (x y : I → K) :
 product (embed mu x) (embed mu y) = embed mu (givenMul mu x y) := by
 funext u
 cases u with
 | some u => exact product_embed_some mu x y u.1 u.2
 | none =>
   have hp := product_sum (embed mu x) (embed mu y)
   rw [embed_sum_zero,embed_sum_zero,zero_mul,Fintype.sum_option] at hp
   have he := embed_sum_zero mu (givenMul mu x y)
   rw [Fintype.sum_option] at he
   have hs : (∑ u : Tag I × I, product (embed mu x) (embed mu y) (some u)) =
     ∑ u : Tag I × I, embed mu (givenMul mu x y) (some u) := by
       apply Finset.sum_congr rfl
       intro u _
       exact product_embed_some mu x y u.1 u.2
   rw [hs] at hp
   linear_combination hp-he
theorem size (n : ℕ) : Fintype.card (Sym (Fin n)) = n^4+n+1 := by
  simp [Sym,Tag]
  ring
noncomputable def basisVec (u : Sym I) : Sym I → K := fun v => if v=u then 1 else 0
theorem product_basis (u v : Sym I) :
 product (basisVec (K:=K) u) (basisVec v) = basisVec (table u v) := by
  funext w
  unfold product
  rw [Finset.sum_eq_single u]
  · rw [Finset.sum_eq_single v]
    · simp [basisVec,eq_comm]
    · intro b _ hb
      simp [basisVec,hb]
    · simp
  · intro a _ ha
    simp [basisVec,ha]
  · simp
noncomputable def embedLinear (mu : I → I → I → K) : (I → K) →ₗ[K] (Sym I → K) where
 toFun := embed mu
 map_add' := embed_add mu
 map_smul' := embed_smul mu
theorem universal_strict_magma (mu : I → I → I → K) :
  ∃ E : (I → K) →ₗ[K] (Sym I → K), Function.Injective E ∧
    ∀ x y, product (E x) (E y) = E (givenMul mu x y) := by
  exact ⟨embedLinear mu,embed_injective mu,product_embed mu⟩
noncomputable def sourceBasis (i : I) : I → K := fun j => if j=i then 1 else 0
theorem source_decomposition (x : I → K) :
  x = ∑ i, x i • sourceBasis (K:=K) i := by
  funext j
  simp [sourceBasis, Finset.sum_apply]
noncomputable def coeffOf (b : (I→K) →ₗ[K] (I→K) →ₗ[K] (I→K)) :
  I → I → I → K := fun i j k => b (sourceBasis i) (sourceBasis j) k
theorem givenMul_eq_bilinear (b : (I→K) →ₗ[K] (I→K) →ₗ[K] (I→K)) (x y : I→K) :
  givenMul (coeffOf b) x y = b x y := by
  funext k
  conv_rhs => rw [source_decomposition x, source_decomposition y]
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  unfold givenMul coeffOf
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring
theorem universal_bilinear (b : (I→K) →ₗ[K] (I→K) →ₗ[K] (I→K)) :
  ∃ E : (I → K) →ₗ[K] (Sym I → K), Function.Injective E ∧
    ∀ x y, product (E x) (E y) = E (b x y) := by
  obtain ⟨E,hE,h⟩ := universal_strict_magma (coeffOf b)
  exact ⟨E,hE,fun x y => by simpa only [givenMul_eq_bilinear] using h x y⟩
end UniversalMagma

#print axioms UniversalMagma.embed_left
#print axioms UniversalMagma.embed_injective
#print axioms UniversalMagma.embed_add
#print axioms UniversalMagma.embed_smul
#print axioms UniversalMagma.embed_sum_zero
#print axioms UniversalMagma.product_sum
#print axioms UniversalMagma.product_embed_some
#print axioms UniversalMagma.product_embed
#print axioms UniversalMagma.size
#print axioms UniversalMagma.product_basis
#print axioms UniversalMagma.universal_strict_magma
#print axioms UniversalMagma.source_decomposition
#print axioms UniversalMagma.givenMul_eq_bilinear
#print axioms UniversalMagma.universal_bilinear
