import Release
import Mathlib.Algebra.Order.Group.Abs
import Mathlib.Algebra.BigOperators.Group.List.Lemmas
namespace CycleReplay
variable {V : Type*} [DecidableEq V]

def Select (dummy : ℤ) (rec : List ℤ) (k : ℕ) : ℤ :=
  if k<2 then dummy else rec[k-2]?.getD dummy

def ReplayActions (dummy : ℤ) (rec : List ℤ) (v : ℕ) : List ℤ :=
  List.replicate (min v 2) dummy ++ rec.take (v-2)

theorem replay_available {S : State V} {x : V} (h : Inv S x)
    (rec : V → List ℤ) (hr : ∀ g, (rec g).length=S.released.count g)
    (g : V) (hk : 2≤S.history.count g) : S.history.count g-2 < (rec g).length := by
  have hc := delay_count h g
  rw [hr]
  omega

theorem select_actual_entry (dummy : ℤ) (rec : List ℤ) (k : ℕ)
    (hk : 2≤k) (hr : k≤rec.length+1) :
    Select dummy rec k=rec[k-2]'(by omega) := by
  unfold Select
  simp [show ¬k<2 by omega,List.getElem?_eq_getElem (by omega : k-2<rec.length)]

theorem replay_length (dummy : ℤ) (rec : List ℤ) (v : ℕ)
    (hr : v≤rec.length+1) : (ReplayActions dummy rec v).length=v := by
  unfold ReplayActions
  simp only [List.length_append,List.length_replicate,List.length_take]
  omega

theorem replay_causal_append (dummy : ℤ) (rec extra : List ℤ) (v : ℕ)
    (hr : v≤rec.length+1) :
    ReplayActions dummy (rec++extra) (v+1) =
      ReplayActions dummy rec v ++ [Select dummy rec v] := by
  by_cases hv : v<2
  · have h : v=0 ∨ v=1 := by omega
    rcases h with rfl|rfl <;> simp [ReplayActions,Select,List.replicate]
  · have h2 : 2≤v := by omega
    have hm : min v 2=2 := by omega
    have hm' : min (v+1) 2=2 := by omega
    have hsub : v+1-2=(v-2)+1 := by omega
    have htake : (v-2)+1≤rec.length := by omega
    unfold ReplayActions
    rw [hm,hm',hsub,List.take_append_of_le_length htake,List.take_succ_eq_append_getElem (by omega)]
    rw [select_actual_entry dummy rec v h2 hr,List.append_assoc]

theorem replay_unused_length (rec : List ℤ) (v : ℕ) (hr : rec.length≤v) :
    (rec.drop (v-2)).length≤2 := by
  rw [List.length_drop]
  omega

theorem bounded_list_sum (D : ℤ) (l : List ℤ)
    (h : ∀ x∈l, |x|≤D) : |l.sum| ≤ (l.length : ℤ)*D := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hb := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons,List.length_cons,Nat.cast_add,Nat.cast_one]
    calc
      |a+l.sum| ≤ |a|+|l.sum| := abs_add_le _ _
      _ ≤ (l.length : ℤ)*D+D := by linarith
      _ = ((l.length : ℤ)+1)*D := by ring

theorem replay_discrepancy (D dummy : ℤ) (rec : List ℤ) (v : ℕ)
    (hD : 0≤D) (hd : |dummy|≤D) (hrec : ∀ x∈rec, |x|≤D)
    (hr : rec.length≤v) :
    |(ReplayActions dummy rec v).sum-rec.sum|≤4*D := by
  have hsplit : rec.sum=(rec.take (v-2)).sum+(rec.drop (v-2)).sum := by
    rw [←List.sum_append,List.take_append_drop]
  have hsum := bounded_list_sum D (List.replicate (min v 2) dummy)
    (fun x hx => by have he := List.eq_of_mem_replicate hx; simpa [he] using hd)
  have hdrop := bounded_list_sum D (rec.drop (v-2))
    (fun x hx => hrec x (List.mem_of_mem_drop hx))
  have hdropLen := replay_unused_length rec v hr
  have h1 : ((rec.drop (v-2)).length : ℤ)≤2 := by exact_mod_cast hdropLen
  have h2 : ((List.replicate (min v 2) dummy).length : ℤ)≤2 := by simp
  have hd1 := mul_le_mul_of_nonneg_right h1 hD
  have hd2 := mul_le_mul_of_nonneg_right h2 hD
  unfold ReplayActions
  rw [List.sum_append,hsplit]
  have he : (List.replicate (min v 2) dummy).sum+(rec.take (v-2)).sum -
      ((rec.take (v-2)).sum+(rec.drop (v-2)).sum) =
      (List.replicate (min v 2) dummy).sum-(rec.drop (v-2)).sum := by ring
  rw [he]
  calc
    |(List.replicate (min v 2) dummy).sum-(rec.drop (v-2)).sum| ≤
        |(List.replicate (min v 2) dummy).sum|+|(rec.drop (v-2)).sum| := by simpa using (abs_sub_le (List.replicate (min v 2) dummy).sum 0 (rec.drop (v-2)).sum)
    _ ≤ 4*D := by linarith

end CycleReplay

#print axioms CycleReplay.replay_available
#print axioms CycleReplay.select_actual_entry
#print axioms CycleReplay.replay_length
#print axioms CycleReplay.replay_causal_append
#print axioms CycleReplay.replay_unused_length
#print axioms CycleReplay.bounded_list_sum
#print axioms CycleReplay.replay_discrepancy
