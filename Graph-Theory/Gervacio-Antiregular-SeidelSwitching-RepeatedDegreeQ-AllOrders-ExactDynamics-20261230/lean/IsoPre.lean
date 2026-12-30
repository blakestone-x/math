import IsoLower
namespace EvenSwitchGraph
open SwitchingWalk

theorem repeated_iso {m : ℕ} (x y : Fin m → Bool) (e : V m ≃ V m)
    (h : ∀ u v, adj x u v=adj y (e u) (e v)) (u : V m) :
    Repeated x u ↔ Repeated y (e u) := by
  constructor
  · rintro ⟨v,hv,hd⟩
    exact ⟨e v,fun he => hv (e.injective he),by rw [← degree_iso x y e h,← degree_iso x y e h,hd]⟩
  · rintro ⟨v,hv,hd⟩
    obtain ⟨w,rfl⟩ := e.surjective v
    exact ⟨w,fun he => hv (congrArg e he),by rw [degree_iso x y e h,degree_iso x y e h,hd]⟩

theorem Q_iso {m : ℕ} (x y : Fin m → Bool) (e : V m ≃ V m)
    (h : ∀ u v, adj x u v=adj y (e u) (e v)) :
    ∀ u v, QAdj x u v=QAdj y (e u) (e v) := by
  classical
  intro u v
  unfold QAdj
  rw [h u v]
  congr 1 <;> apply Bool.eq_iff_iff.mpr <;> simp [repeated_iso x y e h]

def OrbitIso {m : ℕ} (i j : ℕ) (e : V m ≃ V m) : Prop :=
    ∀ u v, adj (@signOrbit m i) u v=adj (@signOrbit m j) (e u) (e v)

theorem OrbitIso.shift {m i j : ℕ} {e : V m ≃ V m} (h : OrbitIso i j e) (n : ℕ) :
    OrbitIso (i+n) (j+n) e := by
  induction n with
  | zero => simpa using h
  | succ n ih =>
    intro u v
    rw [Nat.add_succ,Nat.add_succ,← graphOrbit_step,← graphOrbit_step]
    exact Q_iso _ _ e ih u v

