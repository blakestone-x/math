import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Lagrange
import Mathlib.LinearAlgebra.Vandermonde
open Finset BigOperators
open scoped Matrix
namespace PSTHankel
variable {I K : Type} [Fintype I] [DecidableEq I] [Field K]
def tri (n : ℕ) : ℕ := ∑ i ∈ range n,i
theorem tri_add (a b : ℕ) : tri (a+b)=tri a+tri b+a*b := by
  unfold tri
  rw [sum_range_add,sum_add_distrib,sum_const,card_range,nsmul_eq_mul]
  simp only [Nat.cast_id]
  ring
def cross (x : I → K) (S : Finset I) : K :=
  ∏ i ∈ S, ∏ j ∈ Sᶜ, (x i-x j)
def signs (η : I → K) (S : Finset I) : K := ∏ i ∈ S, η i

theorem cross_compl (x : I → K) (S : Finset I) :
    cross x Sᶜ = (-1:K)^(S.card*Sᶜ.card)*cross x S := by
  unfold cross
  rw [compl_compl,prod_comm]
  have he : ∀ i ∈ S, ∀ j ∈ Sᶜ, x j-x i = (-1:K)*(x i-x j) := by
    intro i _ j _; ring
  have hp : (∏ i ∈ S, ∏ j ∈ Sᶜ, (x j-x i)) =
      ∏ i ∈ S, ∏ j ∈ Sᶜ, (-1:K)*(x i-x j) := by
    apply prod_congr rfl; intro i hi
    apply prod_congr rfl; intro j hj
    exact he i hi j hj
  rw [hp]
  simp only [prod_mul_distrib,prod_const,← pow_mul]
  rw [Nat.mul_comm]

theorem signs_compl (η : I → K) (hη : ∀ i, η i = 1 ∨ η i = -1) (S : Finset I) :
    signs η Sᶜ = signs η univ * signs η S := by
  have he : signs η S * signs η Sᶜ = signs η univ := by
    exact prod_mul_prod_compl S η
  have hs : signs η S * signs η S = 1 := by
    unfold signs
    rw [← prod_mul_distrib]
    apply prod_eq_one
    intro i _
    rcases hη i with h | h <;> simp [h]
  rw [← he]
  calc
    _ = (signs η S*signs η S)*signs η Sᶜ := by rw [hs,one_mul]
    _ = _ := by ring

def complementaryMinor (x η : I → K) (k : ℕ) : K :=
  (-1:K)^(tri k) * ∑ S ∈ (univ : Finset I).powersetCard k, signs η S / cross x S

theorem cross_term_compl (x η : I → K) (hη : ∀ i, η i = 1 ∨ η i = -1) (S : Finset I) :
    signs η Sᶜ / cross x Sᶜ =
      ((-1:K)^(S.card*Sᶜ.card) * signs η univ) * (signs η S/cross x S) := by
  rw [signs_compl η hη,cross_compl]
  have h : (-1:K)^(S.card*Sᶜ.card) * (-1:K)^(S.card*Sᶜ.card)=1 := by
    rw [← mul_pow]
    simp
  have hne : (-1:K)^(S.card*Sᶜ.card) ≠ 0 := pow_ne_zero _ (by norm_num)
  rw [div_mul_eq_div_div]
  -- division by sign equals multiplication by sign
  have hinv : ((-1:K)^(S.card*Sᶜ.card))⁻¹ = (-1:K)^(S.card*Sᶜ.card) :=
    inv_eq_of_mul_eq_one_right h
  simp only [div_eq_mul_inv,hinv]
  ring

