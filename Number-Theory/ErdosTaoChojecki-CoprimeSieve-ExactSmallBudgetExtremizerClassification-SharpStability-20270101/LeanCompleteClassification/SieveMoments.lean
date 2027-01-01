import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic
open scoped BigOperators
open Finset
namespace Erdos783
noncomputable section
def mass (A : Finset ℕ) : ℝ := ∑ a ∈ A, (a:ℝ)⁻¹
def active (A : Finset ℕ) (m : ℕ) : Finset ℕ := A.filter (· ∣ m)
def sample (N : ℕ) : Finset ℕ := Ioc 0 N
def moment (A : Finset ℕ) (N j : ℕ) : ℝ :=
  (∑ m ∈ sample N, ((active A m).card.choose j:ℝ)) / N
def uncovered (A : Finset ℕ) (N : ℕ) : ℝ :=
  ((sample N).filter (fun m => active A m = ∅)).card / (N:ℝ)
def deficit (A : Finset ℕ) (N : ℕ) (C : ℝ) : ℝ :=
  uncovered A N - (1-C)
def joint (N : ℕ) (S : Finset ℕ) : ℝ := ((N / ∏ a ∈ S, a : ℕ):ℝ) / N
def overlap (A : Finset ℕ) (N : ℕ) : ℝ :=
  (∑ m ∈ sample N, (((active A m).card - 1 : ℕ):ℝ)) / N
theorem product_dvd_iff (S : Finset ℕ) (h : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → a.Coprime b)
    (m : ℕ) : (∏ a ∈ S, a) ∣ m ↔ ∀ a ∈ S, a ∣ m := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | @insert a S ha ih =>
    rw [Finset.prod_insert ha]
    have hc : a.Coprime (∏ b ∈ S, b) := by
      exact Nat.Coprime.prod_right (fun b hb => h a (mem_insert_self _ _) b (mem_insert_of_mem hb) (by aesop))
    rw [show a * (∏ b ∈ S, b) ∣ m ↔ a ∣ m ∧ (∏ b ∈ S, b) ∣ m from
      ⟨fun H => ⟨dvd_trans (dvd_mul_right _ _) H,dvd_trans (dvd_mul_left _ _) H⟩,
        fun H => hc.mul_dvd_of_dvd_of_dvd H.1 H.2⟩,
      ih (fun x hx y hy hxy => h x (mem_insert_of_mem hx) y (mem_insert_of_mem hy) hxy)]
    simp
theorem active_subset_product (A S : Finset ℕ) (m : ℕ) (hS : S ⊆ A)
    (h : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → a.Coprime b) :
    S ⊆ active A m ↔ (∏ a ∈ S, a) ∣ m := by
  rw [product_dvd_iff S (fun a ha b hb => h a (hS ha) b (hS hb))]
  simp only [active, subset_iff, mem_filter]
  exact ⟨fun H a ha => (H ha).2, fun H a ha => ⟨hS ha,H a ha⟩⟩
theorem joint_count (A S : Finset ℕ) (N : ℕ) (hS : S ⊆ A)
    (h : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → a.Coprime b) :
    ((sample N).filter (fun m => S ⊆ active A m)).card = N / ∏ a ∈ S, a := by
  classical
  unfold sample
  rw [show (Ioc 0 N).filter (fun m => S ⊆ active A m) =
      (Ioc 0 N).filter (fun m => (∏ a ∈ S, a) ∣ m) by
    ext m; simp [active_subset_product A S m hS h]]
  exact Nat.Ioc_filter_dvd_card_eq_div N _
