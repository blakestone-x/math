import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! A primitive-root difference set in ℤ/(p−1) × ℤ/p, written with integer
representatives in its first component. Two small digit sets repair the axes. -/

namespace Lewis
open Finset

private theorem axis (b : ℕ) (hb : 0 < b) :
    ∃ A : Finset ℤ, A.card ≤ 2*b ∧ 0 ∈ A ∧
      ∀ z : ℤ, 0 ≤ z → z < (b : ℤ)^2 → ∃ a ∈ A, ∃ c ∈ A, a-c=z := by
  let I := Ico (0 : ℤ) b
  let f : ℤ → ℤ := fun i => -((b : ℤ)*i)
  have hi : I.card = b := by simp [I, Int.card_Ico]
  refine ⟨I ∪ I.image f, (card_union_le _ _).trans ?_, ?_, ?_⟩
  · have h : (I.image f).card ≤ I.card := card_image_le
    omega
  · exact mem_union.mpr (.inl (mem_Ico.mpr ⟨le_rfl, by omega⟩))
  · intro z hz hl
    have h : 0 < (b : ℤ) := by omega
    have hr : z%(b : ℤ) ∈ I :=
      mem_Ico.mpr ⟨Int.emod_nonneg _ h.ne', Int.emod_lt_of_pos _ h⟩
    have hq : z/(b : ℤ) ∈ I :=
      mem_Ico.mpr ⟨Int.ediv_nonneg hz h.le,
        (Int.ediv_lt_iff_lt_mul h).mpr (by rwa [← sq])⟩
    refine ⟨_,mem_union.mpr (.inl hr),_,mem_union.mpr (.inr (mem_image_of_mem f hq)),?_⟩
    simpa only [f, sub_neg_eq_add] using Int.emod_add_mul_ediv z b

private theorem mod_translation (r s n : ℤ) : ((r+s)%n-s-r)%n = 0 := by
  have h : (r+s)%n-s-r = n*(-((r+s)/n)) := by
    linear_combination Int.emod_add_mul_ediv (r+s) n
  exact Int.emod_eq_zero_of_dvd ⟨_,h⟩

