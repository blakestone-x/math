import Mathlib.Tactic
namespace Hamilton
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def Weight (a b d e : ℕ) := 18*a+22*b+99*d+199*e
def S (n : ℕ) : Prop := ∃ a b d e : ℕ, n=Weight a b d e

def apery : Fin 18 → ℕ := ![0,199,110,165,22,221,132,187,44,99,154,209,66,121,176,231,88,143]

def A (n : ℕ) : ℕ := apery (Fin.ofNat 18 n)

theorem apery_residue (i : Fin 18) : apery i%18=i.val := by decide +revert

theorem apery_attainable (i : Fin 18) : S (apery i) := by
  fin_cases i
  all_goals first
    | exact ⟨0,0,0,0,rfl⟩
    | exact ⟨0,0,0,1,rfl⟩
    | exact ⟨0,5,0,0,rfl⟩
    | exact ⟨0,3,1,0,rfl⟩
    | exact ⟨0,1,0,0,rfl⟩
    | exact ⟨0,1,0,1,rfl⟩
    | exact ⟨0,6,0,0,rfl⟩
    | exact ⟨0,4,1,0,rfl⟩
    | exact ⟨0,2,0,0,rfl⟩
    | exact ⟨0,0,1,0,rfl⟩
    | exact ⟨0,7,0,0,rfl⟩
    | exact ⟨0,5,1,0,rfl⟩
    | exact ⟨0,3,0,0,rfl⟩
    | exact ⟨0,1,1,0,rfl⟩
    | exact ⟨0,8,0,0,rfl⟩
    | exact ⟨0,6,1,0,rfl⟩
    | exact ⟨0,4,0,0,rfl⟩
    | exact ⟨0,2,1,0,rfl⟩

theorem apery_step_table (i : Fin 18) (q : Fin 4) :
    apery (Fin.ofNat 18 (i.val+(![18,22,99,199] : Fin 4→ℕ) q)) ≤
      apery i+(![18,22,99,199] : Fin 4→ℕ) q := by
  decide +revert

theorem apery_max (i : Fin 18) : apery i ≤ 231 := by decide +revert

theorem A_mod (n : ℕ) : A n %18=n%18 := by
  exact apery_residue (Fin.ofNat 18 n)

theorem A_step (n : ℕ) (q : Fin 4) :
    A (n+(![18,22,99,199] : Fin 4→ℕ) q) ≤ A n+(![18,22,99,199] : Fin 4→ℕ) q := by
  unfold A
  have H := apery_step_table (Fin.ofNat 18 n) q
  have H' : Fin.ofNat 18 (n+(![18,22,99,199] : Fin 4→ℕ) q) =
      Fin.ofNat 18 ((Fin.ofNat 18 n).val+(![18,22,99,199] : Fin 4→ℕ) q) := by
    apply Fin.ext
    simp only [Fin.val_ofNat]
    omega
  rw [H']
  exact H

theorem S_add18 {n : ℕ} (h : S n) (k : ℕ) : S (n+18*k) := by
  obtain ⟨a,b,d,e,rfl⟩:=h
  exact ⟨a+k,b,d,e,by unfold Weight; omega⟩

theorem S_lower (a b d e : ℕ) : A (Weight a b d e)≤Weight a b d e := by
  induction a with
  | zero =>
    induction b with
    | zero =>
      induction d with
      | zero =>
        induction e with
        | zero => decide
        | succ e ih =>
          have H := A_step (Weight 0 0 0 e) 3
          change A (Weight 0 0 0 e+199) ≤ A (Weight 0 0 0 e)+199 at H
          rw [show Weight 0 0 0 (e+1)=Weight 0 0 0 e+199 by unfold Weight; omega]
          omega
      | succ d ih =>
        have H := A_step (Weight 0 0 d e) 2
        change A (Weight 0 0 d e+99) ≤ A (Weight 0 0 d e)+99 at H
        rw [show Weight 0 0 (d+1) e=Weight 0 0 d e+99 by unfold Weight; omega]
        omega
    | succ b ih =>
      have H := A_step (Weight 0 b d e) 1
      change A (Weight 0 b d e+22) ≤ A (Weight 0 b d e)+22 at H
      rw [show Weight 0 (b+1) d e=Weight 0 b d e+22 by unfold Weight; omega]
      omega
  | succ a ih =>
    have H := A_step (Weight a b d e) 0
    change A (Weight a b d e+18) ≤ A (Weight a b d e)+18 at H
    rw [show Weight (a+1) b d e=Weight a b d e+18 by unfold Weight; omega]
    omega

theorem exact_membership (n : ℕ) : S n ↔ A n≤n := by
  constructor
  · rintro ⟨a,b,d,e,rfl⟩
    exact S_lower a b d e
  · intro hn
    have ha : S (A n) := apery_attainable _
    have hm := A_mod n
    have H : n=A n+18*((n-A n)/18) := by omega
    rw [H]
    exact S_add18 ha _

theorem conductor (n : ℕ) (h : 214≤n) : S n := by
  apply (exact_membership n).2
  have H := apery_max (Fin.ofNat 18 n)
  change A n≤231 at H
  have hm := A_mod n
  omega

theorem largest_gap : ¬ S 213 := by
  rw [exact_membership]
  decide +revert

theorem exact_conductor (c : ℕ) : (∀ n≥c, S n) ↔ 214≤c := by
  constructor
  · intro h
    by_contra hc
    exact largest_gap (h 213 (by omega))
  · intro h n hn
    exact conductor n (by omega)

def gapsAbove (w : ℕ) : Finset ℕ :=
  (Finset.Ico (w+1) 214).filter fun n => n<A n

theorem remaining_gap_rows : gapsAbove 198 = {203,213} := by decide +revert
theorem gap_counts : (gapsAbove 18).card=106 ∧ (gapsAbove 22).card=103 ∧
    (gapsAbove 99).card=42 ∧ (gapsAbove 199).card=2 := by decide +revert
theorem coefficient_total : (gapsAbove 18).card+(gapsAbove 22).card+
    (gapsAbove 99).card+(gapsAbove 199).card=253 := by decide +revert
theorem distinguished_gaps : 19∈gapsAbove 18 ∧ 23∈gapsAbove 22 ∧ 100∈gapsAbove 99 ∧
    23∈gapsAbove 18 ∧ 27∈gapsAbove 22 ∧ 104∈gapsAbove 99 ∧
    33∈gapsAbove 18 ∧ 37∈gapsAbove 22 ∧ 114∈gapsAbove 99 := by decide +revert

end Hamilton

#print axioms Hamilton.apery_residue
#print axioms Hamilton.apery_attainable
#print axioms Hamilton.apery_step_table
#print axioms Hamilton.apery_max
#print axioms Hamilton.A_mod
#print axioms Hamilton.A_step
#print axioms Hamilton.S_add18
#print axioms Hamilton.S_lower
#print axioms Hamilton.exact_membership
#print axioms Hamilton.conductor
#print axioms Hamilton.largest_gap
#print axioms Hamilton.exact_conductor
#print axioms Hamilton.remaining_gap_rows
#print axioms Hamilton.gap_counts
#print axioms Hamilton.coefficient_total
#print axioms Hamilton.distinguished_gaps
