import OddBase
namespace OddSwitchGraph
open EvenSwitchGraph SwitchingWalk

theorem oddOrbit_none (m n : ℕ) : OddOrbit m n none=true := by
  induction n with
  | zero => rfl
  | succ n ih => exact gaugeStep_none _ ih

theorem oddOrbit_shift_eq {m i j : ℕ} (he : OddOrbit m i=OddOrbit m j) (n : ℕ) :
    OddOrbit m (i+n)=OddOrbit m (j+n) := by
  induction n with
  | zero => simpa using he
  | succ n ih =>
    rw [Nat.add_succ,Nat.add_succ,OddOrbit,OddOrbit,ih]

theorem oddOrbit_reduce (m t p : ℕ) (hp : 0 < p) (h : OddOrbit m (t+p)=OddOrbit m t)
    (n : ℕ) : OddOrbit m (t+n)=OddOrbit m (t+n%p) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n < p
    · rw [Nat.mod_eq_of_lt hn]
    · have hlt : n-p < n := by omega
      have h1 := ih (n-p) hlt
      have h2 := oddOrbit_shift_eq h (n-p)
      rw [show t+p+(n-p)=t+n by omega] at h2
      rw [h2,h1]
      have hmod : (n-p)%p=n%p := by
        calc
          (n-p)%p = ((n-p)+p)%p := by rw [Nat.add_mod,Nat.mod_self,add_zero,Nat.mod_mod]
          _ = n%p := by rw [Nat.sub_add_cancel (by omega)]
      rw [hmod]

theorem odd_trace_nodup_inj (m N : ℕ)
    (hn : ((List.range N).map (fun n => encode (OddOrbit m n))).Nodup)
    (i j : ℕ) (hi : i < N) (hj : j < N) (he : OddOrbit m i=OddOrbit m j) : i=j := by
  exact List.inj_on_of_nodup_map hn (List.mem_range.mpr hi) (List.mem_range.mpr hj) (congrArg encode he)

theorem odd_trace_exact (m t p : ℕ) (hp : 0 < p) (hret : OddOrbit m (t+p)=OddOrbit m t)
    (hn : ((List.range (t+p)).map (fun n => encode (OddOrbit m n))).Nodup) :
    ∀ i j : ℕ, i < j → OddOrbit m i=OddOrbit m j → t ≤ i ∧ p∣j-i := by
  intro i j hij he
  have hi : t ≤ i := by
    by_contra h
    have hi' : i < t := by omega
    by_cases hj : j < t+p
    · have hh := odd_trace_nodup_inj m (t+p) hn i j (by omega) hj he
      omega
    · have hred := oddOrbit_reduce m t p hp hret (j-t)
      rw [show t+(j-t)=j by omega] at hred
      have hlt : t+(j-t)%p < t+p := by have := Nat.mod_lt (j-t) hp; omega
      have hh := odd_trace_nodup_inj m (t+p) hn i (t+(j-t)%p) (by omega) hlt (he.trans hred)
      omega
  have hi' := oddOrbit_reduce m t p hp hret (i-t)
  have hj' := oddOrbit_reduce m t p hp hret (j-t)
  rw [show t+(i-t)=i by omega] at hi'
  rw [show t+(j-t)=j by omega] at hj'
  have hi'' : t+(i-t)%p < t+p := by have := Nat.mod_lt (i-t) hp; omega
  have hj'' : t+(j-t)%p < t+p := by have := Nat.mod_lt (j-t) hp; omega
  have heq := odd_trace_nodup_inj m (t+p) hn _ _ hi'' hj'' (hi'.symm.trans (he.trans hj'))
  have hmod : (i-t) ≡ (j-t) [MOD p] := by unfold Nat.ModEq; omega
  have hd := (Nat.modEq_iff_dvd' (by omega : i-t ≤ j-t)).mp hmod
  rw [show j-t-(i-t)=j-i by omega] at hd
  exact ⟨hi,hd⟩

theorem odd_small_exact (m : ℕ) (hm : 1 ≤ m) (hM : m ≤ 15) :
    let t := smallT m
    let p := smallP m
    0 < p ∧ OddOrbit m (t+p)=OddOrbit m t ∧
    ∀ i j : ℕ, i < j → (∀ u v, adjO (OddOrbit m i) u v=adjO (OddOrbit m j) u v) → t ≤ i ∧ p∣j-i := by
  dsimp
  have hc := odd_small_certificate m hm hM
  have hp : 0 < smallP m := by unfold smallP; split <;> omega
  have hret : OddOrbit m (smallT m+smallP m)=OddOrbit m (smallT m) := by
    apply encode_injective m
    simpa only [oddComp_eq] using hc.1
  have hn : ((List.range (smallT m+smallP m)).map (fun k => encode (OddOrbit m k))).Nodup := by
    simpa only [oddComp_eq] using hc.2
  refine ⟨hp,hret,?_⟩
  intro i j hij he
  exact odd_trace_exact m _ _ hp hret hn i j hij (odd_gauge_injective _ _ (oddOrbit_none m i) (oddOrbit_none m j) he)

#print axioms oddOrbit_none
#print axioms oddOrbit_shift_eq
#print axioms oddOrbit_reduce
#print axioms odd_trace_nodup_inj
#print axioms odd_trace_exact
#print axioms odd_small_exact

end OddSwitchGraph
