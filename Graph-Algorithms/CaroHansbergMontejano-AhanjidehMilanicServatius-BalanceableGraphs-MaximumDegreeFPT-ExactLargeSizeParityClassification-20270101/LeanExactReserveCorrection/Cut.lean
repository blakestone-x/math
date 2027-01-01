import Mathlib.Data.Fintype.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Tactic
open scoped BigOperators
namespace BalanceCut
variable {V : Type*} [Fintype V] [DecidableEq V]
def bit (b : Bool) : ℤ := if b then 1 else 0
def cutEdge (x : V → Bool) (e : V × V) : ℤ := bit (x e.1 != x e.2)
def cut (E : Finset (V×V)) (x : V → Bool) : ℤ := ∑ e ∈ E, cutEdge x e
def induced (E : Finset (V×V)) (x : V → Bool) : ℤ := ∑ e ∈ E, bit (x e.1) * bit (x e.2)
def degree (E : Finset (V×V)) (v : V) : ℤ :=
  ∑ e ∈ E, ((if v = e.1 then 1 else 0) + (if v = e.2 then 1 else 0))
omit [Fintype V] [DecidableEq V] in
theorem cut_edge_identity (x : V → Bool) (e : V×V) :
  cutEdge x e = bit (x e.1) + bit (x e.2) - 2 * bit (x e.1) * bit (x e.2) := by
  cases h1 : x e.1 <;> cases h2 : x e.2 <;> simp [cutEdge,bit,h1,h2]
theorem degree_sum_cut (E : Finset (V×V)) (x : V → Bool) :
  cut E x = (∑ v : V, bit (x v) * degree E v) - 2 * induced E x := by
  classical
  unfold cut induced degree
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro e he
  rw [cut_edge_identity]
  congr 1
  · simp_rw [mul_add, Finset.sum_add_distrib]
    simp
  · ring
theorem all_even_cut (E : Finset (V×V)) (x : V → Bool)
  (h : ∀ v, Even (degree E v)) : Even (cut E x) := by
  classical
  rw [degree_sum_cut]
  apply Even.sub
  · apply Finset.even_sum
    intro v hv
    exact (h v).mul_left _
  · exact even_two.mul_right _
def flipSet (T : Finset V) (x : V → Bool) : V → Bool :=
  fun v => if v ∈ T then !x v else x v
def localChange (E : Finset (V×V)) (x : V → Bool) (v : V) : ℤ :=
  ∑ e ∈ E, ((if v = e.1 then 1 else 0) + (if v = e.2 then 1 else 0)) * (1 - 2 * cutEdge x e)
omit [Fintype V] in
theorem flip_edge_delta (T : Finset V) (x : V → Bool) (e : V×V)
  (h : ¬(e.1 ∈ T ∧ e.2 ∈ T)) :
  cutEdge (flipSet T x) e - cutEdge x e =
  ((if e.1 ∈ T then 1 else 0) + (if e.2 ∈ T then 1 else 0)) * (1 - 2 * cutEdge x e) := by
  by_cases h1 : e.1 ∈ T <;> by_cases h2 : e.2 ∈ T
  · exact (h ⟨h1,h2⟩).elim
  all_goals cases hx : x e.1 <;> cases hy : x e.2 <;> simp [cutEdge,flipSet,bit,h1,h2,hx,hy]
