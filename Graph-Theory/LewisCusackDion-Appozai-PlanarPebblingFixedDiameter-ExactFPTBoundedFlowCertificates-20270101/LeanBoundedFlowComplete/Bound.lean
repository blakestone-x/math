import Delivery
open scoped BigOperators
namespace PebbleBound
variable {V : Type*} [Fintype V] [DecidableEq V]
def PrefixGood (C S : Stock V) (q r : Flow V) (K : ℕ) : Prop :=
  (∀ v, C v+incoming q v=S v+2*outgoing q v) ∧
  (∀ v, C v+incoming q v≤K) ∧
  (∀ v, 0<outgoing q v→incoming r v=0)
omit [DecidableEq V] in theorem prefix_bound (C S : Stock V) (q r : Flow V) (K : ℕ) (H : PrefixGood C S q r K) :
  Bounded K q := by
  intro v
  have h1 := H.1 v
  have h2 := H.2.1 v
  omega
omit [DecidableEq V] in theorem prefix_append_feasible (G : SimpleGraph V) (C S D : Stock V) (q r p : Flow V) (K : ℕ)
  (H : PrefixGood C S q r K) (hs : Supported G q) (hp : Feasible G S D p) :
  Feasible G C D (q+p) := by
  refine ⟨supported_add G _ _ hs hp.1,?_⟩
  intro v
  rw [incoming_add,outgoing_add]
  have h1 := H.1 v
  have h2 := hp.2 v
  omega
omit [DecidableEq V] in theorem bounded_add {a b : ℕ} {p q : Flow V} (hp : Bounded a p) (hq : Bounded b q) : Bounded (a+b) (p+q) := by
  intro v
  rw [incoming_add,outgoing_add]
  exact ⟨Nat.add_le_add (hp v).1 (hq v).1,Nat.add_le_add (hp v).2 (hq v).2⟩
theorem prefix_step (G : SimpleGraph V) (C S : Stock V) (q r : Flow V) (K : ℕ)
  (H : PrefixGood C S q r K) (hsmall : ∀ w, S w<K) (u v : V) (hadj : G.Adj u v)
  (hc : 2≤S u) (hin : incoming r u=0) (hpos : 0<r u v) :
  PrefixGood C (stockStep S u v) (q+arc u v) (r-arc u v) K := by
  have hrv : 0 < incoming r v := lt_of_lt_of_le hpos
    (show r u v ≤ incoming r v from Finset.single_le_sum (fun w _ => Nat.zero_le (r w v)) (Finset.mem_univ u))
  have hqv : outgoing q v=0 := by
    by_contra hh
    have H1 := H.2.2 v (Nat.pos_of_ne_zero hh)
    omega
  refine ⟨?_,?_,?_⟩
  · intro w
    rw [incoming_add,outgoing_add,incoming_arc,outgoing_arc]
    have h1 := H.1 w
    have h2 := step_balance S u v w hadj.ne hc
    omega
  · intro w
    rw [incoming_add,incoming_arc]
    by_cases hw : w=v
    · subst w
      have h1 := H.1 v
      have h2 := hsmall v
      simp [unit]
      omega
    · simpa [unit,hw] using H.2.1 w
  · intro w h
    rw [outgoing_add,outgoing_arc] at h
    have hmono : incoming (r-arc u v) w ≤ incoming r w := sum_mono_in (sub_le _ _) w
    by_cases hq : 0<outgoing q w
    · have h0 := H.2.2 w hq
      omega
    · have hw : w=u := by
        by_contra Hne
        simp [unit,Hne] at h
        omega
      subst w
      omega
theorem bounded_from_prefix (G : SimpleGraph V) (d : ℕ) (hdiam : DiameterAtMost G d)
  (C S D : Stock V) (q r : Flow V) (H : PrefixGood C S q r (quota D d))
  (hs : Supported G q) (Hr : Feasible G S D r) (ha : Acyclic r) :
  ∃ p : Flow V, Feasible G C D p ∧ Bounded (2*quota D d) p := by
  classical
  by_cases hhigh : ∃ v, quota D d≤S v
  · obtain ⟨v,hv⟩ := hhigh
    obtain ⟨p,hp,hbound⟩ := high_delivery G d hdiam S D v hv
    have Hq := prefix_bound C S q r _ H
    have Hb := bounded_add Hq hbound
    rw [← two_mul] at Hb
    exact ⟨q+p,prefix_append_feasible G C S D q r p _ H hs hp,Hb⟩
  have hsmall : ∀ v, S v<quota D d := fun v => lt_of_not_ge (fun hv => hhigh ⟨v,hv⟩)
  by_cases hz : total r=0
  · have hzero := (total_eq_zero_iff r).mp hz
    subst r
    have hq := prefix_bound C S q 0 _ H
    refine ⟨q,⟨hs,?_⟩,?_⟩
    · intro v
      have hd : D v≤S v := by simpa [incoming_zero,outgoing_zero] using Hr.2 v
      have heq := H.1 v
      omega
    · intro v
      obtain ⟨h1,h2⟩ := hq v
      omega
  have hpos : 0<total r := Nat.pos_of_ne_zero hz
  obtain ⟨u,v,hin,hp⟩ := source_arc r ha hpos
  obtain ⟨hadj,hc,Hr'⟩ := step_and_remainder G S D r Hr u v hp hin
  let remain := r-arc u v
  have hnew := prefix_step G C S q r _ H hsmall u v hadj hc hin hp
  have hsup := supported_add G q (arc u v) hs (supported_arc G u v hadj)
  have hac := acyclic_mono (sub_le r (arc u v)) ha
  have heq : arc u v+remain=r := sub_add_of_le (arc_le_of_positive hp)
  have hlt : total remain<total r := by rw [← heq,total_add,total_arc]; omega
  exact bounded_from_prefix G d hdiam C (stockStep S u v) D (q+arc u v) remain hnew hsup Hr' hac
