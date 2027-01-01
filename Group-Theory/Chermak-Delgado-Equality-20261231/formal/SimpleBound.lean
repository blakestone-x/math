import Six
import Sieve
open CD Subgroup Finset
namespace Solvability
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] [IsSimpleGroup G] (ns : ¬IsSolvable G) {p : ℕ}
include ns

theorem not_self (hp : p.Prime) (d : p ∣ Nat.card G) (P : Sylow p G)
    (ha : (Nat.card G).factorization p ≤ 2) : Nat.card P * P.1.normalizer.index ≠ Nat.card G := by
  haveI := Fact.mk hp
  have c := P.card_eq_multiplicity
  have l := (sylow_size' ns hp d P).1
  haveI : IsMulCommutative P := by
    generalize (Nat.card G).factorization p = a at c ha
    interval_cases a
    · simp [c] at l
    · haveI : IsCyclic P := isCyclic_of_prime_card (p := p) (by simpa using c)
      exact ⟨IsCyclic.commutative⟩
    exact ⟨⟨IsPGroup.commutative_of_card_eq_prime_sq c⟩⟩
  intro he
  have eq := Nat.eq_of_mul_eq_mul_right (Nat.pos_of_dvd_of_pos P.1.normalizer.index_dvd_card Nat.card_pos)
    (he.trans P.1.normalizer.card_mul_index.symm)
  exact transfer ns hp d P ((eq_of_le_of_card_ge le_normalizer eq.ge).ge.trans P.1.le_centralizer)

theorem actual (hp : p.Prime) (d : p ∣ Nat.card G) {b : Bill} (hb : valid (number G) b) :
    let n := Nat.card G
    let a := n.factorization p
    let t := Nat.card (Sylow p G)
    possible n p a t = true ∧ t ≤ total G ∧ valid (number G) (score n p a t b) := by
  haveI := Fact.mk hp
  let P := (default : Sylow p G)
  let n := Nat.card G
  let a := n.factorization p
  let t := Nat.card (Sylow p G)
  have ct : t = P.1.normalizer.index := P.card_eq_index_normalizer
  have cp : Nat.card P = p^a := P.card_eq_multiplicity
  have cn : Nat.card P.1.normalizer = n/t := by
    rw [ct,show n = _ from P.1.normalizer.card_mul_index.symm]
    exact (Nat.mul_div_cancel _ (Nat.pos_of_dvd_of_pos P.1.normalizer.index_dvd_card Nat.card_pos)).symm
  have ot : t ≤ number G (p^a) := by rw [← cp,ct]; exact orbit_bound _
  have onm : t ≤ number G (n/t) := by
    have r := orbit_bound P.1.normalizer
    rw [P.normalizer_normalizer,cn] at r
    exact ct.le.trans r
  obtain ⟨l,u⟩ := sylow_size' ns hp d P
  have pos := lower_le (degree ns (normalizer_small l u)) 19
  have pd : p^a ∣ n := cp.symm.dvd.trans P.1.card_subgroup_dvd_card
  refine ⟨decide_eq_true ?_,ot.trans (by simpa using budget G {p^a}),?_⟩
  · refine ⟨pos.trans ct.ge,?_,?_,?_⟩
    · exact (show t % p = 1 % p from card_sylow_modEq_one p G).trans (Nat.mod_eq_of_lt hp.one_lt)
    · rw [← cp]
      exact (Nat.mul_dvd_mul_left _ P.card_dvd_index).trans P.1.card_mul_index.dvd
    refine or_iff_not_imp_left.mpr fun he => ?_
    rw [← cp,P.card_eq_index_normalizer]
    exact not_self ns hp d P (le_of_not_gt he)
  change valid (number G) (score n p a t b)
  unfold score
  apply levels
  · have base := more (more hb ot) onm
    split
    · rename_i h
      obtain ⟨hn,rfl,ht⟩ := h
      exact more base (order_168 ns hn ht)
    exact base
  exact fun i hi le => layer ns hp hi ((pow_dvd_pow p (show i ≤ a by omega)).trans pd)

theorem sound (few : total G ≤ 58) {ps : List ℕ} {b : Bill}
    (hb : valid (number G) b) (run : search (Nat.card G) ps b = true) : False := by
  induction ps generalizing b with
  | nil =>
    have u := hb.trans ((budget G _).trans few)
    exact (not_lt.mpr u) (of_decide_eq_true run)
  | cons p ps ih =>
    have u := hb.trans ((budget G _).trans few)
    rw [search,if_neg (not_lt.mpr u)] at run
    split at run
    · rename_i h
      obtain ⟨good,le,s⟩ := actual ns h.1 h.2 hb
      have r := List.all_eq_true.mp run (Nat.card (Sylow p G)) (List.mem_range.mpr (by omega))
      rw [if_pos good] at r
      exact ih s r
    exact ih hb run

/-- Every finite nonabelian simple group has at least 59 subgroups. -/
theorem simple_lower : 59 ≤ total G := by
  by_contra! h
  have few : total G ≤ 58 := by omega
  obtain ⟨dv,ev,l⟩ := bounded_order ns few
  have run := checked dv
  rw [screen,if_pos ⟨l,ev⟩] at run
  have s1 : 1 ≤ number G 1 := by
    simpa using (show 1 ≤ number G (Nat.card (⊥ : Subgroup G)) from
      (Nat.pos_of_dvd_of_pos (index_dvd_card _) Nat.card_pos).trans_le (orbit_bound _))
  have sn : 1 ≤ number G (Nat.card G) := by
    simpa using (show 1 ≤ number G (Nat.card (⊤ : Subgroup G)) from
      (Nat.pos_of_dvd_of_pos (index_dvd_card _) Nat.card_pos).trans_le (orbit_bound _))
  have b : valid (number G) (seeds (Nat.card G)) :=
    more (more (show valid (number G) ⟨∅,0⟩ by exact Nat.zero_le _) s1) sn
  split at run
  · rename_i sz
    exact sound ns few (more b (order_sixty ns sz)) run
  exact sound ns few b run

omit ns in
theorem nonabelian_simple (na : ¬IsMulCommutative G) : 59 ≤ total G :=
  simple_lower (fun h : IsSolvable G => na ⟨⟨IsSimpleGroup.comm_iff_isSolvable.mpr h⟩⟩)
end
end Solvability
