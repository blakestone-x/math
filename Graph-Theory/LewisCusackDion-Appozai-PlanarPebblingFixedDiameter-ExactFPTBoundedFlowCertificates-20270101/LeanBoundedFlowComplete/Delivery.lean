import Execute
open scoped BigOperators
namespace PebbleBound
variable {V : Type*} [Fintype V] [DecidableEq V]
def scale (a : ℕ) (p : Flow V) : Flow V := fun u v => a*p u v
omit [DecidableEq V] in theorem incoming_scale (a : ℕ) (p : Flow V) (v : V) : incoming (scale a p) v=a*incoming p v := by simp [incoming,scale,Finset.mul_sum]
omit [DecidableEq V] in theorem outgoing_scale (a : ℕ) (p : Flow V) (v : V) : outgoing (scale a p) v=a*outgoing p v := by simp [outgoing,scale,Finset.mul_sum]
omit [DecidableEq V] in theorem total_scale (a : ℕ) (p : Flow V) : total (scale a p)=a*total p := by simp [total,outgoing_scale,Finset.mul_sum]
omit [Fintype V] [DecidableEq V] in theorem supported_scale (G : SimpleGraph V) (a : ℕ) (p : Flow V) (hp : Supported G p) :
  Supported G (scale a p) := by
  intro u v h
  exact hp u v (Nat.pos_of_ne_zero (fun hn => by simp [scale,hn] at h))
omit [Fintype V] [DecidableEq V] in theorem supported_finsum {X : Type*} [Fintype X] (G : SimpleGraph V) (p : X→Flow V)
  (H : ∀ x, Supported G (p x)) : Supported G (∑ x,p x) := by
  classical
  intro u v h
  simp only [Finset.sum_apply] at h
  obtain ⟨x,hx,hp⟩ := Finset.exists_ne_zero_of_sum_ne_zero (ne_of_gt h)
  exact H x u v (Nat.pos_of_ne_zero hp)
def pathFlow {G : SimpleGraph V} {u v : V} : G.Walk u v→Flow V
  | .nil => 0
  | .cons' u w _ _ p => scale (2^p.length) (arc u w)+pathFlow p
omit [Fintype V] in theorem pathFlow_supported {G : SimpleGraph V} {u v : V} (p : G.Walk u v) : Supported G (pathFlow p) := by
  induction p with
  | nil => simp [pathFlow,Supported]
  | cons hadj p ih =>
    exact supported_add G _ _ (supported_scale G _ _ (supported_arc G _ _ hadj)) ih
theorem pathFlow_total {G : SimpleGraph V} {u v : V} (p : G.Walk u v) :
  total (pathFlow p)+1=2^p.length := by
  induction p with
  | nil => simp [pathFlow,total_zero]
  | cons hadj p ih =>
    simp only [pathFlow,total_add,total_scale,total_arc,mul_one,SimpleGraph.Walk.length_cons,pow_succ]
    omega
theorem pathFlow_balance {G : SimpleGraph V} {u v : V} (p : G.Walk u v) (w : V) :
  2^p.length*unit u w+incoming (pathFlow p) w=unit v w+2*outgoing (pathFlow p) w := by
  induction p with
  | nil => simp [pathFlow,incoming_zero,outgoing_zero]
  | cons hadj p ih =>
    simp only [pathFlow,incoming_add,outgoing_add,incoming_scale,outgoing_scale,incoming_arc,outgoing_arc,SimpleGraph.Walk.length_cons,pow_succ]
    nlinarith
def DiameterAtMost (G : SimpleGraph V) (d : ℕ) : Prop :=
  ∀ u v : V, ∃ p : G.Walk u v, p.length≤d
def demandTotal (D : Stock V) : ℕ := ∑ v,D v
def quota (D : Stock V) (d : ℕ) : ℕ := demandTotal D*2^d
omit [DecidableEq V] in theorem incoming_le_total (p : Flow V) (w : V) : incoming p w≤total p := by
  unfold incoming total outgoing
  exact Finset.sum_le_sum (fun u _ => Finset.single_le_sum (fun j _ => Nat.zero_le _) (Finset.mem_univ w))
omit [DecidableEq V] in theorem outgoing_le_total (p : Flow V) (w : V) : outgoing p w≤total p :=
  Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ w)
theorem high_delivery (G : SimpleGraph V) (d : ℕ) (hdiam : DiameterAtMost G d) (C D : Stock V)
  (u : V) (hhigh : quota D d≤C u) : ∃ p : Flow V, Feasible G C D p ∧ Bounded (quota D d) p := by
  classical
  choose walk hlen using hdiam u
  let p : Flow V := ∑ x : V, scale (D x) (pathFlow (walk x))
  have HS : Supported G p := supported_finsum G _ (fun x => supported_scale G _ _ (pathFlow_supported (walk x)))
  have hpow (x : V) : 2^(walk x).length≤2^d := Nat.pow_le_pow_right (by norm_num) (hlen x)
  have hs : ∑ x, D x*2^(walk x).length≤quota D d := by
    calc
      _ ≤ ∑ x, D x*2^d := Finset.sum_le_sum (fun x _ => Nat.mul_le_mul_left _ (hpow x))
      _ = _ := by rw [← Finset.sum_mul]; rfl
  have HT : total p≤quota D d := by
    dsimp [p]
    rw [total_finsum]
    simp only [total_scale]
    apply le_trans _ hs
    apply Finset.sum_le_sum
    intro x hx
    apply Nat.mul_le_mul_left
    have H := pathFlow_total (walk x)
    omega
  refine ⟨p,⟨HS,?_⟩,fun v => ⟨(incoming_le_total p v).trans HT,(outgoing_le_total p v).trans HT⟩⟩
  intro v
  have hEq (x : V) :
      D x*(2^(walk x).length*unit u v)+D x*incoming (pathFlow (walk x)) v =
        D x*unit x v+2*(D x*outgoing (pathFlow (walk x)) v) := by
    have H := congrArg (fun a : ℕ => D x*a) (pathFlow_balance (walk x) v)
    nlinarith
  have H : (∑ x, D x*(2^(walk x).length*unit u v)) + incoming p v = D v+2*outgoing p v := by
    have H := Finset.sum_congr (rfl : (Finset.univ:Finset V)=Finset.univ) (fun x _ => hEq x)
    simp only [Finset.sum_add_distrib,← Finset.mul_sum] at H
    have hd : ∑ x, D x*unit x v=D v := by simp [unit]
    rw [hd] at H
    simpa only [p,incoming_finsum,outgoing_finsum,incoming_scale,outgoing_scale] using H
  have hstock : (∑ x, D x*(2^(walk x).length*unit u v)) ≤ C v := by
    by_cases h : v=u
    · subst v
      simpa [unit] using hs.trans hhigh
    · simp [unit,h]
  omega
end PebbleBound
#print axioms PebbleBound.scale
#print axioms PebbleBound.incoming_scale
#print axioms PebbleBound.outgoing_scale
#print axioms PebbleBound.total_scale
#print axioms PebbleBound.supported_scale
#print axioms PebbleBound.supported_finsum
#print axioms PebbleBound.pathFlow
#print axioms PebbleBound.pathFlow_supported
#print axioms PebbleBound.pathFlow_total
#print axioms PebbleBound.pathFlow_balance
#print axioms PebbleBound.DiameterAtMost
#print axioms PebbleBound.demandTotal
#print axioms PebbleBound.quota
#print axioms PebbleBound.incoming_le_total
#print axioms PebbleBound.outgoing_le_total
#print axioms PebbleBound.high_delivery