omit [Fintype V] in
theorem independent_flip_delta (E : Finset (V×V)) (T : Finset V) (x : V → Bool)
  (h : ∀ e ∈ E, ¬(e.1 ∈ T ∧ e.2 ∈ T)) :
  cut E (flipSet T x) - cut E x = ∑ v ∈ T, localChange E x v := by
  classical
  unfold cut localChange
  rw [← Finset.sum_sub_distrib, Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro e he
  rw [flip_edge_delta T x e (h e he), ← Finset.sum_mul, Finset.sum_add_distrib]
  simp
def neighborSelected (E : Finset (V×V)) (x : V → Bool) (v : V) : ℤ :=
  ∑ e ∈ E, ((if v = e.1 then bit (x e.2) else 0) + (if v = e.2 then bit (x e.1) else 0))
omit [Fintype V] in
theorem local_change_zero (E : Finset (V×V)) (x : V → Bool) (v : V) (hv : x v = false) :
  localChange E x v = degree E v - 2 * neighborSelected E x v := by
  unfold localChange degree neighborSelected
  rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro e he
  by_cases h1 : v = e.1 <;> by_cases h2 : v = e.2
  all_goals cases he1 : x e.1 <;> cases he2 : x e.2 <;> simp_all [cutEdge,bit]
omit [Fintype V] in
theorem local_change_one (E : Finset (V×V)) (x : V → Bool) (v : V) (hv : x v = true) :
  localChange E x v = 2 * neighborSelected E x v - degree E v := by
  unfold localChange degree neighborSelected
  rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro e he
  by_cases h1 : v = e.1 <;> by_cases h2 : v = e.2
  all_goals cases he1 : x e.1 <;> cases he2 : x e.2 <;> simp_all [cutEdge,bit]
omit [Fintype V] in
theorem uniform_center_correction (E : Finset (V×V)) (T : Finset V) (x : V → Bool)
  (h : ∀ e ∈ E, ¬(e.1 ∈ T ∧ e.2 ∈ T)) (c : ℤ)
  (hc : ∀ v ∈ T, localChange E x v = c) :
  cut E (flipSet T x) = cut E x + (T.card : ℤ)*c := by
  have H := independent_flip_delta E T x h
  rw [Finset.sum_congr rfl hc] at H
  simp at H
  linarith
omit [Fintype V] in
theorem enough_centers (E : Finset (V×V)) (T : Finset V) (x : V → Bool)
  (h : ∀ e ∈ E, ¬(e.1 ∈ T ∧ e.2 ∈ T)) (c : ℤ) (t : ℕ)
  (hc : ∀ v ∈ T, localChange E x v = c) (ht : t ≤ T.card) :
  ∃ U ⊆ T, U.card = t ∧ cut E (flipSet U x) = cut E x + (t : ℤ)*c := by
  obtain ⟨U,hU,cU⟩ := Finset.exists_subset_card_eq ht
  refine ⟨U,hU,cU,?_⟩
  rw [uniform_center_correction E U x (fun e he hpair => h e he ⟨hU hpair.1,hU hpair.2⟩) c
      (fun v hv => hc v (hU hv)),cU]
omit [Fintype V] in
theorem plus_center (E : Finset (V×V)) (x : V → Bool) (v : V) (d h : ℤ)
  (hv : x v = false) (hd : degree E v = d) (hn : 2*neighborSelected E x v = d-h) :
  localChange E x v = h := by
  rw [local_change_zero E x v hv,hd,hn]
  ring
omit [Fintype V] in
theorem minus_center (E : Finset (V×V)) (x : V → Bool) (v : V) (d h : ℤ)
  (hv : x v = true) (hd : degree E v = d) (hn : 2*neighborSelected E x v = d-h) :
  localChange E x v = -h := by
  rw [local_change_one E x v hv,hd,hn]
  ring
theorem even_cut_obstruction (E : Finset (V×V)) (h : ∀ v, Even (degree E v))
  (hm : E.card % 4 = 2) : ¬ ∃ x : V → Bool, 2 * cut E x = (E.card : ℤ) := by
  rintro ⟨x,hx⟩
  obtain ⟨k,hk⟩ := all_even_cut E x h
  omega
omit [Fintype V] in
theorem isolated_from_flip_neighbors (E : Finset (V×V)) (x : V → Bool) (v w : V)
  (h : ∀ e ∈ E, ¬(e.1 = v ∧ e.2 = w) ∧ ¬(e.2 = v ∧ e.1 = w)) :
  neighborSelected E (flipSet {w} x) v = neighborSelected E x v := by
  unfold neighborSelected
  apply Finset.sum_congr rfl
  intro e he
  obtain ⟨ha,hb⟩ := h e he
  by_cases h1 : v = e.1 <;> by_cases h2 : v = e.2
  · have h3 : e.2 ≠ w := fun hh => ha ⟨h1.symm,hh⟩
    have h4 : e.1 ≠ w := fun hh => hb ⟨h2.symm,hh⟩
    simp only [if_pos h1,if_pos h2]
    simp [flipSet,h3,h4]
  · have h3 : e.2 ≠ w := fun hh => ha ⟨h1.symm,hh⟩
    simp only [if_pos h1,if_neg h2]
    simp [flipSet,h3]
  · have h4 : e.1 ≠ w := fun hh => hb ⟨h2.symm,hh⟩
    simp only [if_neg h1,if_pos h2]
    simp [flipSet,h4]
  · simp [h1,h2]
omit [Fintype V] in
theorem odd_vertex_parity_flip (E : Finset (V×V)) (x : V → Bool) (w : V)
  (hloop : ∀ e ∈ E, e.1 ≠ e.2) (hw : Odd (degree E w)) :
  Odd (cut E (flipSet {w} x) - cut E x) := by
  have H := independent_flip_delta E {w} x (by
    intro e he hp
    have h1 := Finset.mem_singleton.mp hp.1
    have h2 := Finset.mem_singleton.mp hp.2
    exact hloop e he (h1.trans h2.symm))
  simp at H
  rw [H]
  obtain ⟨k,hk⟩ := hw
  cases hx : x w
  · rw [local_change_zero E x w hx,hk]
    refine ⟨k-neighborSelected E x w,?_⟩
    ring
  · rw [local_change_one E x w hx,hk]
    refine ⟨neighborSelected E x w-k-1,?_⟩
    ring
omit [Fintype V] in
theorem distant_flip_preserves_reserve (E : Finset (V×V)) (x : V → Bool) (v w : V)
  (hvw : v ≠ w)
  (h : ∀ e ∈ E, ¬(e.1 = v ∧ e.2 = w) ∧ ¬(e.2 = v ∧ e.1 = w)) :
  localChange E (flipSet {w} x) v = localChange E x v := by
  have H := isolated_from_flip_neighbors E x v w h
  have hv : flipSet {w} x v = x v := by simp [flipSet,hvw]
  cases hx : x v
  · rw [local_change_zero E _ v (hv.trans hx),local_change_zero E _ v hx,H]
  · rw [local_change_one E _ v (hv.trans hx),local_change_one E _ v hx,H]
omit [Fintype V] in
theorem half_cut_after_unit_or_double_reserve
  (E : Finset (V×V)) (Tplus Tminus : Finset V) (x : V → Bool) (h : ℤ) (target : ℤ)
  (hp : ∀ e ∈ E, ¬(e.1 ∈ Tplus ∧ e.2 ∈ Tplus))
  (hm : ∀ e ∈ E, ¬(e.1 ∈ Tminus ∧ e.2 ∈ Tminus))
  (hplus : ∀ v ∈ Tplus, localChange E x v = h)
  (hminus : ∀ v ∈ Tminus, localChange E x v = -h)
  (k : ℤ) (hk : target - cut E x = h*k)
  (hkp : k.toNat ≤ Tplus.card) (hkm : (-k).toNat ≤ Tminus.card) :
  ∃ y : V → Bool, cut E y = target := by
  by_cases hnon : 0 ≤ k
  · obtain ⟨U,hU,cU,H⟩ := enough_centers E Tplus x hp h k.toNat hplus hkp
    have hcast : (k.toNat : ℤ) = k := Int.toNat_of_nonneg hnon
    refine ⟨flipSet U x,?_⟩
    rw [H,hcast]
    linarith
  · obtain ⟨U,hU,cU,H⟩ := enough_centers E Tminus x hm (-h) (-k).toNat hminus hkm
    have hcast : ((-k).toNat : ℤ) = -k := Int.toNat_of_nonneg (by omega)
    refine ⟨flipSet U x,?_⟩
    rw [H,hcast]
    nlinarith
omit [Fintype V] in
theorem parity_reset_with_reserve (E : Finset (V×V)) (x : V → Bool) (w : V)
  (T : Finset V) (target : ℤ)
  (hloop : ∀ e ∈ E, e.1 ≠ e.2) (hw : Odd (degree E w))
  (haway : ∀ v ∈ T, v ≠ w ∧ ∀ e ∈ E, ¬(e.1 = v ∧ e.2 = w) ∧ ¬(e.2 = v ∧ e.1 = w)) :
  ∃ y : V → Bool, (y = x ∨ y = flipSet {w} x) ∧
    Even (target - cut E y) ∧ ∀ v ∈ T, localChange E y v = localChange E x v := by
  by_cases hpar : Even (target - cut E x)
  · exact ⟨x,Or.inl rfl,hpar,fun v hv => rfl⟩
  · refine ⟨flipSet {w} x,Or.inr rfl,?_,?_⟩
    · have H := odd_vertex_parity_flip E x w hloop hw
      have H' : Odd (target - cut E x) := Int.not_even_iff_odd.mp hpar
      have He := H'.sub_odd H
      convert He using 1; ring
    · intro v hv
      exact distant_flip_preserves_reserve E x v w (haway v hv).1 (haway v hv).2
end BalanceCut
#print axioms BalanceCut.bit
#print axioms BalanceCut.cutEdge
#print axioms BalanceCut.cut
#print axioms BalanceCut.induced
#print axioms BalanceCut.degree
#print axioms BalanceCut.cut_edge_identity
#print axioms BalanceCut.degree_sum_cut
#print axioms BalanceCut.all_even_cut
#print axioms BalanceCut.flipSet
#print axioms BalanceCut.localChange
#print axioms BalanceCut.flip_edge_delta
#print axioms BalanceCut.independent_flip_delta
#print axioms BalanceCut.neighborSelected
#print axioms BalanceCut.local_change_zero
#print axioms BalanceCut.local_change_one
#print axioms BalanceCut.uniform_center_correction
#print axioms BalanceCut.enough_centers
#print axioms BalanceCut.plus_center
#print axioms BalanceCut.minus_center
#print axioms BalanceCut.even_cut_obstruction
#print axioms BalanceCut.isolated_from_flip_neighbors
#print axioms BalanceCut.odd_vertex_parity_flip
#print axioms BalanceCut.distant_flip_preserves_reserve
#print axioms BalanceCut.half_cut_after_unit_or_double_reserve
#print axioms BalanceCut.parity_reset_with_reserve
