import Mathlib.Tactic
namespace K11Balls
structure Ball where
  u : Fin 11
  v : Fin 11
  x : ℕ
  color : Fin 5
deriving DecidableEq
def balls : List Ball := [⟨5,0,20,0⟩,⟨4,1,12,0⟩,⟨3,2,22,0⟩,⟨2,7,23,0⟩,⟨8,5,19,0⟩,⟨1,9,20,0⟩,⟨9,3,21,0⟩,⟨0,10,21,0⟩,⟨10,2,22,0⟩,⟨6,6,0,0⟩,⟨5,1,22,1⟩,⟨0,2,12,1⟩,⟨3,4,12,1⟩,⟨2,6,19,1⟩,⟨6,4,20,1⟩,⟨1,8,23,1⟩,⟨9,5,21,1⟩,⟨10,1,22,1⟩,⟨4,10,21,1⟩,⟨7,7,0,1⟩,⟨5,2,22,2⟩,⟨1,3,12,2⟩,⟨4,0,17,2⟩,⟨6,3,19,2⟩,⟨0,6,18,2⟩,⟨3,7,20,2⟩,⟨7,5,21,2⟩,⟨2,9,23,2⟩,⟨10,5,21,2⟩,⟨8,8,0,2⟩,⟨5,3,12,3⟩,⟨2,4,12,3⟩,⟨1,0,20,3⟩,⟨6,1,19,3⟩,⟨7,0,20,3⟩,⟨4,7,19,3⟩,⟨8,3,22,3⟩,⟨0,8,21,3⟩,⟨3,10,23,3⟩,⟨9,9,0,3⟩,⟨4,5,22,4⟩,⟨3,0,19,4⟩,⟨1,2,19,4⟩,⟨5,6,23,4⟩,⟨7,1,18,4⟩,⟨2,8,20,4⟩,⟨8,4,21,4⟩,⟨9,4,21,4⟩,⟨0,9,20,4⟩,⟨10,10,0,4⟩]
def b (i : Fin 50) : Ball := balls.get ⟨i.val,i.isLt⟩
def vd (u v : Fin 11) : ℕ := if u=v then 0 else 48
def dv (u : Fin 11) (p : Ball) : ℕ := min (vd u p.u+p.x) (vd u p.v+(48-p.x))
def sameEdge (p q : Ball) : Prop := (p.u=q.u ∧ p.v=q.v) ∨ (p.u=q.v ∧ p.v=q.u)
instance (p q : Ball) : Decidable (sameEdge p q) := by unfold sameEdge; infer_instance
def dc (p q : Ball) : ℕ :=
  min (dv p.u q+p.x) (dv p.v q+(48-p.x))
set_option maxHeartbeats 0 in
theorem exact_disjoint : ∀ i j : Fin 50, i≠j → (b i).color=(b j).color →
    ¬sameEdge (b i) (b j) ∧ 48<dc (b i) (b j) := by decide
set_option maxHeartbeats 0 in
theorem exact_valid : ∀ i : Fin 50, (b i).u=(b i).v ∧ (b i).x=0 ∨
    (b i).u≠(b i).v ∧ 12≤(b i).x ∧ (b i).x≤23 := by decide
set_option maxHeartbeats 0 in
theorem vertex_reach : ∀ u : Fin 11, ∃ i : Fin 50, dv u (b i)≤12 := by decide
set_option maxHeartbeats 0 in
theorem host_or_centers : ∀ u v : Fin 11, u≠v →
    (∃ i : Fin 50, (b i).u=u ∧ (b i).v=v ∧ 12≤(b i).x ∧ (b i).x≤23) ∨
    (∃ i : Fin 50, (b i).u=v ∧ (b i).v=u ∧ 12≤(b i).x ∧ (b i).x≤23) ∨
    ((∃ i : Fin 50, dv u (b i)=0) ∧ (∃ j : Fin 50, dv v (b j)=0)) := by decide
def Reach (u v : Fin 11) (t : ℝ) (p : Ball) : Prop :=
  t+(dv u p:ℝ)≤24 ∨ (48-t)+(dv v p:ℝ)≤24 ∨
    (p.u=u ∧ p.v=v ∧ |t-(p.x:ℝ)|≤24) ∨
    (p.u=v ∧ p.v=u ∧ |48-t-(p.x:ℝ)|≤24)
