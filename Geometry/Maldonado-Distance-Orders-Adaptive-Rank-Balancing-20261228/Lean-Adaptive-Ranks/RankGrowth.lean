import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Ring

namespace RankBalance

def Bounded (A : Finset ℕ) (m : ℕ) : Prop := ∀ a∈A, 1≤a ∧ a≤m

theorem card_le_span (A : Finset ℕ) (hne : A.Nonempty) :
    A.card ≤ A.max' hne-A.min' hne+1 := by
  have hsub : A⊆Finset.Icc (A.min' hne) (A.max' hne) := by
    intro a ha
    exact Finset.mem_Icc.mpr ⟨Finset.min'_le _ _ ha,Finset.le_max' _ _ ha⟩
  have h := Finset.card_le_card hsub
  rw [Nat.card_Icc] at h
  have hm := Finset.min'_le A _ (Finset.max'_mem A hne)
  omega

theorem same_bin_span (T x y : ℕ) (hT : 0<T) (hxy : x≤y) (hbin : x/T=y/T) :
    y-x<T := by
  have hx := Nat.div_mul_le_self x T
  have hy : y < (y/T+1)*T := (Nat.div_lt_iff_lt_mul hT).mp (by omega)
  rw [hbin] at hx
  rw [Nat.add_mul,one_mul] at hy
  omega

theorem dense_bin_pair (k K T : ℕ) (A : Finset ℕ)
    (hk : 0<k) (hK : 0<K) (hT : 16*k≤T) (htop : T<k*K)
    (hsize : K≤2*A.card) (hA : Bounded A (k*K)) :
    ∃ u∈A, ∃ v∈A, u<v ∧ v-u≤T ∧ T≤16*k*(v-u) := by
  let m := k*K
  let B := m/T+1
  let fiber := fun j : ℕ => A.filter (fun a => a/T=j)
  have ht : 0<T := by omega
  have hB : 0<B := by dsimp [B]; exact Nat.zero_lt_succ _
  have hmaps : ∀ a∈A, a/T∈Finset.range B := by
    intro a ha
    apply Finset.mem_range.mpr
    have hle := Nat.div_le_div_right (hA a ha).2 (c := T)
    dsimp [B,m]
    omega
  obtain ⟨j,hj,hmax⟩ := Finset.exists_max_image (Finset.range B) (fun j => (fiber j).card)
    (Finset.nonempty_range_iff.mpr (Nat.ne_of_gt hB))
  have hcard : A.card≤(fiber j).card*B := by
    simpa only [Finset.card_range] using
      Finset.card_le_mul_card_image_of_maps_to hmaps (fiber j).card hmax
  have hfne : (fiber j).Nonempty := by
    by_contra h
    have hz : (fiber j).card=0 := Finset.card_eq_zero.mpr (Finset.not_nonempty_iff_eq_empty.mp h)
    rw [hz,zero_mul] at hcard
    omega
  let u := (fiber j).min' hfne
  let v := (fiber j).max' hfne
  have hu := Finset.min'_mem (fiber j) hfne
  have hv := Finset.max'_mem (fiber j) hfne
  change u∈fiber j at hu
  change v∈fiber j at hv
  have huA := (Finset.mem_filter.mp hu).1
  have hvA := (Finset.mem_filter.mp hv).1
  have huv : u≤v := Finset.min'_le (fiber j) v hv
  have hbin : u/T=v/T := ((Finset.mem_filter.mp hu).2).trans ((Finset.mem_filter.mp hv).2).symm
  have hd : v-u<T := same_bin_span T u v ht huv hbin
  have hspan : (fiber j).card≤v-u+1 := card_le_span (fiber j) hfne
  have hcard' : A.card≤(v-u+1)*B := hcard.trans (Nat.mul_le_mul_right _ hspan)
  have hBT : B*T≤2*m := by
    dsimp [B]
    rw [Nat.add_mul,one_mul]
    have hdiv := Nat.div_mul_le_self m T
    omega
  have h1 := Nat.mul_le_mul_right T hsize
  have h2 := Nat.mul_le_mul_left 2 (Nat.mul_le_mul_right T hcard')
  have h3 := Nat.mul_le_mul_left (2*(v-u+1)) hBT
  have hKT : K*T≤K*(4*k*(v-u+1)) := by
    calc
      K*T ≤ 2*A.card*T := h1
      _ ≤ 2*((v-u+1)*B*T) := by simpa [Nat.mul_assoc] using h2
      _ = (2*(v-u+1))*(B*T) := by ring
      _ ≤ (2*(v-u+1))*(2*m) := h3
      _ = K*(4*k*(v-u+1)) := by dsimp [m]; ring
  have hTd : T≤4*k*(v-u+1) := (Nat.le_of_mul_le_mul_left hKT hK)
  have hpos : 0<v-u := by
    by_contra h
    have he : v-u=0 := by omega
    rw [he,zero_add,mul_one] at hTd
    omega
  have hh : v-u+1≤2*(v-u) := by omega
  have h8 := hTd.trans (Nat.mul_le_mul_left (4*k) hh)
  have h16 : T≤16*k*(v-u) := by
    calc
      T≤4*k*(2*(v-u)) := h8
      _=8*k*(v-u) := by ring
      _≤16*k*(v-u) := by
        apply Nat.mul_le_mul_right
        omega
  exact ⟨u,huA,v,hvA,by omega,hd.le,h16⟩

end RankBalance

#print axioms RankBalance.Bounded
#print axioms RankBalance.card_le_span
#print axioms RankBalance.same_bin_span
#print axioms RankBalance.dense_bin_pair
