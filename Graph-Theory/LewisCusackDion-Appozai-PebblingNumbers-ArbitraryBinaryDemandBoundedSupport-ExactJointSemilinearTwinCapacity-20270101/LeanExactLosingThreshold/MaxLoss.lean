import Lose
import Wrapper
open scoped BigOperators
namespace PebbleTwin
open PebbleBound
variable {V T : Type*} [Fintype V] [DecidableEq V] [Fintype T] [DecidableEq T]
omit [Fintype V] in theorem zero_loses (G : SimpleGraph V) (D : Stock V) (hD : D≠0) :
  ¬Reachable G 0 D := by
  rintro ⟨C,p,hRun,hle⟩
  cases hRun with
  | nil =>
    apply hD
    funext v
    exact Nat.eq_zero_of_le_zero (hle v)
  | cons => simp_all
theorem losing_bound (G : SimpleGraph V) (d : ℕ) (hd : DiameterAtMost G d)
  (C D : Stock V) (H : ¬Reachable G C D) :
  (∑ v,C v)≤Fintype.card V*(quota D d-1) := by
  have hC (v : V) : C v≤quota D d-1 := by
    by_contra! h
    have hV : quota D d≤C v := by omega
    obtain ⟨p,hp,hb⟩ := high_delivery G d hd C D v hV
    exact H (feasible_reachable G C D p hp)
  calc
    _ ≤ ∑ _ : V, (quota D d-1) := Finset.sum_le_sum (fun v _=>hC v)
    _ = _ := by simp
omit [DecidableEq V] in theorem lose_downward (G : SimpleGraph V) (τ : V → T) (D : Stock V) {m n : ℕ}
  (hmn : m≤n) : Lose G τ D n → Lose G τ D m := by
  rintro ⟨x,hx,hn,hlose⟩
  exact ⟨x,hx,hmn.trans hn,hlose⟩
theorem lose_threshold_exists_unique (G : SimpleGraph V) (τ : V → T) (D : Stock V)
  [Nonempty V] (hconn : G.Connected) (hD : D≠0) (hne : ∀ i,(fiber τ i).Nonempty)
  (ht : TargetSingleton τ D) (hc : CompleteAcross G τ) :
  ∃! m : ℕ, 1≤m ∧ Lose G τ D (m-1) ∧ ¬Lose G τ D m := by
  classical
  have hzero : Lose G τ D 0 :=
    (lose_exact G τ D hne ht hc 0).mpr ⟨0,Nat.zero_le _,zero_loses G D hD⟩
  let K := quota D G.diam
  have hbound : ¬Lose G τ D (Fintype.card V*(K-1)+1) := by
    intro h
    obtain ⟨C,hC,hlose⟩ := (lose_exact G τ D hne ht hc _).mp h
    have hh := losing_bound G G.diam (diameterAtMost_of_diam G hconn le_rfl) C D hlose
    change (∑ v,C v)≤Fintype.card V*(K-1) at hh
    omega
  have hEx : ∃ n, ¬Lose G τ D n := ⟨_,hbound⟩
  let m := Nat.find hEx
  have hm : ¬Lose G τ D m := Nat.find_spec hEx
  have hmpos : 1≤m := by
    by_contra! h
    have h' : m=0 := by omega
    rw [h'] at hm
    exact hm hzero
  have hbefore : Lose G τ D (m-1) := by
    by_contra hh
    have hmle : m≤m-1 := Nat.find_min' hEx hh
    omega
  refine ⟨m,⟨hmpos,hbefore,hm⟩,?_⟩
  intro n hn
  rcases lt_trichotomy n m with h|h|h
  · have hnle : n≤m-1 := by omega
    exact False.elim (hn.2.2 (lose_downward G τ D hnle hbefore))
  · exact h
  · have hmle : m≤n-1 := by omega
    exact False.elim (hm (lose_downward G τ D hmle hn.2.1))
theorem threshold_actual_maximum (G : SimpleGraph V) (τ : V → T) (D : Stock V)
  (hne : ∀ i,(fiber τ i).Nonempty) (ht : TargetSingleton τ D) (hc : CompleteAcross G τ) (m : ℕ) :
  (1≤m ∧ Lose G τ D (m-1) ∧ ¬Lose G τ D m) ↔
  (1≤m ∧ (∃ C : Stock V, (∑ v,C v)=m-1 ∧ ¬Reachable G C D) ∧
    ∀ C : Stock V, m≤∑ v,C v → Reachable G C D) := by
  constructor
  · rintro ⟨hm,hl,hno⟩
    obtain ⟨C,hC,hlose⟩ := (lose_exact G τ D hne ht hc _).mp hl
    have hguarantee : ∀ C : Stock V, m≤∑ v,C v → Reachable G C D := by
      intro S hS
      by_contra hL
      exact hno ((lose_exact G τ D hne ht hc m).mpr ⟨S,hS,hL⟩)
    have hlt : (∑ v,C v)<m := lt_of_not_ge (fun hge=>hlose (hguarantee C hge))
    exact ⟨hm,⟨C,by omega,hlose⟩,hguarantee⟩
  · rintro ⟨hm,⟨C,hC,hlose⟩,hguarantee⟩
    refine ⟨hm,(lose_exact G τ D hne ht hc _).mpr ⟨C,le_of_eq hC.symm,hlose⟩,?_⟩
    intro H
    obtain ⟨S,hS,hL⟩ := (lose_exact G τ D hne ht hc m).mp H
    exact hL (hguarantee S hS)
end PebbleTwin
#print axioms PebbleTwin.zero_loses
#print axioms PebbleTwin.losing_bound
#print axioms PebbleTwin.lose_downward
#print axioms PebbleTwin.lose_threshold_exists_unique
#print axioms PebbleTwin.threshold_actual_maximum