termination_by total r
theorem bounded_certificate (G : SimpleGraph V) (d : ℕ) (hdiam : DiameterAtMost G d) (C D : Stock V)
  (h : Reachable G C D) :
  ∃ p : Flow V, Feasible G C D p ∧ Bounded (2*quota D d) p := by
  classical
  by_cases hhigh : ∃ v, quota D d≤C v
  · obtain ⟨u,hu⟩ := hhigh
    obtain ⟨p,hp,hb⟩ := high_delivery G d hdiam C D u hu
    refine ⟨p,hp,fun v => ?_⟩
    obtain ⟨h1,h2⟩ := hb v
    omega
  obtain ⟨p,hp⟩ := reachable_flow G C D h
  obtain ⟨r,hr,Hr,ha⟩ := acyclic_minimize G C D p hp
  have H : PrefixGood C C 0 r (quota D d) := by
    refine ⟨by simp [incoming_zero,outgoing_zero],?_,by simp [outgoing_zero]⟩
    intro v
    rw [incoming_zero,add_zero]
    exact Nat.le_of_lt (lt_of_not_ge (fun h' => hhigh ⟨v,h'⟩))
  exact bounded_from_prefix G d hdiam C C D 0 r H (by simp [Supported]) Hr ha
theorem bounded_equiv (G : SimpleGraph V) (d : ℕ) (hdiam : DiameterAtMost G d) (C D : Stock V) :
  Reachable G C D ↔ ∃ p : Flow V, Feasible G C D p ∧ Bounded (2*quota D d) p :=
  ⟨bounded_certificate G d hdiam C D,fun ⟨p,hp,_⟩ => feasible_reachable G C D p hp⟩
theorem bounded_acyclic_equiv (G : SimpleGraph V) (d : ℕ) (hdiam : DiameterAtMost G d) (C D : Stock V) :
  Reachable G C D ↔ ∃ p : Flow V, Feasible G C D p ∧ Bounded (2*quota D d) p ∧ Acyclic p := by
  constructor
  · intro H
    obtain ⟨p,hp,hb⟩ := bounded_certificate G d hdiam C D H
    obtain ⟨q,hq,Hq,ha⟩ := acyclic_minimize G C D p hp
    exact ⟨q,Hq,fun v => ⟨(sum_mono_in hq v).trans (hb v).1,(sum_mono_out hq v).trans (hb v).2⟩,ha⟩
  · rintro ⟨p,hp,hb,ha⟩
    exact feasible_reachable G C D p hp
theorem bounded_execution (G : SimpleGraph V) (d : ℕ) (hdiam : DiameterAtMost G d) (C D : Stock V)
    (H : Reachable G C D) :
  ∃ T : Stock V, ∃ p : Flow V, Run G C T p ∧ D≤T ∧
    total p≤(2*quota D d)*Fintype.card V := by
  obtain ⟨p,hp,hb,ha⟩ := (bounded_acyclic_equiv G d hdiam C D).mp H
  obtain ⟨T,hT,hD⟩ := execute_acyclic G C D p hp ha
  refine ⟨T,p,hT,hD,?_⟩
  calc
    total p ≤ ∑ v : V, 2*quota D d := Finset.sum_le_sum (fun v _ => (hb v).2)
    _ = _ := by simp [mul_comm]
end PebbleBound
#print axioms PebbleBound.PrefixGood
#print axioms PebbleBound.prefix_bound
#print axioms PebbleBound.prefix_append_feasible
#print axioms PebbleBound.bounded_add
#print axioms PebbleBound.prefix_step
#print axioms PebbleBound.bounded_from_prefix
#print axioms PebbleBound.bounded_certificate
#print axioms PebbleBound.bounded_equiv
#print axioms PebbleBound.bounded_acyclic_equiv
#print axioms PebbleBound.bounded_execution