theorem complement_minor (x η : I → K) (hη : ∀ i, η i = 1 ∨ η i = -1) (k : ℕ)
    (hk : k ≤ Fintype.card I) :
    complementaryMinor x η (Fintype.card I-k) =
      ((-1:K)^(tri (Fintype.card I))*signs η univ)*complementaryMinor x η k := by
  let n := Fintype.card I
  have he : (∑ S ∈ (univ : Finset I).powersetCard (n-k), signs η S/cross x S) =
    ∑ S ∈ (univ : Finset I).powersetCard k, signs η Sᶜ/cross x Sᶜ := by
    symm
    apply sum_bij (fun S _ => Sᶜ)
    · intro S hS
      have hc := (mem_powersetCard.mp hS).2
      apply mem_powersetCard.mpr
      exact ⟨subset_univ _,by rw [card_compl,hc]⟩
    · intro S _ T _ he
      simpa using congrArg (fun s : Finset I => sᶜ) he
    · intro T hT
      have hc := (mem_powersetCard.mp hT).2
      refine ⟨Tᶜ,mem_powersetCard.mpr ⟨subset_univ _,?_⟩,compl_compl _⟩
      rw [card_compl,hc]; omega
    · intro S _; rfl
  have ht : ∀ S ∈ (univ : Finset I).powersetCard k,
    signs η Sᶜ/cross x Sᶜ =
    ((-1:K)^(k*(n-k))*signs η univ)*(signs η S/cross x S) := by
    intro S hS
    have hc := (mem_powersetCard.mp hS).2
    rw [cross_term_compl x η hη,card_compl,hc]
  unfold complementaryMinor
  change (-1:K)^(tri (n-k))*_ = ((-1:K)^(tri n)*signs η univ)*((-1:K)^(tri k)*_)
  rw [he,sum_congr rfl ht,← mul_sum]
  have htri : tri n=tri k+tri (n-k)+k*(n-k) := by
    have h := tri_add k (n-k)
    rwa [Nat.add_sub_of_le hk] at h
  rw [htri,pow_add,pow_add]
  have hs : (-1:K)^(tri k)*(-1:K)^(tri k)=1 := by rw [← mul_pow]; simp
  calc
    _ = ((-1:K)^(tri (n-k))*(-1:K)^(k*(n-k))*signs η univ)*
      ∑ S ∈ (univ : Finset I).powersetCard k, signs η S/cross x S := by ring
    _ = _ := by
      calc
        _ = ((-1:K)^(tri k)*(-1:K)^(tri k))*
          (((-1:K)^(tri (n-k))*(-1:K)^(k*(n-k))*signs η univ)*
          ∑ S ∈ (univ : Finset I).powersetCard k, signs η S/cross x S) := by rw [hs,one_mul]
        _ = _ := by ring


def denom (x : I → K) (i : I) : K := ∏ j ∈ (univ : Finset I).erase i, (x i-x j)
def weight (x η : I → K) (i : I) : K := η i / denom x i
def moment (x η : I → K) (j : ℕ) : K := ∑ i : I, weight x η i * (x i)^j
def hankel (x η : I → K) (k : ℕ) : Matrix (Fin k) (Fin k) K :=
  fun a b => moment x η (a.val+b.val)
theorem denom_ne_zero (x : I → K) (hx : Function.Injective x) (i : I) :
    denom x i ≠ 0 := by
  apply prod_ne_zero_iff.mpr
  intro j hj
  exact sub_ne_zero.mpr (fun h => (mem_erase.mp hj).1 (hx h).symm)

theorem barycentric_zero (x : I → K) (hx : Function.Injective x) (j : ℕ)
    (hj : j+1 < Fintype.card I) :
    (∑ i : I, (x i)^j / denom x i) = 0 := by
  classical
  have hP : (Polynomial.X^j : Polynomial K).degree < ((univ : Finset I).card : WithBot ℕ) := by
    rw [Polynomial.degree_X_pow,card_univ]
    exact_mod_cast (show j < Fintype.card I by omega)
  have he := Lagrange.coeff_eq_sum (s := (univ : Finset I)) (v := x) hx.injOn hP
  simp only [Polynomial.coeff_X_pow,Polynomial.eval_pow,Polynomial.eval_X,card_univ] at he
  have hn : Fintype.card I-1 ≠ j := by omega
  simp [hn] at he
  exact he.symm