theorem continuous_cover (u v : Fin 11) (huv : u≠v) (t : ℝ) (ht : 0≤t) (ht' : t≤48) :
    ∃ i : Fin 50, Reach u v t (b i) := by
  rcases host_or_centers u v huv with ⟨i,hi,hj,hx,hx'⟩|⟨i,hi,hj,hx,hx'⟩|⟨⟨i,hi⟩,⟨j,hj⟩⟩
  · by_cases h : t≤(b i).x+24
    · have hx'' : ((b i).x:ℝ)≤23 := by exact_mod_cast hx'
      exact ⟨i,Or.inr (Or.inr (Or.inl ⟨hi,hj,abs_le.mpr ⟨by linarith,by linarith⟩⟩))⟩
    · obtain ⟨j,hj'⟩ := vertex_reach v
      refine ⟨j,Or.inr (Or.inl ?_)⟩
      have h1 : (12:ℝ)≤(b i).x := by exact_mod_cast hx
      have h2 : (dv v (b j):ℝ)≤12 := by exact_mod_cast hj'
      linarith
  · by_cases h : 48-t≤(b i).x+24
    · refine ⟨i,Or.inr (Or.inr (Or.inr ⟨hi,hj,abs_le.mpr ⟨?_,?_⟩⟩))⟩
      · have h1 : ((b i).x:ℝ)≤23 := by exact_mod_cast hx'
        linarith
      · linarith
    · obtain ⟨j,hj'⟩ := vertex_reach u
      refine ⟨j,Or.inl ?_⟩
      have h1 : (12:ℝ)≤(b i).x := by exact_mod_cast hx
      have h2 : (dv u (b j):ℝ)≤12 := by exact_mod_cast hj'
      linarith
  · by_cases h : t≤24
    · exact ⟨i,Or.inl (by simp [hi,h])⟩
    · exact ⟨j,Or.inr (Or.inl (by simp [hj]; linarith))⟩
open Finset
theorem missing_tail {n : ℕ} (E : Finset (Fin n × Fin n)) (eps : Fin n × Fin n → ℝ)
    (he : E.Nonempty) (hd : ∀ e∈E, ∀ f∈E, e.2=f.1 → eps f < eps e) :
    ∃ e∈E, e.2 ∉ E.image Prod.fst := by
  obtain ⟨e,he,hmin⟩ := exists_min_image E eps he
  refine ⟨e,he,?_⟩
  intro h
  obtain ⟨f,hf,hfe⟩ := mem_image.mp h
  exact (not_lt_of_ge (hmin f hf)) (hd e he f hf hfe.symm)
theorem directed_color_bound {n : ℕ} (_hn : 0<n) (E : Finset (Fin n × Fin n))
    (eps : Fin n × Fin n → ℝ) (hi : Set.InjOn (fun e : Fin n × Fin n => e.1) (E : Set (Fin n × Fin n)))
    (hd : ∀ e∈E, ∀ f∈E, e.2=f.1 → eps f < eps e) :
    E.card≤n-1 := by
  by_cases h : E.Nonempty
  · obtain ⟨e,_,hm⟩ := missing_tail E eps h hd
    have hs : E.image Prod.fst⊆univ.erase e.2 := by
      intro x hx
      exact mem_erase.mpr ⟨fun he => hm (he ▸ hx),mem_univ _⟩
    have hb := card_le_card hs
    rw [card_image_of_injOn hi,card_erase_of_mem (mem_univ _),card_univ] at hb
    simpa using hb
  · simp [not_nonempty_iff_eq_empty.mp h]
theorem centered_color_bound {n : ℕ} (_hn : 2≤n) (E : Finset (Fin n × Fin n))
    (eps : Fin n × Fin n → ℝ) (hi : Set.InjOn (fun e : Fin n × Fin n => e.1) (E : Set (Fin n × Fin n)))
    (hd : ∀ e∈E, ∀ f∈E, e.2=f.1 → eps f < eps e)
    (z : Fin n) (hz : ∀ e∈E, e.1≠z ∧ e.2≠z) :
    E.card≤n-2 := by
  by_cases h : E.Nonempty
  · obtain ⟨e,he,hm⟩ := missing_tail E eps h hd
    have hs : E.image Prod.fst⊆(univ.erase z).erase e.2 := by
      intro x hx
      obtain ⟨f,hf,hfx⟩ := mem_image.mp hx
      exact mem_erase.mpr ⟨fun heq => hm (heq ▸ hx),mem_erase.mpr
        ⟨fun heq => (hz f hf).1 (hfx.trans heq),mem_univ _⟩⟩
    have hb := card_le_card hs
    rw [card_image_of_injOn hi,card_erase_of_mem (mem_erase.mpr ⟨(hz e he).2,mem_univ _⟩),
      card_erase_of_mem (mem_univ _),card_univ] at hb
    simp at hb
    omega
  · simp [not_nonempty_iff_eq_empty.mp h]
theorem lower_small_orders (n c k : ℕ) (hn : 2≤n) (hn' : n≤10) (hk : k≤c)
    (h : n*(n-1)+2*k≤2*c*(n-1)+k*(k-1)) :
    (n+1)/2≤c := by
  by_contra hh
  have hc : c≤4 := by omega
  have hk' : k≤4 := le_trans hk hc
  interval_cases n <;> interval_cases c <;> interval_cases k <;> omega
theorem lower_eleven (c k : ℕ) (hk : k≤c)
    (h : 11*10+2*k≤2*c*10+k*(k-1)) :
    5≤c := by
  by_contra hh
  have hc : c≤4 := by omega
  have hk' : k≤4 := le_trans hk hc
  interval_cases c <;> interval_cases k <;> omega
end K11Balls

#print axioms K11Balls.exact_disjoint
#print axioms K11Balls.exact_valid
#print axioms K11Balls.vertex_reach
#print axioms K11Balls.host_or_centers
#print axioms K11Balls.continuous_cover
#print axioms K11Balls.missing_tail
#print axioms K11Balls.directed_color_bound
#print axioms K11Balls.centered_color_bound
#print axioms K11Balls.lower_small_orders
#print axioms K11Balls.lower_eleven