theorem bonferroni (x : ℕ) :
    (x.choose 2:ℝ) - (x.choose 3:ℝ) ≤ ((x-1:ℕ):ℝ) := by
  by_cases hx : x≤4
  · interval_cases x <;> norm_num [Nat.choose]
  have h := Nat.choose_mul (n:=x) (k:=3) (s:=2) (by omega)
  norm_num at h
  have h' : (x.choose 3:ℝ)*3 = (x.choose 2:ℝ)*((x:ℝ)-2) := by
    have H := congrArg (fun n : ℕ => (n:ℝ)) h
    push_cast [Nat.cast_sub (by omega : 2≤x)] at H
    exact H 
  have hp : 0 ≤ (x.choose 2:ℝ) := by positivity
  have h5 : (5:ℝ) ≤ x := by exact_mod_cast (show 5≤x by omega)
  have := mul_nonneg hp (show 0 ≤ (x:ℝ)-5 by linarith)
  linarith [show 0 ≤ ((x-1:ℕ):ℝ) by positivity]
theorem moment_joint (A : Finset ℕ) (N j : ℕ)
    (h : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → a.Coprime b) :
    moment A N j = ∑ S ∈ A.powersetCard j, joint N S := by
  classical
  unfold moment joint
  rw [← sum_div]
  congr 1
  calc
    _ = ∑ m ∈ sample N, ∑ S ∈ A.powersetCard j, if S ⊆ active A m then (1:ℝ) else 0 := by
      apply sum_congr rfl
      intro m hm
      rw [← card_powersetCard, ← sum_filter, sum_const, nsmul_eq_mul, mul_one]
      congr 1
      apply congrArg card
      ext S
      simp only [mem_powersetCard, mem_filter]
      have hh : active A m ⊆ A := filter_subset _ _
      exact ⟨fun H => ⟨⟨H.1.trans hh,H.2⟩,H.1⟩, fun H => ⟨H.2,H.1.2⟩⟩
    _ = ∑ S ∈ A.powersetCard j, ∑ m ∈ sample N, if S ⊆ active A m then (1:ℝ) else 0 := sum_comm
    _ = _ := by
      apply sum_congr rfl
      intro S hs
      rw [← sum_filter, sum_const, nsmul_eq_mul, mul_one, joint_count A S N (mem_powersetCard.1 hs).1 h]
theorem joint_insert_le (N : ℕ) (S : Finset ℕ) (a : ℕ) (ha : a ∉ S) (hp : 0<a) :
    joint N (insert a S) ≤ joint N S * (a:ℝ)⁻¹ := by
  unfold joint
  rw [prod_insert ha, Nat.mul_comm, ← Nat.div_div_eq_div_mul]
  have h : ((N / ∏ b ∈ S,b) / a)*a ≤ N / ∏ b ∈ S,b := Nat.div_mul_le_self _ _
  have hf : (((N / ∏ b ∈ S,b) / a:ℕ):ℝ) ≤ ((N / ∏ b ∈ S,b:ℕ):ℝ)/(a:ℝ) := by
    apply (le_div_iff₀ (by exact_mod_cast hp)).2
    exact_mod_cast h
  calc
    _ ≤ (((N / ∏ b ∈ S,b:ℕ):ℝ)/(a:ℝ)) / N :=
      div_le_div_of_nonneg_right hf (by positivity)
    _ = _ := by ring
