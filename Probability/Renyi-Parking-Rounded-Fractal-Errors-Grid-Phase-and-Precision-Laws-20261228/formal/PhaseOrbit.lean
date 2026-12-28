import Std

/-! Rational phase ratios for an integer base. -/
namespace Pixel

private theorem subset_bound {xs ys : List Nat} (nd : xs.Nodup) (h : xs ⊆ ys) :
    xs.length ≤ ys.length := by
  induction xs generalizing ys with
  | nil => simp
  | cons a t ih =>
    obtain ⟨notin,p⟩ := List.nodup_cons.mp nd
    have em : a ∈ ys := h (by simp)
    have hm : t ⊆ ys.erase a := by
      intro x hx
      have ne : x ≠ a := by rintro rfl; contradiction
      rw [List.mem_erase_of_ne ne]
      exact h (List.mem_cons_of_mem a hx)
    have hn := ih p hm
    rw [List.length_erase_of_mem em] at hn
    have hp : 0 < ys.length := List.length_pos_of_mem em
    rw [List.length_cons]
    omega

theorem repetition (q : Nat) (f : Nat → Nat) (h : ∀ j, f j < q) :
    ∃ i j, i < j ∧ j ≤ q ∧ f i = f j := by
  apply Classical.byContradiction
  intro bad
  have nd : ((List.range (q+1)).map f).Nodup := by
    unfold List.Nodup
    rw [List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ List.nodup_range
    intro i j hi hj neq eq
    rw [List.mem_range] at hi hj
    by_cases ij : i < j
    · exact bad ⟨i,j,ij,by omega,eq⟩
    · exact bad ⟨j,i,by omega,by omega,eq.symm⟩
  have hs : (List.range (q+1)).map f ⊆ List.range q := by
    intro x hx
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hx
    exact List.mem_range.mpr (h i)
  have c := subset_bound nd hs
  simp at c; omega

def coefficient (D B A : Int) (j : Nat) : Int := (A*B^j)%D

theorem coefficient_next (D B A : Int) (j : Nat) :
    coefficient D B A (j+1) = (coefficient D B A j * B)%D := by
  simp only [coefficient, Int.pow_succ, ← Int.mul_assoc]
  rw [Int.mul_emod (A*B^j) B, Int.mul_emod ((A*B^j)%D) B, Int.emod_emod]

theorem propagate {D B A : Int} {i j : Nat}
    (he : coefficient D B A i = coefficient D B A j) (k : Nat) :
    coefficient D B A (i+k) = coefficient D B A (j+k) := by
  induction k with
  | zero => exact he
  | succ k ih =>
    rw [← Nat.add_assoc,← Nat.add_assoc,coefficient_next,coefficient_next D B A (j+k),ih]

theorem orbit_period {D : Int} (hd : 0 < D) (B A : Int) :
    ∃ m t : Nat, 0 < t ∧ m+t ≤ D.toNat ∧
      ∀ j : Nat, m ≤ j → coefficient D B A (j+t) = coefficient D B A j := by
  have hn (k : Nat) : 0 ≤ coefficient D B A k :=
    Int.emod_nonneg _ (by omega)
  have hu (k : Nat) : coefficient D B A k < D :=
    Int.emod_lt_of_pos _ hd
  obtain ⟨i,j,lt,le,he⟩ := repetition D.toNat
    (fun k => (coefficient D B A k).toNat) (fun k => by change (coefficient D B A k).toNat < D.toNat; have := hu k; omega)
  have equal : coefficient D B A i = coefficient D B A j := by
    have a := hn i
    have b := hn j
    omega
  refine ⟨i,j-i,by omega,by omega,?_⟩
  intro k lk
  have ep := propagate equal (k-i)
  rw [show i+(k-i)=k by omega,show j+(k-i)=k+(j-i) by omega] at ep
  exact ep.symm

theorem coefficient_zero_iff (D B A : Int) (j : Nat) :
    coefficient D B A j = 0 ↔ D ∣ A * B^j := by
  exact Int.dvd_iff_emod_eq_zero.symm

theorem persist_zero {D B A : Int} {j : Nat}
    (h : coefficient D B A j = 0) (k : Nat) :
    coefficient D B A (j+k) = 0 := by
  induction k with
  | zero => exact h
  | succ k ih => rw [← Nat.add_assoc,coefficient_next,ih]; simp

theorem finite_lock_test {D : Int} (hd : 0 < D) (B A : Int) :
    (∃ j, coefficient D B A j = 0) ↔ coefficient D B A D.toNat = 0 := by
  constructor
  · rintro ⟨j,hj⟩
    obtain ⟨m,t,ht,l,per⟩ := orbit_period hd B A
    induction j using Nat.strongRecOn with
    | ind j ih =>
      by_cases h : j ≤ D.toNat
      · have := persist_zero hj (D.toNat-j)
        rw [show j+(D.toNat-j)=D.toNat by omega] at this
        exact this
      · apply ih (j-t) (by omega)
        rw [← per _ (by omega),show j-t+t=j by omega]
        exact hj
  · exact fun h => ⟨_,h⟩

end Pixel
