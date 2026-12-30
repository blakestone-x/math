import Iso
namespace EvenSwitchGraph
open SwitchingWalk

def histEq (a b : List ℤ) : Prop := ∀ z : ℤ, a.count z=b.count z

theorem histEq_shift (h : ℤ) (a b : List ℤ) :
    histEq (a.map (h+·)) (b.map (h+·)) → histEq a b := by
  intro hab z
  simpa only [count_shift] using hab (h+z)

theorem histEq_cancel (p a b : List ℤ) :
    histEq (p++a) (p++b) → histEq a b := by
  intro h z
  have hz := h z
  simp only [List.count_append] at hz
  omega

theorem period_twice (r : ℕ) (h : 1 < period r) : period r=2*(period r/2) := by
  have hr : r%8<8 := Nat.mod_lt _ (by decide)
  unfold period at *
  generalize r%8=k at *
  interval_cases k <;> norm_num at *

theorem base_hist_separation (r i j : ℕ) (hr : r≤8)
    (hp : 1<period r) (hi : i<period r) (hj : j<period r)
    (hne : i%(period r/2)≠j%(period r/2)) :
    ∃ z : Fin 8, (starts 0 (orbit (transient r+i) (up r))).count ((z:ℤ)-3) ≠
       (starts 0 (orbit (transient r+j) (up r))).count ((z:ℤ)-3) := by
  interval_cases r <;> try norm_num [period] at hp
  all_goals norm_num [period,transient] at hi hj hne ⊢
  all_goals interval_cases i <;> interval_cases j <;> try omega
  all_goals decide

theorem base_cycle_min (r i : ℕ) (hr : r≤8) (hi : i<period r) :
    ∀ z∈starts 0 (orbit (transient r+i) (up r)), -2≤z := by
  have h : (starts 0 (orbit (transient r+i) (up r))).all (fun z => decide (-2≤z))=true := by
    interval_cases r <;> norm_num [period] at hi
    all_goals try subst i
    all_goals try interval_cases i
    all_goals decide
  intro z hz
  have hh := (List.all_eq_true.mp h) z hz
  exact of_decide_eq_true hh

theorem base_hist_phase (r i j : ℕ) (hr : r≤8) (hp : 1<period r)
    (he : histEq (starts 0 (orbit (transient r+i) (up r)))
      (starts 0 (orbit (transient r+j) (up r)))) :
    i%(period r/2)=j%(period r/2) := by
  have hc := all_residual_exact r
  have hi := orbit_reduce (up r) (transient r) (period r) hc.1 hc.2.1 i
  have hj := orbit_reduce (up r) (transient r) (period r) hc.1 hc.2.1 j
  rw [hi,hj] at he
  have hd : period r/2 ∣ period r := ⟨2,by have hh := period_twice r hp; omega⟩
  by_contra hn
  have hn' : (i%period r)%(period r/2)≠(j%period r)%(period r/2) := by
    rwa [Nat.mod_mod_of_dvd _ hd,Nat.mod_mod_of_dvd _ hd]
  obtain ⟨z,hz⟩ := base_hist_separation r (i%period r) (j%period r) hr hp
    (Nat.mod_lt _ hc.1) (Nat.mod_lt _ hc.1) hn'
  exact hz (he _)

theorem cycle_prefix (r : ℕ) (hr : 9≤r) :
    ∃ P : Word, ∃ a : ℕ, P.sum=2 ∧
      (∀ z∈starts 0 P, -2≤z) ∧
      ∀ n : ℕ, orbit (transient r+n) (up r)=P++orbit (transient (r-8)+a+n) (up (r-8)) := by
  by_cases he : r%2=0
  · let h := r/2
    have hh : 5≤h := by dsimp [h]; omega
    have hr' : r=2*h := by dsimp [h]; omega
    have hs' : r-8=2*(h-4) := by omega
    let t := transient (2*(h-4))
    refine ⟨Pe,h-4-t,by decide,by simp [Pe, starts, annotate],?_⟩
    intro n
    have hc := even_after_entry h (t-(h-4)+n) hh
    rw [transient_recurrence r hr,hs',hr']
    change orbit (8+max t ((2*h-7)/2)+n) (up (2*h))=
      Pe++orbit (t+(h-4-t)+n) (up (2*(h-4)))
    have htime : 8+max t ((2*h-7)/2)+n=h+4+(t-(h-4)+n) := by omega
    rw [htime,hc]
    congr 2
    omega
  · let h := r/2
    have hh : 4≤h := by dsimp [h]; omega
    have hr' : r=2*h+1 := by dsimp [h]; omega
    have hs' : r-8=2*(h-4)+1 := by omega
    let t := transient (2*(h-4)+1)
    refine ⟨Po,h-3-t,by decide,by decide,?_⟩
    intro n
    have hc := odd_after_entry h (t-(h-3)+n) hh
    rw [transient_recurrence r hr,hs',hr']
    change orbit (8+max t ((2*h+1-7)/2)+n) (up (2*h+1))=
      Po++orbit (t+(h-3-t)+n) (up (2*(h-4)+1))
    have htime : 8+max t ((2*h+1-7)/2)+n=h+5+(t-(h-3)+n) := by omega
    rw [htime,hc]
    congr 2
    omega