theorem extensions_sum (A : Finset ℕ) (j : ℕ) (f : Finset ℕ → ℝ) :
    (∑ S ∈ A.powersetCard j, ∑ a ∈ A \ S, f (insert a S)) =
      (j+1:ℕ) * ∑ T ∈ A.powersetCard (j+1), f T := by
  classical
  calc
    _ = ∑ S ∈ A.powersetCard j, ∑ T ∈ A.powersetCard (j+1), if S ⊆ T then f T else 0 := by
      apply sum_congr rfl
      intro S hs
      rw [← sum_filter]
      apply sum_bij (fun a ha => insert a S)
      · intro a ha
        have ha' := mem_sdiff.1 ha
        exact mem_filter.2 ⟨mem_powersetCard.2 ⟨insert_subset ha'.1 (mem_powersetCard.1 hs).1,
          by rw [card_insert_of_notMem ha'.2,(mem_powersetCard.1 hs).2]⟩,subset_insert _ _⟩
      · intro a ha b hb hab
        have hh : a ∈ insert b S := hab ▸ mem_insert_self _ _
        exact (mem_insert.1 hh).resolve_right (mem_sdiff.1 ha).2
      · intro T ht
        obtain ⟨ht, hst⟩ := mem_filter.1 ht
        have hcard : (T \ S).card = 1 := by
          rw [card_sdiff_of_subset hst,(mem_powersetCard.1 ht).2,(mem_powersetCard.1 hs).2]
          omega
        obtain ⟨a,ha⟩ := card_eq_one.1 hcard
        have ha' : a ∈ T \ S := by rw [ha]; simp
        refine ⟨a,mem_sdiff.2 ⟨(mem_powersetCard.1 ht).1 (mem_sdiff.1 ha').1,(mem_sdiff.1 ha').2⟩,?_⟩
        rw [← singleton_union, ← ha, sdiff_union_of_subset hst]
      · intro a ha
        rfl
    _ = ∑ T ∈ A.powersetCard (j+1), ∑ S ∈ A.powersetCard j, if S ⊆ T then f T else 0 := sum_comm
    _ = _ := by
      rw [mul_sum]
      apply sum_congr rfl
      intro T ht
      rw [← sum_filter, sum_const, nsmul_eq_mul]
      have he : (A.powersetCard j).filter (· ⊆ T) = T.powersetCard j := by
        ext S
        simp only [mem_filter,mem_powersetCard]
        exact ⟨fun H => ⟨H.2,H.1.2⟩,fun H => ⟨⟨H.1.trans (mem_powersetCard.1 ht).1,H.2⟩,H.1⟩⟩
      rw [he,card_powersetCard,(mem_powersetCard.1 ht).2,Nat.choose_succ_self_right]
theorem moment_three_bound (A : Finset ℕ) (N : ℕ)
    (h : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → a.Coprime b)
    (hp : ∀ a ∈ A, 0<a) :
    3 * moment A N 3 ≤ mass A * moment A N 2 := by
  rw [moment_joint A N 3 h, moment_joint A N 2 h]
  have he := extensions_sum A 2 (joint N)
  norm_num at he
  rw [← he]
  unfold mass
  rw [mul_comm, sum_mul]
  apply sum_le_sum
  intro S hs
  calc
    _ ≤ ∑ a ∈ A \ S, joint N S * (a:ℝ)⁻¹ := by
      apply sum_le_sum
      intro a ha
      exact joint_insert_le N S a (mem_sdiff.1 ha).2 (hp a (mem_sdiff.1 ha).1)
    _ ≤ ∑ a ∈ A, joint N S * (a:ℝ)⁻¹ := by
      apply sum_le_sum_of_subset_of_nonneg sdiff_subset
      intro a ha _
      unfold joint
      positivity
    _ = _ := by rw [mul_sum]
theorem overlap_bound (A : Finset ℕ) (N : ℕ) :
    moment A N 2 - moment A N 3 ≤ overlap A N := by
  unfold moment overlap
  rw [← sub_div, ← sum_sub_distrib]
  exact div_le_div_of_nonneg_right (sum_le_sum fun m hm => bonferroni _) (by positivity)
theorem moment_one_le_mass (A : Finset ℕ) (N : ℕ)
    (h : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → a.Coprime b)
    (hp : ∀ a ∈ A, 0<a) (hN : 0<N) :
    moment A N 1 ≤ mass A := by
  rw [moment_joint A N 1 h,powersetCard_one, sum_map]
  unfold mass
  apply sum_le_sum
  intro a ha
  change joint N {a} ≤ (a:ℝ)⁻¹
  unfold joint
  rw [prod_singleton]
  have h' : ((N/a:ℕ):ℝ)*(a:ℝ) ≤ N := by exact_mod_cast Nat.div_mul_le_self N a
  apply (div_le_iff₀ (by exact_mod_cast hN)).2
  have H := (le_div_iff₀ (by exact_mod_cast hp a ha : 0<(a:ℝ))).2 h'
  simpa [div_eq_mul_inv,mul_comm] using H
theorem exact_deficit (A : Finset ℕ) (N : ℕ) (C : ℝ) (hN : 0<N) :
    deficit A N C = (C-mass A)+(mass A-moment A N 1)+overlap A N := by
  classical
  unfold deficit uncovered moment overlap
  have hN' : (N:ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  have h : ∑ m ∈ sample N, ((active A m).card.choose 1:ℝ) =
      (∑ m ∈ sample N, (((active A m).card-1:ℕ):ℝ)) +
        (N:ℝ) - (((sample N).filter (fun m => active A m = ∅)).card:ℝ) := by
    have he : (N:ℝ) = ∑ m ∈ sample N, (1:ℝ) := by simp [sample]
    have hf : (((sample N).filter (fun m => active A m = ∅)).card:ℝ) =
      ∑ m ∈ (sample N).filter (fun m => active A m = ∅), (1:ℝ) := by simp
    rw [he, ← sum_add_distrib, hf, sum_filter, ← sum_sub_distrib]
    apply sum_congr rfl
    intro m hm
    rw [Nat.choose_one_right]
    by_cases H : active A m = ∅
    · simp [H]
    · simp only [H,if_false,sub_zero]
      have hc : 1≤(active A m).card := card_pos.2 (nonempty_iff_ne_empty.2 H)
      rw [Nat.cast_sub hc]
      push_cast
      ring
  rw [h]
  field_simp
  ring
theorem main_pair_deficit (A : Finset ℕ) (N : ℕ) (C : ℝ)
    (h : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → a.Coprime b)
    (hp : ∀ a ∈ A, 0<a) (hN : 0<N) (hC : mass A≤C) (hC3 : C<3) :
    0 ≤ deficit A N C ∧ C-deficit A N C≤mass A ∧
      moment A N 2≤deficit A N C/(1-C/3) := by
  have h0 : 0≤overlap A N := by unfold overlap; positivity
  have h1 : 0≤moment A N 2 := by unfold moment; positivity
  have h2 := moment_one_le_mass A N h hp hN
  have h3 := moment_three_bound A N h hp
  have h4 := overlap_bound A N
  have h5 := exact_deficit A N C hN
  have h6 := mul_le_mul_of_nonneg_right hC h1
  refine ⟨by linarith,by linarith,(le_div_iff₀ (by linarith : 0<1-C/3)).2 ?_⟩
  nlinarith
def pairMass (A : Finset ℕ) (N : ℕ) : ℝ :=
  ∑ S ∈ (A.powersetCard 2).filter (fun S => (∏ a ∈ S,a)≤N),
    ((∏ a ∈ S,a:ℕ):ℝ)⁻¹
end
end Erdos783

#print axioms Erdos783.mass
#print axioms Erdos783.active
#print axioms Erdos783.sample
#print axioms Erdos783.moment
#print axioms Erdos783.uncovered
#print axioms Erdos783.deficit
#print axioms Erdos783.joint
#print axioms Erdos783.overlap
#print axioms Erdos783.product_dvd_iff
#print axioms Erdos783.active_subset_product
#print axioms Erdos783.joint_count
#print axioms Erdos783.bonferroni
#print axioms Erdos783.moment_joint
#print axioms Erdos783.joint_insert_le
#print axioms Erdos783.extensions_sum
#print axioms Erdos783.moment_three_bound
#print axioms Erdos783.overlap_bound
#print axioms Erdos783.moment_one_le_mass
#print axioms Erdos783.exact_deficit
#print axioms Erdos783.main_pair_deficit
#print axioms Erdos783.pairMass
