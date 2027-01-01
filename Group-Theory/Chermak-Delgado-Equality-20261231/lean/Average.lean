import Roots
import Mathlib.Data.ZMod.Units

open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {m d : ℕ} [NeZero m]

def fixedDiv {m : ℕ} (u : (ZMod m)ˣ) : ℕ :=
  m.gcd ((u : ZMod m) - 1).val

omit [NeZero m] in
theorem fixed_dvd (u : (ZMod m)ˣ) : fixedDiv u ∣ m := Nat.gcd_dvd_left _ _

theorem units_weight (hd : d ∣ m) :
    (∑ u : (ZMod m)ˣ, if d ∣ fixedDiv u then d.totient else 0) = m.totient := by
  letI : NeZero d := ⟨(Nat.pos_of_dvd_of_pos hd (NeZero.pos m)).ne'⟩
  let f := ZMod.unitsMap hd
  have eq : (univ.filter (fun u : (ZMod m)ˣ => d ∣ fixedDiv u) : Set (ZMod m)ˣ) =
      (f.ker : Set (ZMod m)ˣ) := by
    ext u
    rw [mem_coe,mem_filter,and_iff_right (mem_univ _),fixedDiv,Nat.dvd_gcd_iff,and_iff_right hd,
      ← CharP.cast_eq_zero_iff (ZMod d) d, ZMod.natCast_val,← ZMod.castHom_apply (h := hd),
      map_sub,map_one,sub_eq_zero]
    change (↑(f u) : ZMod d) = 1 ↔ f u = 1
    exact ⟨fun h => Units.ext h, fun h => by rw [h]; rfl⟩
  have card : Nat.card f.ker = (univ.filter (fun u : (ZMod m)ˣ => d ∣ fixedDiv u)).card := by
    change Nat.card (f.ker : Set (ZMod m)ˣ) = _
    rw [← eq,coe_sort_coe,Nat.card_eq_fintype_card,Fintype.card_coe]
  have h := f.ker.card_mul_index
  rw [index_ker, MonoidHom.range_eq_top.mpr (ZMod.unitsMap_surjective hd),
    card_top,card,Nat.card_eq_fintype_card,Nat.card_eq_fintype_card,
    ZMod.card_units_eq_totient,ZMod.card_units_eq_totient] at h
  rw [← sum_filter,sum_const,smul_eq_mul,h]

theorem divisor_average (m : ℕ) [NeZero m] :
    (∑ u : (ZMod m)ˣ, fixedDiv u) = tau m * m.totient := by
  have sum (u : (ZMod m)ˣ) :
      fixedDiv u = ∑ d ∈ m.divisors, if d ∣ fixedDiv u then d.totient else 0 := by
    have eq : m.divisors.filter (fun d => d ∣ fixedDiv u) = (fixedDiv u).divisors := by
      ext d
      have pos := Nat.pos_of_dvd_of_pos (fixed_dvd u) (NeZero.pos m)
      rw [mem_filter,Nat.mem_divisors,Nat.mem_divisors,and_iff_left pos.ne']
      exact and_iff_right_of_imp (fun h => ⟨h.trans (fixed_dvd u),NeZero.ne _⟩)
    rw [← sum_filter,eq,Nat.sum_totient]
  rw [sum_congr rfl (fun u _ => sum u),sum_comm]
  exact sum_const_nat (fun _ hd => units_weight (Nat.mem_divisors.mp hd).1)

theorem cyclic_average (G : Type) [Group G] [Finite G] (m : ℕ) [NeZero m] :
    (∑ u : (ZMod m)ˣ, (roots G (fixedDiv u)).card) =
    (cycDiv G m).card * m.totient := by
  have sum (u : (ZMod m)ˣ) : (roots G (fixedDiv u)).card =
      ∑ U ∈ cycDiv G m, if Nat.card U ∣ fixedDiv u then (Nat.card U).totient else 0 := by
    have eq : (cycDiv G m).filter (fun U : Subgroup G => Nat.card U ∣ fixedDiv u) =
        cycDiv G (fixedDiv u) := by
      ext U
      simp only [cycDiv,mem_filter]
      exact ⟨fun h => ⟨h.1.1,h.2⟩,fun h => ⟨⟨h.1,h.2.trans (fixed_dvd u)⟩,h.2⟩⟩
    rw [← sum_filter,eq,root_formula]
  simp_rw [sum]
  rw [sum_comm]
  exact sum_const_nat (fun _ h => units_weight (mem_filter.mp h).2)

/-- Jafari and Madadi's lower bound, without a solvability hypothesis. -/
theorem all_enough (G : Type) [Group G] [Finite G] : Enough G := by
  intro m hm
  haveI : NeZero m := ⟨(Nat.pos_of_dvd_of_pos hm Nat.card_pos).ne'⟩
  apply Nat.le_of_mul_le_mul_right _ (Nat.totient_pos.mpr (NeZero.pos m))
  rw [← divisor_average,← cyclic_average]
  exact sum_le_sum fun u _ => root_lower G ((fixed_dvd u).trans hm)

theorem strict_of_large_roots (hm : m ∣ Nat.card G) (u : (ZMod m)ˣ)
    (big : fixedDiv u < (roots G (fixedDiv u)).card) :
    tau m < (cycDiv G m).card := by
  apply Nat.lt_of_mul_lt_mul_right (a := m.totient)
  rw [← divisor_average,← cyclic_average]
  exact sum_lt_sum (fun v _ => root_lower G ((fixed_dvd v).trans hm)) ⟨u,mem_univ _,big⟩

end
end CD
