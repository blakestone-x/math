import CyclicCase
open QuaternionGroup Subgroup
namespace CD
abbrev Q := QuaternionGroup 2

namespace Eight
set_option maxHeartbeats 1800000
def bits (z i j k : Bool) (x : Q) : Bool :=
  if x = 1 then true else if x = a 2 then z else
  if x = a 1 ∨ x = (a 1 : Q)⁻¹ then i else
  if x = xa 0 ∨ x = (xa 0 : Q)⁻¹ then j else k

def row (n : Fin 6) : Q → Bool :=
  bits (n != 0) (n == 2 || n == 5) (n == 3 || n == 5) (n == 4 || n == 5)

def score (n : Fin 6) : ℕ :=
  (Finset.univ.filter fun x => row n x = true).card *
  (Finset.univ.filter fun y : Q => ∀ x : Q, row n x = true → x * y = y * x).card

theorem closed : ∀ n : Fin 6, row n 1 = true ∧
    (∀ x : Q, row n x = true → row n x⁻¹ = true) ∧
    (∀ x y : Q, row n x = true → row n y = true → row n (x*y) = true) := by decide

def family (n : Fin 6) : Subgroup Q where
  carrier := {x | row n x = true}
  one_mem' := (closed n).1
  inv_mem' := (closed n).2.1 _
  mul_mem' := (closed n).2.2 _ _

theorem inj : Function.Injective family := by
  have sep : ∀ n m : Fin 6, (∀ x : Q, row n x = true ↔ row m x = true) → n = m := by decide
  intro n m h
  exact sep n m fun x => show x ∈ family n ↔ x ∈ family m by rw [h]

theorem cases8 : ∀ x : Q, x = 1 ∨ x = a 2 ∨ x = a 1 ∨ x = (a 1 : Q)⁻¹ ∨
    x = xa 0 ∨ x = (xa 0 : Q)⁻¹ ∨ x = xa 1 ∨ x = (xa 1 : Q)⁻¹ := by decide

theorem table : ∀ z i j k : Bool,
    (∀ x y : Q, bits z i j k x = true → bits z i j k y = true →
      bits z i j k (x*y) = true) →
    ∃ n : Fin 6, ∀ x : Q, bits z i j k x = row n x := by decide

theorem surj : Function.Surjective family := by
  classical
  intro H
  let z := decide ((a 2 : Q) ∈ H)
  let i := decide ((a 1 : Q) ∈ H)
  let j := decide ((xa 0 : Q) ∈ H)
  let k := decide ((xa 1 : Q) ∈ H)
  have hh : ∀ x, bits z i j k x = true ↔ x ∈ H := by
    intro x
    rcases cases8 x with h|h|h|h|h|h|h|h <;> rw [h]
    · exact iff_of_true rfl H.one_mem
    · exact decide_eq_true_iff
    · exact decide_eq_true_iff
    · rw [H.inv_mem_iff]; exact decide_eq_true_iff
    · exact decide_eq_true_iff
    · rw [H.inv_mem_iff]; exact decide_eq_true_iff
    · exact decide_eq_true_iff
    · rw [H.inv_mem_iff]; exact decide_eq_true_iff
  obtain ⟨n,hn⟩ := table z i j k fun x y hx hy =>
    (hh _).mpr (H.mul_mem ((hh x).mp hx) ((hh y).mp hy))
  refine ⟨n, ?_⟩
  ext x
  change row n x = true ↔ x ∈ H
  rw [← hn,hh]

theorem score_eq (n : Fin 6) : m (family n) = score n := by
  unfold m score
  have h : Nat.card (family n) = (Finset.univ.filter fun x => row n x = true).card := by
    change Nat.card {x // row n x = true} = _
    rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
  rw [h]
  congr 1
  let S := {y : Q // ∀ x : Q, row n x = true → x * y = y * x}
  have e : (centralizer (family n : Set Q)) ≃ S :=
    Equiv.subtypeEquiv (Equiv.refl Q) (fun _ => mem_centralizer_iff)
  rw [Nat.card_congr e]
  dsimp [S]
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype]

theorem max_rows : ∀ n : Fin 6, (∀ j, score j ≤ score n) ↔ n ≠ 0 := by decide

theorem row_iff (n : Fin 6) : Maximal (family n) ↔ n ≠ 0 := by
  rw [← max_rows]
  constructor
  · intro h j
    simpa only [score_eq] using h (family j)
  · intro h H
    obtain ⟨j,rfl⟩ := surj H
    rw [score_eq,score_eq]
    exact h j

theorem total_Q : total Q = 6 := by
  unfold total
  rw [← Nat.card_congr (Equiv.ofBijective _ ⟨inj,surj⟩), Nat.card_eq_fintype_card]
  exact Fintype.card_fin _

theorem good_Q : good Q = 5 := by
  have E := Equiv.subtypeEquiv (Equiv.ofBijective _ ⟨inj,surj⟩)
    (p := fun n => n ≠ 0) (q := Maximal) (fun n => (row_iff n).symm)
  unfold good
  rw [← Nat.card_congr E,Nat.card_eq_fintype_card,Fintype.card_subtype]
  decide

theorem card_Q : Nat.card Q = 8 := by rw [Nat.card_eq_fintype_card,QuaternionGroup.card]

theorem delta_Q : delta Q = 1 := by
  have h := partition Q
  rw [total_Q,good_Q] at h
  omega
end Eight
end CD