theorem signed_reduced_moment (x η : I → K) (hx : Function.Injective x)
    (σ : K) (J : Finset I)
    (hη : ∀ i, η i = if i∈J then -σ else σ)
    (j : ℕ) (hj : j+1 < Fintype.card I) :
    moment x η j = (-2*σ)*∑ i ∈ J, (x i)^j/denom x i := by
  have he : ∀ i : I, weight x η i * (x i)^j =
      σ*((x i)^j/denom x i) + (if i∈J then (-2*σ)*((x i)^j/denom x i) else 0) := by
    intro i; rw [weight,hη]
    split_ifs <;> ring
  unfold moment
  simp only [he,sum_add_distrib,← mul_sum]
  rw [barycentric_zero x hx j hj,mul_zero,zero_add]
  rw [← sum_filter]
  have hfilter : (univ.filter fun i => i∈J : Finset I)=J := by ext i; simp
  rw [hfilter,← mul_sum]

def leftFactor (x : I → K) (J : Finset I) (σ : K) (k : ℕ) :
    Matrix (Fin k) J K := fun a i => (-2*σ)*(x i)^a.val/denom x i
def rightFactor (x : I → K) (J : Finset I) (k : ℕ) :
    Matrix J (Fin k) K := fun i b => (x i)^b.val
theorem hankel_factor (x η : I → K) (hx : Function.Injective x)
    (σ : K) (J : Finset I)
    (hη : ∀ i, η i = if i∈J then -σ else σ)
    (k : ℕ) (hk : 2*k ≤ Fintype.card I) :
    hankel x η k = leftFactor x J σ k * rightFactor x J k := by
  ext a b
  have hab : a.val+b.val+1 < Fintype.card I := by
    have h1 := a.isLt
    have h2 := b.isLt
    omega
  rw [hankel,Matrix.mul_apply,signed_reduced_moment x η hx σ J hη _ hab,mul_sum]
  simp only [leftFactor,rightFactor]
  rw [← sum_attach]
  apply sum_congr rfl
  intro i _
  rw [pow_add]
  ring
theorem rank_small (x η : I → K) (hx : Function.Injective x)
    (σ : K) (J : Finset I)
    (hη : ∀ i, η i = if i∈J then -σ else σ)
    (k : ℕ) (hk : 2*k ≤ Fintype.card I) :
    (hankel x η k).rank ≤ J.card := by
  rw [hankel_factor x η hx σ J hη k hk]
  exact (Matrix.rank_mul_le_left _ _).trans (by
    simpa using Matrix.rank_le_card_width (leftFactor x J σ k))
theorem forced_zero_small (x η : I → K) (hx : Function.Injective x)
    (σ : K) (J : Finset I)
    (hη : ∀ i, η i = if i∈J then -σ else σ)
    (k : ℕ) (hk : 2*k ≤ Fintype.card I) (hm : J.card < k) :
    (hankel x η k).det = 0 := by
  by_contra h
  have hu : IsUnit (hankel x η k).det := isUnit_iff_ne_zero.mpr h
  have hU : IsUnit (hankel x η k) := (Matrix.isUnit_iff_isUnit_det _).mpr hu
  have hr := Matrix.rank_of_isUnit _ hU
  simp at hr
  have hl := rank_small x η hx σ J hη k hk
  omega

def rectangularV (x : I → K) (k : ℕ) : Matrix (Fin k) I K := fun a i => (x i)^a.val
theorem exact_hankel_gram (x η : I → K) (k : ℕ) :
    hankel x η k = rectangularV x k * Matrix.diagonal (weight x η) * (rectangularV x k)ᵀ := by
  ext a b
  rw [Matrix.mul_apply]
  simp only [hankel,moment,Matrix.transpose_apply,Matrix.mul_diagonal,rectangularV]
  apply sum_congr rfl
  intro i _
  rw [pow_add]
  ring