theorem cycle_hist_phase (r i j : ℕ) (hp : 1<period r)
    (he : histEq (starts 0 (orbit (transient r+i) (up r)))
      (starts 0 (orbit (transient r+j) (up r)))) :
    i%(period r/2)=j%(period r/2) := by
  induction r using Nat.strong_induction_on generalizing i j with
  | h r ih =>
    by_cases hb : r≤8
    · exact base_hist_phase r i j hb hp he
    · have hr : 9≤r := by omega
      obtain ⟨P,a,hP,_,h⟩ := cycle_prefix r hr
      rw [h i,h j,starts_append,starts_append,hP,zero_add] at he
      have hh := histEq_cancel _ _ _ he
      rw [starts_shift 2 _,starts_shift 2 _] at hh
      have hh' := histEq_shift 2 _ _ hh
      have hp' : 1<period (r-8) := by rwa [← period_recurrence r (by omega)]
      have hshift := ih (r-8) (by omega) (a+i) (a+j) hp'
        (by simpa only [Nat.add_assoc] using hh')
      rw [period_recurrence r (by omega)]
      exact Nat.ModEq.add_left_cancel' a hshift

theorem cycle_min (r i : ℕ) :
    ∀ z∈starts 0 (orbit (transient r+i) (up r)), -2≤z := by
  induction r using Nat.strong_induction_on generalizing i with
  | h r ih =>
    by_cases hb : r≤8
    · have hc := all_residual_exact r
      rw [orbit_reduce _ _ _ hc.1 hc.2.1]
      exact base_cycle_min r (i%period r) hb (Nat.mod_lt _ hc.1)
    · have hr : 9≤r := by omega
      obtain ⟨P,a,hP,hmin,h⟩ := cycle_prefix r hr
      rw [h i,starts_append,hP,zero_add]
      intro z hz
      rw [List.mem_append] at hz
      rcases hz with hz|hz
      · exact hmin _ hz
      · rw [starts_shift,List.mem_map] at hz
        obtain ⟨v,hv,rfl⟩ := hz
        have hh := ih (r-8) (by omega) (a+i) v (by simpa only [Nat.add_assoc] using hv)
        omega

theorem degree_iso {m : ℕ} (x y : Fin m → Bool) (e : V m ≃ V m)
    (h : ∀ u v, adj x u v=adj y (e u) (e v)) (u : V m) :
    degree x u=degree y (e u) := by
  rw [degree_actual,degree_actual]
  calc
    _ = ∑ v : V m, weight (adj y (e u) (e v)) := by
      apply Finset.sum_congr rfl
      intro v _
      rw [h]
    _ = _ := Equiv.sum_comp e (fun v => weight (adj y (e u) v))

theorem degree_hist_actual {m : ℕ} (x : Fin m → Bool) (z : ℤ) :
    (∑ u : V m, (if |degree x u-(m:ℤ)|=z then 1 else 0 : ℕ))=
      2*((starts 0 (word x)).map abs).count z := by
  rw [starts_word,List.map_ofFn,count_ofFn_indicator,Fintype.sum_prod_type,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [Fintype.sum_bool,pair_abs,pair_abs]
  by_cases hz : |height x i|=z <;> simp [hz]

theorem iso_hist {m : ℕ} (x y : Fin m → Bool) (e : V m ≃ V m)
    (h : ∀ u v, adj x u v=adj y (e u) (e v)) :
    histEq ((starts 0 (word x)).map abs) ((starts 0 (word y)).map abs) := by
  intro z
  have hh : (∑ u : V m, (if |degree x u-(m:ℤ)|=z then 1 else 0 : ℕ))=
      (∑ u : V m, (if |degree y u-(m:ℤ)|=z then 1 else 0 : ℕ)) := by
    calc
      _ = ∑ u : V m, (if |degree y (e u)-(m:ℤ)|=z then 1 else 0 : ℕ) := by
        apply Finset.sum_congr rfl
        intro u _
        rw [degree_iso x y e h]
      _ = _ := Equiv.sum_comp e (fun v => if |degree y v-(m:ℤ)|=z then 1 else 0)
  rw [degree_hist_actual,degree_hist_actual] at hh
  omega

theorem abs_starts_neg (w : Word) :
    (starts 0 (negWord w)).map abs=(starts 0 w).map abs := by
  have h := starts_neg 0 w
  rw [neg_zero] at h
  rw [h,List.map_map]
  simp [Function.comp_def]

theorem map_abs_eq_self (a : List ℤ) (h : ∀ z∈a, 0≤z) : a.map abs=a := by
  induction a with
  | nil => rfl
  | cons z a ih =>
    rw [List.map_cons,abs_of_nonneg (h z (by simp)),ih]
    intro x hx
    exact h x (by simp [hx])

theorem cycle_min_small (r i : ℕ) (hr : r≤2) :
    ∀ z∈starts 0 (orbit (transient r+i) (up r)), -1≤z := by
  have hc := all_residual_exact r
  rw [orbit_reduce _ _ _ hc.1 hc.2.1]
  have hidx := Nat.mod_lt i hc.1
  generalize i%period r=j at *
  have h : (starts 0 (orbit (transient r+j) (up r))).all (fun z => decide (-1≤z))=true := by
    interval_cases r <;> norm_num [period] at hidx
    all_goals try subst j
    all_goals try interval_cases j
    all_goals decide
  intro z hz
  exact of_decide_eq_true ((List.all_eq_true.mp h) z hz)

theorem shifted_cycle_nonnegative (r i k : ℕ) (hk : 0<k) (hr : r≤2*k) :
    ∀ z∈starts (k:ℤ) (orbit (transient r+i) (up r)), 0≤z := by
  intro z hz
  rw [starts_shift,List.mem_map] at hz
  obtain ⟨v,hv,rfl⟩ := hz
  by_cases h : k=1
  · have hr' : r≤2 := by omega
    have hh := cycle_min_small r i hr' v hv
    omega
  · have hh := cycle_min r i v hv
    omega

theorem even_iso_phase (m k r i j : ℕ) (hk : 0<k) (hm : m=k*k+r) (hr : r≤2*k)
    (hp : 1<period r) (e : V m ≃ V m)
    (he : ∀ u v, adj (@signOrbit m (k-1+transient r+i)) u v=
      adj (@signOrbit m (k-1+transient r+j)) (e u) (e v)) :
    i%(period r/2)=j%(period r/2) := by
  have hh := iso_hist _ _ e he
  rw [signOrbit_word,signOrbit_word] at hh
  obtain ⟨b,hb⟩ := even_walk_after_entry m k r hk hm hr
  rw [show k-1+transient r+i=k-1+(transient r+i) by omega,
      show k-1+transient r+j=k-1+(transient r+j) by omega,hb,hb] at hh
  have hh' : histEq ((starts 0 (W k++orbit (transient r+i) (up r))).map abs)
    ((starts 0 (W k++orbit (transient r+j) (up r))).map abs) := by
    cases b <;> simpa only [Bool.false_eq_true,if_false,if_true,abs_starts_neg] using hh
  rw [starts_append,starts_append,W_sum,zero_add,List.map_append,List.map_append] at hh'
  have hs := histEq_cancel _ _ _ hh'
  rw [map_abs_eq_self _ (shifted_cycle_nonnegative r i k hk hr),
      map_abs_eq_self _ (shifted_cycle_nonnegative r j k hk hr),
      starts_shift (k:ℤ) _,starts_shift (k:ℤ) _] at hs
  exact cycle_hist_phase r i j hp (histEq_shift _ _ _ hs)

theorem even_iso_least_period (m k r n : ℕ) (hk : 0<k) (hm : m+1=k*k+r) (hr : r≤2*k)
    (hp : 1<period r) :
    let t := k-1+transient r
    (∃ e : V (m+1) ≃ V (m+1), ∀ u v,
        adj (@signOrbit (m+1) (t+n+period r/2)) u v=
        adj (@signOrbit (m+1) (t+n)) (e u) (e v)) ∧
    (∀ d : ℕ, 0 < d → d < period r/2 →
      ¬ ∃ e : V (m+1) ≃ V (m+1), ∀ u v,
        adj (@signOrbit (m+1) (t+n+d)) u v=
        adj (@signOrbit (m+1) (t+n)) (e u) (e v)) := by
  dsimp
  constructor
  · exact ⟨swapOuterEquiv m,graph_half_upper m k r n hk hm hr hp⟩
  · intro d hd hdp he
    obtain ⟨e,he⟩ := he
    have hh := even_iso_phase (m+1) k r (n+d) n hk hm hr hp e (by simpa only [Nat.add_assoc] using he)
    have hmod : d≡0 [MOD period r/2] := Nat.ModEq.add_left_cancel' n
      (by simpa only [Nat.add_zero] using hh : n+d≡n+0 [MOD period r/2])
    unfold Nat.ModEq at hmod
    rw [Nat.mod_eq_of_lt hdp,Nat.zero_mod] at hmod
    omega

#print axioms histEq_shift
#print axioms histEq_cancel
#print axioms period_twice
#print axioms base_hist_separation
#print axioms base_cycle_min
#print axioms base_hist_phase
#print axioms cycle_prefix
#print axioms cycle_hist_phase
#print axioms cycle_min
#print axioms degree_iso
#print axioms degree_hist_actual
#print axioms iso_hist
#print axioms abs_starts_neg
#print axioms map_abs_eq_self
#print axioms cycle_min_small
#print axioms shifted_cycle_nonnegative
#print axioms even_iso_phase
#print axioms even_iso_least_period

end EvenSwitchGraph
