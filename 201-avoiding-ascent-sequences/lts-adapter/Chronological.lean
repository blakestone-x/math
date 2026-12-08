import ListEmbedding

namespace A202062.LeftToSolve
open A202062.Counting

def pref (w : Nat → Nat) (n : Nat) : List Nat :=
   (List.ofFn (fun i : Fin n => w i.val)).reverse

@[simp] theorem pref_length (w : Nat → Nat) (n : Nat) : (pref w n).length = n := by
  simp [pref]

@[simp] theorem pref_zero (w : Nat → Nat) : pref w 0 = [] := by
  simp [pref]

theorem pref_succ (w : Nat → Nat) (n : Nat) : pref w (n+1) = w n :: pref w n := by
  unfold pref
  rw [List.ofFn_succ_last]
  simp

theorem pref_entry (w : Nat → Nat) {n i : Nat} (hi : i < n) :
    (pref w n)[i]? = some (w (n-1-i)) := by
  unfold pref
  have h : i < (List.ofFn (fun i : Fin n => w i.val)).reverse.length := by simpa using hi
  rw [List.getElem?_eq_getElem h, List.getElem_reverse, List.getElem_ofFn]
  simp

def ascEdges (w : Nat → Nat) (i : Nat) :=
  ((List.range (i-1)).filter (fun j => decide (w j < w (j+1)))).length

theorem pref_rises (w : Nat → Nat) (i : Nat) : rises (pref w i) = ascEdges w i := by
  induction i with
  | zero => simp [rises, ascEdges]
  | succ i ih =>
    cases i with
    | zero => simp [pref_succ, rises, ascEdges]
    | succ i =>
      rw [pref_succ, pref_succ w i] 
      change rises (w i :: pref w i) + (if w i < w (i+1) then 1 else 0) = _
      rw [← pref_succ w i, ih]
      unfold ascEdges
      rw [show i+1-1=i by omega, show i+1+1-1=i+1 by omega, List.range_succ, List.filter_append,
        List.length_append]
      by_cases h : w i < w (i+1) <;> simp [h]

theorem pref_ascent (w : Nat → Nat) (n : Nat) :
    Ascent (pref w n) ↔
      ∀ i < n, if i=0 then w i = 0 else w i ≤ 1 + ascEdges w i := by
  induction n with
  | zero => simp [Ascent]
  | succ n ih =>
    cases n with
    | zero =>
      rw [pref_succ, pref_zero]
      change w 0 = 0 ↔ _
      constructor
      · intro h i hi
        have hz : i = 0 := by omega
        simpa [hz] using h
      · intro h
        simpa using h 0 (by omega)
    | succ n =>
      rw [pref_succ, pref_succ w n]
      change (Ascent (w n :: pref w n) ∧ w (n+1) ≤ rises (w n :: pref w n)+1) ↔ _
      rw [← pref_succ w n, ih, pref_rises]
      constructor
      · intro h i hi
        by_cases h' : i = n+1
        · subst i; simpa [Nat.add_comm] using h.2
        · exact h.1 i (by omega)
      · intro h
        exact ⟨fun i hi => h i (by omega), by simpa [Nat.add_comm] using h (n+1) (by omega)⟩

theorem pref_avoids (w : Nat → Nat) (n : Nat) :
    Avoids (pref w n) ↔
      ∀ i j k : Nat, i < j → j < k → k < n → ¬ (w j < w k ∧ w k < w i) := by
  rw [avoids_indexed]
  constructor
  · intro h i j k hij hjk hkn hb
    have hri : n-1-k < n := by omega
    have hrj : n-1-j < n := by omega
    have hrk : n-1-i < n := by omega
    have ei := pref_entry w hri
    have ej := pref_entry w hrj
    have ek := pref_entry w hrk
    rw [show n-1-(n-1-k)=k by omega] at ei
    rw [show n-1-(n-1-j)=j by omega] at ej
    rw [show n-1-(n-1-i)=i by omega] at ek
    exact h ⟨n-1-k,n-1-j,n-1-i,w k,w j,w i,by omega,by omega,hb.1,hb.2,ei,ej,ek⟩
  · rintro h ⟨i,j,k,a,b,c,hij,hjk,hba,hac,ei,ej,ek⟩
    have hkn : k < n := by
      have ex : (pref w n)[k]?.isSome := by simp [ek]
      simpa using ex
    have i' : i < n := by omega
    have j' : j < n := by omega
    rw [pref_entry w i'] at ei
    rw [pref_entry w j'] at ej
    rw [pref_entry w hkn] at ek
    simp only [Option.some.injEq] at ei ej ek
    exact h (n-1-k) (n-1-j) (n-1-i) (by omega) (by omega) (by omega)
      ⟨by omega, by omega⟩

#print axioms pref_ascent
#print axioms pref_avoids
end A202062.LeftToSolve