theorem full_det_nonzero {n : ℕ} (x η : Fin n → K)
    (hx : Function.Injective x) (hη : ∀ i, η i = 1 ∨ η i = -1) :
    (hankel x η n).det ≠ 0 := by
  have hv : rectangularV x n = (Matrix.vandermonde x)ᵀ := rfl
  rw [exact_hankel_gram,hv,Matrix.transpose_transpose,Matrix.det_mul,Matrix.det_mul,
    Matrix.det_transpose,Matrix.det_diagonal]
  have hd := Matrix.det_vandermonde_ne_zero_iff.mpr hx
  have hw : (∏ i, weight x η i) ≠ 0 := by
    apply prod_ne_zero_iff.mpr
    intro i _
    have he : η i ≠ 0 := by rcases hη i with h | h <;> simp [h]
    exact div_ne_zero he (denom_ne_zero x hx i)
  exact mul_ne_zero (mul_ne_zero hd hw) hd

theorem paired_denominator_product {n : ℕ} (x : Fin n → K) :
    (∏ i, denom x i) = (-1:K)^(tri n) * (Matrix.vandermonde x).det^2 := by
  classical
  have split (i : Fin n) : (univ : Finset (Fin n)).erase i = Iio i ∪ Ioi i := by
    ext j
    simp only [mem_erase,mem_univ,and_true,mem_union,mem_Iio,mem_Ioi]
    exact ne_iff_lt_or_gt
  have hd (i : Fin n) : Disjoint (Iio i) (Ioi i) := by
    apply disjoint_left.mpr
    intro j h1 h2
    exact (not_lt_of_ge (mem_Ioi.mp h2).le) (mem_Iio.mp h1)
  have hs : (∏ i, denom x i) =
      (∏ i, ∏ j ∈ Iio i, (x i-x j))*(∏ i, ∏ j ∈ Ioi i, (x i-x j)) := by
    unfold denom
    simp only [split,prod_union (hd _),prod_mul_distrib]
  have hswap : ∀ f : Fin n → Fin n → K,
      (∏ i, ∏ j ∈ Iio i, f i j) = ∏ i, ∏ j ∈ Ioi i, f j i := by
    intro f
    have hio (i : Fin n) : Iio i = univ.filter fun j => j < i := by ext j; simp
    have hoi (i : Fin n) : Ioi i = univ.filter fun j => i < j := by ext j; simp
    simp only [hio,hoi,prod_filter]
    exact prod_comm
  rw [hs,hswap (fun i j => x i-x j),← Matrix.det_vandermonde]
  have hn : (∏ i, ∏ j ∈ Ioi i, (x i-x j)) =
      (-1:K)^(tri n) * (Matrix.vandermonde x).det := by
    rw [← hswap (fun i j => x j-x i)]
    have he : (∏ i, ∏ j ∈ Iio i, (x j-x i)) =
      ∏ i, ∏ j ∈ Iio i, (-1:K)*(x i-x j) := by
      apply prod_congr rfl; intro i _
      apply prod_congr rfl; intro j _; ring
    rw [he]
    simp only [prod_mul_distrib,prod_const,Fin.card_Iio,prod_pow_eq_pow_sum]
    rw [Fin.sum_univ_eq_sum_range (fun i : ℕ => i),hswap (fun i j => x i-x j),← Matrix.det_vandermonde]
    rfl
  rw [hn]
  ring

