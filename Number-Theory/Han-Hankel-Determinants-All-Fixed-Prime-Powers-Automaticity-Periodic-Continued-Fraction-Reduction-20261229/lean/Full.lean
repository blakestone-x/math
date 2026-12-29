import Mathlib.Tactic
namespace BoundedMinorsFormal
open Finset Matrix
variable {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]

def masked (C : Matrix V V R) (S : Finset V) : Matrix V V R :=
  fun i j => if j∈S then C i j else (1 : Matrix V V R) i j

def principal (C : Matrix V V R) (S : Finset V) : Matrix S S R :=
  C.submatrix Subtype.val Subtype.val

theorem masked_prod (C : Matrix V V R) (S : Finset V) (σ : Equiv.Perm V) :
    (∏ i, masked C S (σ i) i) =
      (∏ i∈S, C (σ i) i)*(∏ i∈Sᶜ, (1 : Matrix V V R) (σ i) i) := by
  have hd : Disjoint S Sᶜ := Finset.disjoint_left.mpr (fun i hi hc => Finset.mem_compl.mp hc hi)
  have h := Finset.prod_union (f := fun i => masked C S (σ i) i) hd
  rw [Finset.union_compl] at h
  rw [h]
  congr 1
  · apply Finset.prod_congr rfl
    intro i hi
    simp [masked,hi]
  · apply Finset.prod_congr rfl
    intro i hi
    simp [masked,Finset.mem_compl.mp hi]