theorem OrbitIso.trans {m i j k : ℕ} {e f : V m ≃ V m}
    (h : OrbitIso i j e) (h' : OrbitIso j k f) :
    OrbitIso i k (e.trans f) := by
  intro u v
  exact (h u v).trans (h' (e u) (e v))

theorem OrbitIso.step_power {m i q : ℕ} {e : Equiv.Perm (V m)}
    (h : OrbitIso i (i+q) e) (n : ℕ) :
    OrbitIso i (i+q*n) (e^n) := by
  induction n with
  | zero =>
    intro u v
    simp
  | succ n ih =>
    have h' := h.shift (q*n)
    have hh : OrbitIso (i+q*n) (i+q*(n+1)) e := by
      convert h' using 1; ring
    have hc := ih.trans hh
    rw [pow_succ']
    exact hc

theorem finite_perm_power_one {α : Type*} [Finite α] (e : Equiv.Perm α) :
    ∃ n : ℕ, 0<n ∧ e^n=1 := by
  haveI : Finite (Equiv.Perm α) := Finite.of_injective (fun f : Equiv.Perm α => (f:α→α)) (by intro f g h; ext a; exact congrFun h a)
  obtain ⟨i,j,hne,he⟩ := Finite.exists_ne_map_eq_of_infinite (fun n : ℕ => e^n)
  rcases lt_or_gt_of_ne hne with hij|hji
  · refine ⟨j-i,by omega,?_⟩
    rw [show j=i+(j-i) by omega,pow_add] at he
    exact mul_left_cancel (by simpa using he.symm : e^i*e^(j-i)=e^i*1)
  · refine ⟨i-j,by omega,?_⟩
    rw [show i=j+(i-j) by omega,pow_add] at he
    exact mul_left_cancel (by simpa using he : e^j*e^(i-j)=e^j*1)

theorem even_iso_no_early {m k r i j : ℕ} (hk : 0<k) (hm : m+1=k*k+r) (hr : r≤2*k)
    (hij : i < j) {e : V (m+1) ≃ V (m+1)} (h : OrbitIso i j e) :
    k-1+transient r ≤ i := by
  let q := j-i
  have hq : 0<q := by dsimp [q]; omega
  have hh : OrbitIso i (i+q) e := by simpa only [show i+q=j by dsimp [q]; omega] using h
  obtain ⟨n,hn,he⟩ := finite_perm_power_one e
  have hp := hh.step_power n
  rw [he] at hp
  have hret : ∀ u v, adj (@signOrbit (m+1) i) u v=adj (@signOrbit (m+1) (i+q*n)) u v := by
    intro u v
    simpa using hp u v
  exact (even_graph_exact m k r hk hm hr).2.2 i (i+q*n) (by have := Nat.mul_pos hq hn; omega) hret |>.1

theorem actual_even_iso_classification (m : ℕ) :
    let k := (m+1).sqrt
    let r := m+1-k*k
    let T := k-1+transient r
    let I := max 1 (period r/2)
    0 < I ∧ (∃ e : V (m+1) ≃ V (m+1), OrbitIso (T+I) T e) ∧
    ∀ i j : ℕ, i < j → (∃ e : V (m+1) ≃ V (m+1), OrbitIso i j e) →
      T ≤ i ∧ I ∣ j-i := by
  dsimp
  let k := (m+1).sqrt
  let r := m+1-k*k
  let T := k-1+transient r
  have hpar := sqrt_parameters (m+1) (by omega)
  change 0<k ∧ m+1=k*k+r ∧ r≤2*k at hpar
  obtain ⟨hk,hm,hr⟩ := hpar
  change 0<max 1 (period r/2) ∧
    (∃ e : V (m+1) ≃ V (m+1), OrbitIso (T+max 1 (period r/2)) T e) ∧
    ∀ i j : ℕ, i < j → (∃ e : V (m+1) ≃ V (m+1), OrbitIso i j e) → T ≤ i ∧ max 1 (period r/2) ∣ j-i
  have hp := (all_residual_exact r).1
  by_cases h : 1<period r
  · have hhalf : 1≤period r/2 := by omega
    rw [max_eq_right hhalf]
    refine ⟨by omega,⟨swapOuterEquiv m,?_⟩,?_⟩
    · intro u v
      have hh := graph_half_upper m k r 0 hk hm hr h u v
      simpa only [Nat.add_zero] using hh
    · intro i j hij hex
      obtain ⟨e,he⟩ := hex
      have hi := even_iso_no_early hk hm hr hij he
      change T ≤ i at hi
      have hj : T ≤ j := by omega
      have hh := even_iso_phase (m+1) k r (i-T) (j-T) hk hm hr h e
        (by simpa only [← Nat.add_assoc,show k-1+transient r+(i-T)=i by dsimp [T] at hi; omega,
          show k-1+transient r+(j-T)=j by dsimp [T] at hj; omega] using he)
      have hm' : (i-T)+(j-i)≡(i-T)+0 [MOD period r/2] := by
        change ((i-T)+(j-i))%(period r/2)=((i-T)+0)%(period r/2)
        rw [show i-T+(j-i)=j-T by omega,Nat.add_zero,hh]
      have hz := Nat.ModEq.add_left_cancel' (i-T) hm'
      exact ⟨hi,Nat.dvd_of_mod_eq_zero (by simpa [Nat.ModEq] using hz)⟩
  · have he : period r=1 := by omega
    rw [he]
    simp only [Nat.reduceDiv,max_eq_left (by decide : 0≤1),Nat.one_pos,true_and,one_dvd,and_true]
    refine ⟨⟨Equiv.refl _,?_⟩,?_⟩
    · intro u v
      have hh := (even_graph_exact m k r hk hm hr).2.1 u v
      change adj (@signOrbit (m+1) (T+period r)) u v=adj (@signOrbit (m+1) T) u v at hh
      simpa [he] using hh
    · intro i j hij hex
      obtain ⟨e,he⟩ := hex
      exact even_iso_no_early hk hm hr hij he

#print axioms repeated_iso
#print axioms Q_iso
#print axioms OrbitIso.shift
#print axioms OrbitIso.trans
#print axioms OrbitIso.step_power
#print axioms finite_perm_power_one
#print axioms even_iso_no_early
#print axioms actual_even_iso_classification

end EvenSwitchGraph