theorem full_det_exact {n : ℕ} (x η : Fin n → K)
    (hx : Function.Injective x) :
    (hankel x η n).det = (-1:K)^(tri n)*signs η univ := by
  have hv : rectangularV x n = (Matrix.vandermonde x)ᵀ := rfl
  rw [exact_hankel_gram,hv,Matrix.transpose_transpose,Matrix.det_mul,Matrix.det_mul,
    Matrix.det_transpose,Matrix.det_diagonal]
  unfold weight signs
  rw [prod_div_distrib,paired_denominator_product]
  have hd := Matrix.det_vandermonde_ne_zero_iff.mpr hx
  have hp : (-1:K)^(tri n)*(-1:K)^(tri n)=1 := by rw [← mul_pow]; simp
  have hpn : (-1:K)^(tri n) ≠ 0 := pow_ne_zero _ (by norm_num)
  field_simp
  rw [pow_two,hp,mul_one]

section Binet
variable {J : Type} [Fintype J] [DecidableEq J]
omit [DecidableEq I] in
theorem det_column_choices (M : Matrix J I K) (N : Matrix I J K) :
    (M*N).det = ∑ p : J → I, (M.submatrix id p).det * ∏ i, N (p i) i := by
  calc
    _ = ∑ p : J → I, ∑ σ : Equiv.Perm J,
      (↑↑(Equiv.Perm.sign σ):K)*∏ i, M (σ i) (p i)*N (p i) i := by
      simp only [Matrix.det_apply',Matrix.mul_apply,prod_univ_sum,mul_sum,Fintype.piFinset_univ]
      rw [sum_comm]
    _ = _ := by
      apply sum_congr rfl
      intro p _
      rw [Matrix.det_apply',sum_mul]
      apply sum_congr rfl
      intro σ _
      simp only [Matrix.submatrix_apply,id_eq,prod_mul_distrib]
      ring
theorem det_injective_choices (M : Matrix J I K) (N : Matrix I J K) :
    (M*N).det = ∑ p : J → I with Function.Injective p,
       (M.submatrix id p).det * ∏ i, N (p i) i := by
  classical
  rw [det_column_choices]
  symm
  apply sum_subset (filter_subset _ _)
  intro p hp hn
  have hh : ¬ Function.Injective p := by simpa using hn
  unfold Function.Injective at hh
  push Not at hh
  obtain ⟨a,b,he,hne⟩ := hh
  have hz : (M.submatrix id p).det=0 := Matrix.det_zero_of_column_eq hne (fun i => by simp [Matrix.submatrix_apply,he])
  rw [hz,zero_mul]

noncomputable def idxEquiv (S : Finset I) (h : S.card=Fintype.card J) : J ≃ S :=
  Fintype.equivOfCardEq (by simpa using h.symm)
noncomputable def minorTerm (M : Matrix J I K) (N : Matrix I J K) (S : Finset I) : K :=
  if h : S.card=Fintype.card J then
    (M.submatrix id (fun j => ((idxEquiv S h) j).1)).det *
    (N.submatrix (fun j => ((idxEquiv S h) j).1) id).det
  else 0
theorem fiber_permutation_sum (M : Matrix J I K) (N : Matrix I J K) (S : Finset I)
    (hS : S.card=Fintype.card J) :
    (∑ p : J → I with Function.Injective p ∧ univ.image p = S,
       (M.submatrix id p).det * ∏ i, N (p i) i) = minorTerm M N S := by
  classical
  let e : J ≃ S := idxEquiv S hS
  let f : J → I := fun j => (e j).1
  have hf : Function.Injective f := fun a b h => e.injective (Subtype.ext h)
  have hfS : univ.image f = S := by
    ext i
    simp only [mem_image,mem_univ,true_and]
    constructor
    · rintro ⟨j,rfl⟩; exact (e j).2
    · intro hi; exact ⟨e.symm ⟨i,hi⟩,by simp [f]⟩
  have hsum : (∑ p : J → I with Function.Injective p ∧ univ.image p = S,
       (M.submatrix id p).det * ∏ i, N (p i) i) =
       ∑ σ : Equiv.Perm J, (M.submatrix id (f ∘ σ)).det * ∏ i, N ((f ∘ σ) i) i := by
    symm
    apply sum_bij (fun (σ : Equiv.Perm J) (_ : σ ∈ (univ : Finset (Equiv.Perm J))) => f ∘ σ)
    · intro σ _
      refine mem_filter.mpr ⟨mem_univ _, hf.comp σ.injective,?_⟩
      have h : univ.image (f ∘ σ) = univ.image f := by
        ext i
        simp only [mem_image,mem_univ,true_and,Function.comp_apply]
        constructor
        · rintro ⟨j,rfl⟩; exact ⟨σ j,rfl⟩
        · rintro ⟨j,rfl⟩; exact ⟨σ.symm j,by simp⟩
      exact h.trans hfS
    · intro σ _ τ _ h
      apply Equiv.ext
      intro j
      exact hf (congrFun h j)
    · intro p hp
      obtain ⟨_,hpinj,hpS⟩ := mem_filter.mp hp
      have hpMem : ∀ j, p j ∈ S := by
        intro j; rw [← hpS]; exact mem_image.mpr ⟨j,mem_univ _,rfl⟩
      let g : J → S := fun j => ⟨p j,hpMem j⟩
      have hg : Function.Injective g := fun a b h => hpinj (congrArg Subtype.val h)
      have hgj : Function.Bijective (e.symm ∘ g) :=
        Finite.injective_iff_bijective.mp (e.symm.injective.comp hg)
      let σ := Equiv.ofBijective _ hgj
      refine ⟨σ,mem_univ _,?_⟩
      funext j
      change f (e.symm (g j)) = p j
      simp [f,g]
    · intro σ _; rfl
  rw [hsum]
  unfold minorTerm
  rw [dif_pos hS]
  change (∑ σ : Equiv.Perm J, (M.submatrix id (f ∘ σ)).det * ∏ i, N ((f ∘ σ) i) i) =
    (M.submatrix id f).det*(N.submatrix f id).det
  have hdet (σ : Equiv.Perm J) : (M.submatrix id (f ∘ σ)).det =
      (↑↑(Equiv.Perm.sign σ):K)*(M.submatrix id f).det := by
    exact Matrix.det_permute' σ (M.submatrix id f)
  simp only [hdet,Matrix.det_apply' (N.submatrix f id),Matrix.submatrix_apply,id_eq,Function.comp_apply,mul_sum]
  apply sum_congr rfl
  intro σ _
  ring

theorem cauchy_binet (M : Matrix J I K) (N : Matrix I J K) :
    (M*N).det = ∑ S ∈ (univ : Finset I).powersetCard (Fintype.card J), minorTerm M N S := by
  classical
  rw [det_injective_choices]
  let P := (univ : Finset (J→I)).filter Function.Injective
  have hm : ∀ p ∈ P, univ.image p ∈ (univ : Finset I).powersetCard (Fintype.card J) := by
    intro p hp
    have hinj := (mem_filter.mp hp).2
    exact mem_powersetCard.mpr ⟨subset_univ _,by rw [card_image_of_injective _ hinj,card_univ]⟩
  have he := sum_fiberwise_of_maps_to hm (fun p => (M.submatrix id p).det * ∏ i, N (p i) i)
  change ∑ p ∈ P, (M.submatrix id p).det * ∏ i, N (p i) i = _
  rw [← he]
  apply sum_congr rfl
  intro S hS
  rw [show (P.filter fun p => univ.image p=S) =
      (univ.filter fun p : J→I => Function.Injective p ∧ univ.image p=S) by rw [filter_filter]]
  exact fiber_permutation_sum M N S (mem_powersetCard.mp hS).2
end Binet

theorem denom_partition (x : I → K) (S : Finset I) (i : I) (hi : i∈S) :
    denom x i = (∏ j ∈ S.erase i, (x i-x j)) * ∏ j ∈ Sᶜ, (x i-x j) := by
  unfold denom
  have he : (univ : Finset I).erase i = S.erase i ∪ Sᶜ := by
    ext j
    simp only [mem_erase,mem_univ,and_true,mem_union,mem_compl]
    constructor
    · intro hj
      by_cases h : j∈S
      · exact Or.inl ⟨hj,h⟩
      · exact Or.inr h
    · rintro (⟨h,_⟩|h)
      · exact h
      · exact fun he => h (he.symm ▸ hi)
  rw [he,prod_union]
  exact disjoint_left.mpr fun j h1 h2 => (mem_compl.mp h2) (mem_erase.mp h1).2

theorem minor_term_cross (x η : I → K) (hx : Function.Injective x)
    (k : ℕ) (S : Finset I) (hS : S.card=k) :
    minorTerm (rectangularV x k * Matrix.diagonal (weight x η)) (rectangularV x k)ᵀ S =
      (-1:K)^(tri k)*signs η S/cross x S := by
  classical
  have hS' : S.card=Fintype.card (Fin k) := by simpa using hS
  let e : Fin k ≃ S := idxEquiv S hS'
  let f : Fin k → I := fun j => (e j).1
  let y : Fin k → K := x ∘ f
  have hf : Function.Injective f := fun a b h => e.injective (Subtype.ext h)
  have hy : Function.Injective y := hx.comp hf
  have hfS : (univ : Finset (Fin k)).image f = S := by
    ext i
    simp only [mem_image,mem_univ,true_and]
    constructor
    · rintro ⟨j,rfl⟩; exact (e j).2
    · intro hi; exact ⟨e.symm ⟨i,hi⟩,by simp [f]⟩
  unfold minorTerm
  rw [dif_pos hS']
  change (((rectangularV x k * Matrix.diagonal (weight x η)).submatrix id f).det) *
      (((rectangularV x k)ᵀ.submatrix f id).det) = _
  have hM : (rectangularV x k * Matrix.diagonal (weight x η)).submatrix id f =
      (Matrix.vandermonde y)ᵀ * Matrix.diagonal (weight x η ∘ f) := by
    ext a b
    simp [Matrix.submatrix_apply,Matrix.mul_diagonal,rectangularV,y,Matrix.vandermonde]
  have hN : (rectangularV x k)ᵀ.submatrix f id = Matrix.vandermonde y := rfl
  rw [hM,hN,Matrix.det_mul,Matrix.det_transpose,Matrix.det_diagonal]
  unfold weight
  simp only [Function.comp_apply,prod_div_distrib]
  have hnum : (∏ i, η (f i)) = signs η S := by
    unfold signs
    rw [← hfS,prod_image hf.injOn]
  rw [hnum]
  have hden (i : Fin k) : denom x (f i) = denom y i * ∏ j ∈ Sᶜ, (x (f i)-x j) := by
    rw [denom_partition x S (f i) (e i).2]
    congr 1
    unfold denom
    have hE : ((univ : Finset (Fin k)).erase i).image f = S.erase (f i) := by
      ext j
      simp only [mem_image,mem_erase,mem_univ,and_true]
      constructor
      · rintro ⟨l,hl,rfl⟩
        exact ⟨fun hh => hl (hf hh),(e l).2⟩
      · rintro ⟨hne,hmem⟩
        have hj : j ∈ (univ : Finset (Fin k)).image f := by rw [hfS]; exact hmem
        obtain ⟨l,_,rfl⟩ := mem_image.mp hj
        exact ⟨l,fun he => hne (by rw [he]),rfl⟩
    rw [← hE,prod_image hf.injOn]
    rfl
  have hdenprod : (∏ i, denom x (f i)) = (∏ i, denom y i)*cross x S := by
    simp only [hden,prod_mul_distrib]
    congr 1
    unfold cross
    rw [← hfS,prod_image hf.injOn]
  rw [hdenprod,paired_denominator_product y]
  have hd := Matrix.det_vandermonde_ne_zero_iff.mpr hy
  have hp : (-1:K)^(tri k)*(-1:K)^(tri k)=1 := by rw [← mul_pow]; simp
  have hpn : (-1:K)^(tri k) ≠ 0 := pow_ne_zero _ (by norm_num)
  have hcross : cross x S ≠ 0 := by
    unfold cross
    apply prod_ne_zero_iff.mpr
    intro i hi
    apply prod_ne_zero_iff.mpr
    intro j hj
    exact sub_ne_zero.mpr (fun h => (mem_compl.mp hj) ((hx h) ▸ hi))
  field_simp
  rw [pow_two,hp,mul_one]

theorem actual_hankel_minor_formula (x η : I → K) (hx : Function.Injective x) (k : ℕ) :
    (hankel x η k).det = complementaryMinor x η k := by
  rw [exact_hankel_gram,cauchy_binet]
  unfold complementaryMinor
  rw [mul_sum]
  simp only [Fintype.card_fin]
  apply sum_congr rfl
  intro S hS
  rw [minor_term_cross x η hx k S (mem_powersetCard.mp hS).2]
  ring
theorem actual_complement_identity (x η : I → K) (hx : Function.Injective x)
    (hη : ∀ i, η i = 1 ∨ η i = -1) (k : ℕ) (hk : k ≤ Fintype.card I) :
    (hankel x η (Fintype.card I-k)).det =
      ((-1:K)^(tri (Fintype.card I))*signs η univ)*(hankel x η k).det := by
  rw [actual_hankel_minor_formula x η hx,actual_hankel_minor_formula x η hx,complement_minor x η hη k hk]
theorem entire_forced_window (x η : I → K) (hx : Function.Injective x)
    (hη : ∀ i, η i=1 ∨ η i=(-1))
    (σ : K) (J : Finset I) (hs : ∀ i, η i=if i∈J then -σ else σ)
    (k : ℕ) (hm : J.card < k) (hk : k < Fintype.card I-J.card) :
    (hankel x η k).det = 0 := by
  by_cases h : 2*k ≤ Fintype.card I
  · exact forced_zero_small x η hx σ J hs k h hm
  · have h2 : 2*(Fintype.card I-k) ≤ Fintype.card I := by omega
    have h3 : J.card < Fintype.card I-k := by omega
    have hz := forced_zero_small x η hx σ J hs _ h2 h3
    have hc := actual_complement_identity x η hx hη (Fintype.card I-k) (by omega)
    rw [Nat.sub_sub_self (by omega : k ≤ Fintype.card I),hz,mul_zero] at hc
    exact hc
end PSTHankel
#print axioms PSTHankel.tri_add
#print axioms PSTHankel.cross_compl
#print axioms PSTHankel.signs_compl
#print axioms PSTHankel.cross_term_compl
#print axioms PSTHankel.complement_minor
#print axioms PSTHankel.denom_ne_zero
#print axioms PSTHankel.barycentric_zero
#print axioms PSTHankel.signed_reduced_moment
#print axioms PSTHankel.hankel_factor
#print axioms PSTHankel.rank_small
#print axioms PSTHankel.forced_zero_small
#print axioms PSTHankel.exact_hankel_gram
#print axioms PSTHankel.full_det_nonzero
#print axioms PSTHankel.paired_denominator_product
#print axioms PSTHankel.full_det_exact
#print axioms PSTHankel.det_column_choices
#print axioms PSTHankel.det_injective_choices
#print axioms PSTHankel.fiber_permutation_sum
#print axioms PSTHankel.cauchy_binet
#print axioms PSTHankel.denom_partition
#print axioms PSTHankel.minor_term_cross
#print axioms PSTHankel.actual_hankel_minor_formula
#print axioms PSTHankel.actual_complement_identity
#print axioms PSTHankel.entire_forced_window