theorem determinant_masked_expansion (C : Matrix V V R) :
    ((1 : Matrix V V R)+C).det = ∑ S : Finset V, (masked C S).det := by
  classical
  simp only [Matrix.det_apply',Matrix.add_apply,masked_prod]
  simp_rw [add_comm ((1 : Matrix V V R) _ _), Fintype.prod_add,Finset.mul_sum]
  rw [Finset.sum_comm]

theorem masked_eq_principal (C : Matrix V V R) (S : Finset V) :
    (masked C S).det=(principal C S).det := by
  classical
  let e := Equiv.sumCompl (fun i : V => i∈S)
  have he : (masked C S).submatrix e e =
      Matrix.fromBlocks (principal C S) 0
        (C.submatrix (fun i : {i // i∉S} => i.val) (fun j : S => j.val))
        (1 : Matrix {i // i∉S} {i // i∉S} R) := by
    ext i j
    cases i with
    | inl i =>
      cases j with
      | inl j => simp [e,masked,principal,j.property]
      | inr j =>
        have hne : i.val ≠ j.val := fun h => j.property (h ▸ i.property)
        simp [e,masked,j.property,hne]
    | inr i =>
      cases j with
      | inl j => simp [e,masked,j.property]
      | inr j =>
        simp [e,masked,j.property,Matrix.one_apply,Subtype.ext_iff]
  rw [← Matrix.det_submatrix_equiv_self e (masked C S),he,Matrix.det_fromBlocks_zero₁₂,Matrix.det_one,mul_one]

theorem exact_principal_expansion (C : Matrix V V R) :
    ((1 : Matrix V V R)+C).det = ∑ S : Finset V,(principal C S).det := by
  rw [determinant_masked_expansion]
  exact Finset.sum_congr rfl (fun S _ => masked_eq_principal C S)

theorem row_product_dvd (A : Matrix V V R) (p : R) (S : Finset V)
    (h : ∀ i∈S, ∀ j,p∣A i j) (σ : Equiv.Perm V) :
    p^S.card ∣ ∏ i,A i (σ i) := by
  have hd := Finset.prod_dvd_prod_of_dvd
    (s := Finset.univ)
    (fun i => if i∈S then p else 1)
    (fun i => A i (σ i)) (by
      intro i hi
      by_cases hm : i∈S
      · simpa [hm] using h i hm (σ i)
      · simp [hm])
  have he : (∏ i : V, if i∈S then p else 1) = p^S.card := by
    rw [← Finset.prod_filter]
    have hS : Finset.univ.filter (fun i => i∈S)=S := by ext i; simp
    rw [hS,Finset.prod_const]
  rwa [he] at hd

theorem determinant_zero_many_rows (A : Matrix V V R) (p : R) (S : Finset V)
    (k : ℕ) (hk : k≤S.card) (hp : p^k=0)
    (h : ∀ i∈S,∀ j,p∣A i j) : A.det=0 := by
  rw [← Matrix.det_transpose A,Matrix.det_apply']
  apply Finset.sum_eq_zero
  intro σ hσ
  have hd := (pow_dvd_pow p hk).trans (row_product_dvd A p S h σ)
  rw [hp] at hd
  have hz := zero_dvd_iff.mp hd
  simp [Matrix.transpose_apply,hz]

omit [Fintype V] in
theorem principal_zero_many_rows (C : Matrix V V R) (p : R) (S T : Finset V)
    (k : ℕ) (hk : k≤(S∩T).card) (hp : p^k=0)
    (h : ∀ i∈T,∀ j,p∣C i j) : (principal C S).det=0 := by
  classical
  let U : Finset S := Finset.univ.filter (fun i => i.val∈T)
  have hu : U.card=(S∩T).card := by
    have he : U.map ⟨Subtype.val,Subtype.val_injective⟩ = S∩T := by
      ext i
      simp only [Finset.mem_map,Finset.mem_inter,U,Finset.mem_filter,Finset.mem_univ,true_and,Function.Embedding.coeFn_mk]
      constructor
      · rintro ⟨j,hj,rfl⟩; exact ⟨j.property,hj⟩
      · intro hi; exact ⟨⟨i,hi.1⟩,hi.2,rfl⟩
    rw [← he,Finset.card_map]
  apply determinant_zero_many_rows ((principal C S)) p U k (by rwa [hu]) hp
  intro i hi j
  exact h i.val (Finset.mem_filter.mp hi).2 j.val

theorem bounded_principal_expansion (C : Matrix V V R) (p : R) (T : Finset V)
    (k : ℕ) (hp : p^k=0) (h : ∀ i∈T,∀ j,p∣C i j) :
    ((1 : Matrix V V R)+C).det =
      ∑ S ∈ (Finset.univ : Finset (Finset V)).filter (fun S => (S∩T).card<k), (principal C S).det := by
  classical
  rw [exact_principal_expansion]
  symm
  apply Finset.sum_subset (Finset.filter_subset _ _)
  intro S hs hn
  have hk : k≤(S∩T).card := by
    have hnot : ¬ (S∩T).card<k := fun hlt => hn (Finset.mem_filter.mpr ⟨hs,hlt⟩)
    omega
  exact principal_zero_many_rows C p S T k hk hp h

theorem det_divisible_rows (A : Matrix V V R) (p : R) (S : Finset V)
    (h : ∀ i∈S,∀ j,p∣A i j) : p^S.card∣A.det := by
  rw [← Matrix.det_transpose A,Matrix.det_apply']
  apply Finset.dvd_sum
  intro σ hσ
  exact (row_product_dvd A p S h σ).trans (dvd_mul_left _ _)

theorem surviving_card_bound (S T : Finset V) (k : Nat) (h : (S∩T).card<k) :
    S.card≤k-1+(Tᶜ).card := by
  have hc := Finset.card_inter_add_card_sdiff S T
  have hd : S \ T ⊆ Tᶜ := by
    intro i hi
    exact mem_compl.mpr (mem_sdiff.mp hi).2
  have he := Finset.card_le_card hd
  omega

theorem bounded_card_expansion (C : Matrix V V R) (p : R) (T : Finset V)
    (k : ℕ) (hp : p^k=0) (h : ∀ i∈T,∀ j,p∣C i j) :
    ((1 : Matrix V V R)+C).det =
      ∑ S ∈ (Finset.univ : Finset (Finset V)).filter (fun S => S.card≤k-1+(Tᶜ).card), (principal C S).det := by
  rw [bounded_principal_expansion C p T k hp h]
  apply Finset.sum_subset
  · intro S hs
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,surviving_card_bound S T k (Finset.mem_filter.mp hs).2⟩
  · intro S hs hn
    have hk : k≤(S∩T).card := by
      have hnot : ¬(S∩T).card<k := fun hlt => hn (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hlt⟩)
      omega
    exact principal_zero_many_rows C p S T k hk hp h

theorem prime_power_bounded (p k : Nat) (C : Matrix V V (ZMod (p^k))) (T : Finset V)
    (h : ∀ i∈T,∀ j,(p:ZMod (p^k))∣C i j) :
    ((1 : Matrix V V (ZMod (p^k)))+C).det =
      ∑ S ∈ (Finset.univ : Finset (Finset V)).filter (fun S => S.card≤k-1+(Tᶜ).card), (principal C S).det := by
  apply bounded_card_expansion C _ T k _ h
  rw [← Nat.cast_pow]
  exact ZMod.natCast_self (p^k)

end BoundedMinorsFormal
#print axioms BoundedMinorsFormal.masked_prod
#print axioms BoundedMinorsFormal.determinant_masked_expansion
#print axioms BoundedMinorsFormal.masked_eq_principal
#print axioms BoundedMinorsFormal.exact_principal_expansion
#print axioms BoundedMinorsFormal.row_product_dvd
#print axioms BoundedMinorsFormal.determinant_zero_many_rows
#print axioms BoundedMinorsFormal.principal_zero_many_rows
#print axioms BoundedMinorsFormal.bounded_principal_expansion
#print axioms BoundedMinorsFormal.det_divisible_rows
#print axioms BoundedMinorsFormal.surviving_card_bound
#print axioms BoundedMinorsFormal.bounded_card_expansion
#print axioms BoundedMinorsFormal.prime_power_bounded
