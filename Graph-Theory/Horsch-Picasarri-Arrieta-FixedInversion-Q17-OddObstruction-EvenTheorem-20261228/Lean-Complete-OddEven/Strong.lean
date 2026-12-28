import Odd

namespace FixedInversion
open Finset
open scoped BigOperators
variable {V : Type*} [Fintype V] [DecidableEq V]

theorem equal_degrees_cut (T : Tour V) (h : ∀ x, T.out x=T.inc x) (S : Finset V) :
    T.cutOut S = T.cutIn S := by
  have hout : ∑ x ∈ S, T.out x = T.cutOut S+∑ x ∈ S, ∑ y ∈ S, bit (T.arc x y) := by
    unfold Tour.out Tour.cutOut
    simp_rw [←sum_compl_add_sum S,sum_add_distrib]
  have hin : ∑ x ∈ S, T.inc x = T.cutIn S+∑ x ∈ S, ∑ y ∈ S, bit (T.arc y x) := by
    unfold Tour.inc Tour.cutIn
    simp_rw [←sum_compl_add_sum S,sum_add_distrib]
  have he : ∑ x ∈ S, ∑ y ∈ S, bit (T.arc y x) = ∑ x ∈ S, ∑ y ∈ S, bit (T.arc x y) :=
    sum_comm
  rw [he] at hin
  simp_rw [h] at hout
  omega

theorem regular_strong (T : Tour V) (k : ℕ) (hn : Fintype.card V=2*k+1) (h : ∀ x, T.out x=k) :
    T.strong k := by
  have he (x : V) : T.out x=T.inc x := by
    have hh := degree_sum T x
    rw [hn,h x] at hh
    rw [h x]
    omega
  intro S hS hSc
  have hc := cut_total T S
  have hm := cut_min S hS hSc
  have hec := equal_degrees_cut T he S
  rw [hn] at hm
  omega

theorem cyclic_strong (k : ℕ) : (cyclic k).strong k :=
  regular_strong (cyclic k) k (by simp) (cyclic_out k)

theorem cut_sub_out (T : Tour V) (S A B : Finset V) (ha : A ⊆ S) (hb : B ⊆ Sᶜ) :
    ∑ x ∈ A, ∑ y ∈ B, bit (T.arc x y) ≤ T.cutOut S := by
  unfold Tour.cutOut
  calc
    _ ≤ ∑ x ∈ A, ∑ y ∈ Sᶜ, bit (T.arc x y) :=
      sum_le_sum (fun x _ => sum_le_sum_of_subset_of_nonneg hb (fun _ _ _ => Nat.zero_le _))
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg ha (fun _ _ _ => Nat.zero_le _)

theorem cut_sub_in (T : Tour V) (S A B : Finset V) (ha : A ⊆ S) (hb : B ⊆ Sᶜ) :
    ∑ x ∈ A, ∑ y ∈ B, bit (T.arc y x) ≤ T.cutIn S := by
  unfold Tour.cutIn
  calc
    _ ≤ ∑ x ∈ A, ∑ y ∈ Sᶜ, bit (T.arc y x) :=
      sum_le_sum (fun x _ => sum_le_sum_of_subset_of_nonneg hb (fun _ _ _ => Nat.zero_le _))
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg ha (fun _ _ _ => Nat.zero_le _)

theorem complement_cut (T : Tour V) (S : Finset V) :
    T.cutOut S = T.cutIn Sᶜ ∧ T.cutIn S = T.cutOut Sᶜ := by
  unfold Tour.cutOut Tour.cutIn
  rw [compl_compl]
  exact ⟨sum_comm,sum_comm⟩

variable {W : Type*} [Fintype W] [DecidableEq W]

theorem extension_strong (T : Tour (V ⊕ W)) (C : Tour V) (k : ℕ)
    (hc : C.strong k)
    (hcore : ∀ x y, T.arc (.inl x) (.inl y)=C.arc x y)
    (hout : ∀ w : W, k ≤ ∑ v : V, bit (T.arc (.inr w) (.inl v)))
    (hin : ∀ w : W, k ≤ ∑ v : V, bit (T.arc (.inl v) (.inr w))) :
    T.strong k := by
  classical
  have hcorner (S : Finset (V ⊕ W)) (hS : S.Nonempty) (hC : ∀ v : V, Sum.inl v∉S) :
      k ≤ T.cutOut S ∧ k ≤ T.cutIn S := by
    obtain ⟨x,hx⟩ := hS
    cases x with
    | inl x => exact (hC x hx).elim
    | inr w =>
      have hs : ({Sum.inr w} : Finset (V ⊕ W)) ⊆ S := singleton_subset_iff.mpr hx
      let U : Finset (V ⊕ W) := univ.image Sum.inl
      have hu : U ⊆ Sᶜ := by
        intro y hy
        obtain ⟨v,_,rfl⟩ := mem_image.mp hy
        exact mem_compl.mpr (hC v)
      have ho := cut_sub_out T S {Sum.inr w} U hs hu
      have hi := cut_sub_in T S {Sum.inr w} U hs hu
      simp only [sum_singleton,U,sum_image (fun _ _ _ _ h => Sum.inl.inj h)] at ho hi
      exact ⟨(hout w).trans ho,(hin w).trans hi⟩
  intro S hS hSc
  let A : Finset V := univ.filter (fun x => Sum.inl x∈S)
  by_cases ha : A.Nonempty
  · by_cases hb : Aᶜ.Nonempty
    · have hA : A.image Sum.inl ⊆ S := by
        intro x hx
        obtain ⟨v,hv,rfl⟩ := mem_image.mp hx
        exact (mem_filter.mp hv).2
      have hB : (Aᶜ).image Sum.inl ⊆ Sᶜ := by
        intro x hx
        obtain ⟨v,hv,rfl⟩ := mem_image.mp hx
        apply mem_compl.mpr
        intro h
        exact (mem_compl.mp hv) (mem_filter.mpr ⟨mem_univ _,h⟩)
      have ho := cut_sub_out T S (A.image Sum.inl) ((Aᶜ).image Sum.inl) hA hB
      have hi := cut_sub_in T S (A.image Sum.inl) ((Aᶜ).image Sum.inl) hA hB
      simp only [sum_image (fun _ _ _ _ h => Sum.inl.inj h),hcore] at ho hi
      exact ⟨(hc A ha hb).1.trans ho,(hc A ha hb).2.trans hi⟩
    · have hh (v : V) : Sum.inl v∉Sᶜ := by
        intro hv
        apply hb
        refine ⟨v,mem_compl.mpr ?_⟩
        intro h
        exact (mem_compl.mp hv) ((mem_filter.mp h).2)
      have hc' := hcorner Sᶜ hSc hh
      have he := complement_cut T S
      exact ⟨he.1 ▸ hc'.2,he.2 ▸ hc'.1⟩
  · apply hcorner S hS
    intro v hv
    exact ha ⟨v,mem_filter.mpr ⟨mem_univ _,hv⟩⟩

#print axioms equal_degrees_cut
#print axioms regular_strong
#print axioms cyclic_strong
#print axioms cut_sub_out
#print axioms cut_sub_in
#print axioms complement_cut
#print axioms extension_strong

end FixedInversion