theorem special (p b : ℕ) [Fact (Nat.Prime p)] (hp : 3 ≤ p) (hb : p ≤ b^2) :
    ∃ (f : ℤ → ZMod p) (S : Finset (ℤ × ZMod p)),
      S.card ≤ p+4*b+4 ∧ ((0 : ℤ), (0 : ZMod p)) ∈ S ∧
      (∀ x : ℤ, 0 ≤ x → x < (p:ℤ)-1 → (x,f x) ∈ S) ∧
      (∀ z : ZMod p, z ≠ 0 → ∃ x : ℤ, 0 ≤ x ∧ x < (p:ℤ)-1 ∧ f x = z) ∧
      (∀ u : ℤ, ∀ z : ZMod p, ∃ x ∈ S, ∃ y ∈ S,
        (x.1-y.1-u) % ((p:ℤ)-1) = 0 ∧ x.2-y.2 = z) := by
  obtain ⟨g,hg⟩ := IsCyclic.exists_generator (α := (ZMod p)ˣ)
  let n := (p : ℤ)-1
  have hn : 0 < n := by unfold n; omega
  have ho : (orderOf g : ℤ) = n := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hg, Nat.card_units, Nat.card_eq_fintype_card,
      ZMod.card]
    unfold n
    omega
  let f : ℤ → ZMod p := fun x => ↑(g ^ x)
  have hf (r : ℤ) : f (r%n) = f r := by
    unfold f
    rw [← ho, zpow_mod_orderOf]
  have full (z : ZMod p) (hz : z ≠ 0) :
      ∃ x : ℤ, 0 ≤ x ∧ x < n ∧ f x = z := by
    obtain ⟨r,hr⟩ := hg (Units.mk0 z hz)
    refine ⟨r%n, Int.emod_nonneg _ hn.ne', Int.emod_lt_of_pos _ hn, ?_⟩
    rw [hf]
    exact congrArg Units.val hr
  have hb' : (p : ℤ) ≤ (b : ℤ)^2 := by exact_mod_cast hb
  have bpos : 0 < b := by
    by_contra! h
    have he : b = 0 := by omega
    rw [he] at hb
    norm_num at hb
    omega
  obtain ⟨A,ha,hzero,hA⟩ := axis b bpos
  let H := A.image (fun x => (x, (0 : ZMod p)))
  let V := A.image (fun x : ℤ => ((0 : ℤ), (x : ZMod p)))
  let I := Ico (0 : ℤ) n
  let G := I.image (fun x => (x, f x))
  let S := G ∪ (H ∪ V)
  have hor (a : ℤ) (h : a ∈ A) : (a, (0 : ZMod p)) ∈ S :=
    mem_union.mpr (.inr (mem_union.mpr (.inl (mem_image_of_mem _ h))))
  have ver (a : ℤ) (h : a ∈ A) : ((0 : ℤ), (a : ZMod p)) ∈ S :=
    mem_union.mpr (.inr (mem_union.mpr (.inr (mem_image_of_mem _ h))))
  have graph (a : ℤ) (h : 0 ≤ a) (h' : a < n) : (a,f a) ∈ S :=
    mem_union.mpr (.inl (mem_image_of_mem _ (mem_Ico.mpr ⟨h,h'⟩)))
  refine ⟨f,S,?_,hor 0 hzero,graph,full,?_⟩
  · have h1 : H.card ≤ A.card := card_image_le
    have h2 : V.card ≤ A.card := card_image_le
    have h3 : G.card ≤ I.card := card_image_le
    have h4 : I.card ≤ p := by simp only [I,Int.card_Ico,n]; omega
    have h5 := card_union_le H V
    exact (card_union_le G (H ∪ V)).trans (by omega)
  intro u z
  have hmul : 0 ≤ u%n := Int.emod_nonneg _ hn.ne'
  have hlt : u%n < n := Int.emod_lt_of_pos _ hn
  by_cases hz : z = 0
  · obtain ⟨a,ha',c,hc',he⟩ := hA (u%n) hmul (by unfold n at *; omega)
    refine ⟨_,hor _ ha',_,hor _ hc',?_,by simp [hz]⟩
    change (a-c-u)%n = 0
    rw [he]
    simpa only [add_zero, sub_zero] using mod_translation u 0 n
  by_cases hu : u%n = 0
  · obtain ⟨a,ha',c,hc',he⟩ := hA z.val (by omega) (by have := z.val_lt; omega)
    refine ⟨_,ver _ ha',_,ver _ hc',?_,?_⟩
    · change (0-0-u)%n = 0
      rw [sub_self, zero_sub]
      exact Int.emod_eq_zero_of_dvd (dvd_neg.mpr (Int.dvd_iff_emod_eq_zero.mpr hu))
    · change (a : ZMod p)-(c : ZMod p) = z
      rw [← Int.cast_sub, he, Int.cast_natCast, ZMod.natCast_zmod_val]
  have hne : f u - 1 ≠ 0 := by
    intro he
    have h1 : g^u = 1 := Units.ext (sub_eq_zero.mp he)
    apply hu
    rw [← ho]
    exact Int.emod_eq_zero_of_dvd (orderOf_dvd_iff_zpow_eq_one.mpr h1)
  obtain ⟨s,hs,hs',hsz⟩ := full (z/(f u-1)) (div_ne_zero hz hne)
  refine ⟨_,graph ((u+s)%n) (Int.emod_nonneg _ hn.ne') (Int.emod_lt_of_pos _ hn),
    _,graph s hs hs',mod_translation u s n,?_⟩
  change f ((u+s)%n)-f s = z
  have he : f (u+s) = f u * f s := by simp only [f, zpow_add, Units.val_mul]
  rw [hf, he, ← sub_one_mul, hsz, mul_div_cancel₀ _ hne]

#print axioms special
end Lewis
