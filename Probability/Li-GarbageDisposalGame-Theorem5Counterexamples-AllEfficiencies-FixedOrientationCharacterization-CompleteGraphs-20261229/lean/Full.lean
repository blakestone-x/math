import Mathlib.Tactic
namespace ScoreOrientation
open Finset
variable {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]
variable (a b : E → V)

def winner (o : E → Bool) (e : E) : V := if o e then a e else b e
def loser (o : E → Bool) (e : E) : V := if o e then b e else a e

def contribution (o : E → Bool) (e : E) (x : V) : ℤ :=
  (if x = winner a b o e then 1 else 0) - (if x = loser a b o e then 1 else 0)

def score (o : E → Bool) (x : V) : ℤ := ∑ e : E, contribution a b o e x

def potential (o : E → Bool) : ℤ := ∑ x : V, (score a b o x)^2

def flip (o : E → Bool) (e : E) : E → Bool := Function.update o e (!o e)

omit [Fintype V] [DecidableEq V] [Fintype E] in
theorem flip_winner (o : E → Bool) (e : E) :
    winner a b (flip o e) e = loser a b o e := by
  cases h : o e <;> simp [winner,loser,flip,h]
omit [Fintype V] [DecidableEq V] [Fintype E] in
theorem flip_loser (o : E → Bool) (e : E) :
    loser a b (flip o e) e = winner a b o e := by
  cases h : o e <;> simp [winner,loser,flip,h]
omit [Fintype V] [Fintype E] in
theorem flip_contrib_self (o : E → Bool) (e : E) (x : V) :
    contribution a b (flip o e) e x = -contribution a b o e x := by
  rw [contribution,flip_winner,flip_loser,contribution]
  ring
omit [Fintype V] [Fintype E] in
theorem flip_contrib_other (o : E → Bool) (e f : E) (x : V) (hne : f ≠ e) :
    contribution a b (flip o e) f x = contribution a b o f x := by
  unfold contribution winner loser flip
  rw [Function.update_of_ne hne]

omit [Fintype V] in
theorem flip_score (o : E → Bool) (e : E) (x : V) :
    score a b (flip o e) x = score a b o x - 2 * contribution a b o e x := by
  unfold score
  rw [← Finset.sum_erase_add univ (fun f => contribution a b (flip o e) f x)
      (Finset.mem_univ e),
      ← Finset.sum_erase_add univ (fun f => contribution a b o f x) (Finset.mem_univ e),
      flip_contrib_self]
  have hsum : ∑ f ∈ (univ : Finset E).erase e, contribution a b (flip o e) f x =
      ∑ f ∈ (univ : Finset E).erase e, contribution a b o f x := by
    apply Finset.sum_congr rfl
    intro f hf
    exact flip_contrib_other a b o e f x (Finset.mem_erase.mp hf).1
  rw [hsum]
  ring

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem winner_ne_loser (o : E → Bool) (e : E) (h : a e ≠ b e) :
    winner a b o e ≠ loser a b o e := by
  cases he : o e <;> simp [winner,loser,he,h,Ne.symm h]

omit [Fintype V] in
theorem flip_square (o : E → Bool) (e : E) (x : V) (h : a e ≠ b e) :
    (score a b (flip o e) x)^2 =
    (score a b o x)^2 +
      (if x = winner a b o e then 4 - 4*score a b o (winner a b o e) else 0) +
      (if x = loser a b o e then 4 + 4*score a b o (loser a b o e) else 0) := by
  have hwl := winner_ne_loser a b o e h
  rw [flip_score,contribution]
  by_cases hw : x = winner a b o e
  · rw [hw]
    simp [hwl]
    ring
  · by_cases hl : x = loser a b o e
    · rw [hl]
      simp [Ne.symm hwl]
      ring
    · simp [hw,hl]

theorem flip_potential (o : E → Bool) (e : E) (h : a e ≠ b e) :
    potential a b (flip o e) = potential a b o + 8 -
      4*(score a b o (winner a b o e)-score a b o (loser a b o e)) := by
  unfold potential
  simp_rw [flip_square a b o e _ h,Finset.sum_add_distrib,Finset.sum_ite_eq',Finset.mem_univ,if_true]
  ring

def stable (o : E → Bool) : Prop :=
  ∀ e, score a b o (loser a b o e) + 2 ≤ score a b o (winner a b o e)

theorem score_max_stable (o : E → Bool) (hne : ∀ e, a e ≠ b e)
    (hmax : ∀ o' : E → Bool, potential a b o' ≤ potential a b o) : stable a b o := by
  intro e
  have h := hmax (flip o e)
  rw [flip_potential a b o e (hne e)] at h
  omega

theorem exists_stable (hne : ∀ e, a e ≠ b e) : ∃ o : E → Bool, stable a b o := by
  classical
  obtain ⟨o,_,ho⟩ := Finset.exists_max_image (univ : Finset (E → Bool))
    (potential a b) ⟨fun _ => false, Finset.mem_univ _⟩
  exact ⟨o,score_max_stable a b o hne fun o' => ho o' (Finset.mem_univ _)⟩

def arc (o : E → Bool) (x y : V) : Prop :=
  ∃ e, winner a b o e = x ∧ loser a b o e = y

omit [Fintype V] [DecidableEq E] in
theorem stable_decrease (o : E → Bool) (hs : stable a b o) {x y : V}
    (he : arc a b o x y) : score a b o y < score a b o x := by
  obtain ⟨e,hw,hl⟩ := he
  have hh := hs e
  rw [hw,hl] at hh
  omega

omit [Fintype V] [DecidableEq E] in
theorem trans_decrease (o : E → Bool) (hs : stable a b o) {x y : V}
    (he : Relation.TransGen (arc a b o) x y) : score a b o y < score a b o x := by
  induction he with
  | single h => exact stable_decrease a b o hs h
  | tail _ h ih => exact lt_trans (stable_decrease a b o hs h) ih

omit [Fintype V] [DecidableEq E] in
theorem acyclic (o : E → Bool) (hs : stable a b o) (x : V) :
    ¬ Relation.TransGen (arc a b o) x x := by
  intro he
  exact (lt_irrefl _) (trans_decrease a b o hs he)

omit [DecidableEq E] in
theorem score_sum_zero (o : E → Bool) : (∑ x : V, score a b o x) = 0 := by
  simp only [score]
  rw [Finset.sum_comm]
  simp [contribution,Finset.sum_sub_distrib,Finset.sum_ite_eq']

section Bipartite
variable (color : V → Bool)
variable (cross : ∀ e, color (a e) ≠ color (b e))
include cross

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem bip_winner (e : E) : color (winner a b (fun f => color (a f)) e) = true := by
  have hc := cross e
  cases ha : color (a e) <;> cases hb : color (b e) <;> simp [winner,ha,hb] at *
omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem bip_loser (e : E) : color (loser a b (fun f => color (a f)) e) = false := by
  have hc := cross e
  cases ha : color (a e) <;> cases hb : color (b e) <;> simp [loser,ha,hb] at *
omit [Fintype V] in
theorem bip_score_win (e : E) :
    1 ≤ score a b (fun f => color (a f)) (winner a b (fun f => color (a f)) e) := by
  let o : E → Bool := fun f => color (a f)
  let x := winner a b o e
  change 1 ≤ score a b o x
  have hx : color x = true := bip_winner a b color cross e
  have hn : ∀ f, x ≠ loser a b o f := by
    intro f he
    have hc := congrArg color he
    rw [hx,bip_loser a b color cross f] at hc
    contradiction
  have hcon : contribution a b o e x = 1 := by simp [contribution,x,hn e]
  have hs : 0 ≤ ∑ f ∈ (univ : Finset E).erase e, contribution a b o f x := by
    apply sum_nonneg
    intro f hf
    simp [contribution,hn f]
    split <;> omega
  unfold score
  rw [← Finset.sum_erase_add univ _ (mem_univ e),hcon]
  omega

omit [Fintype V] in
theorem bip_score_lose (e : E) :
    score a b (fun f => color (a f)) (loser a b (fun f => color (a f)) e) ≤ -1 := by
  let o : E → Bool := fun f => color (a f)
  let x := loser a b o e
  change score a b o x ≤ -1
  have hx : color x = false := bip_loser a b color cross e
  have hn : ∀ f, x ≠ winner a b o f := by
    intro f he
    have hc := congrArg color he
    rw [hx,bip_winner a b color cross f] at hc
    contradiction
  have hcon : contribution a b o e x = -1 := by simp [contribution,x,hn e]
  have hs : ∑ f ∈ (univ : Finset E).erase e, contribution a b o f x ≤ 0 := by
    apply sum_nonpos
    intro f hf
    simp [contribution,hn f]
    split <;> omega
  unfold score
  rw [← Finset.sum_erase_add univ _ (mem_univ e),hcon]
  omega

omit [Fintype V] in
theorem bip_stable : stable a b (fun f => color (a f)) := by
  intro e
  have hw := bip_score_win a b color cross e
  have hl := bip_score_lose a b color cross e
  omega

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem bip_sink (x : V) (hx : color x = false) (y : V) :
    ¬ arc a b (fun f => color (a f)) x y := by
  rintro ⟨e,he,_⟩
  have hc := bip_winner a b color cross e
  rw [he,hx] at hc
  contradiction
end Bipartite
section Velocity
open scoped BigOperators
variable {S : Type*} [Field S] [CharZero S]

def tied (T : Finset E) (x y : V) : Prop := ∃ e ∈ T, a e = x ∧ b e = y

noncomputable def component (T : Finset E) (x : V) : Finset V := by
  classical
  exact univ.filter (fun y => Relation.EqvGen (tied a b T) x y)

omit [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem mem_component (T : Finset E) (x y : V) :
    y ∈ component a b T x ↔ Relation.EqvGen (tied a b T) x y := by
  classical
  simp [component]

omit [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem component_nonempty (T : Finset E) (x : V) :
    (component a b T x).Nonempty := ⟨x,(mem_component a b T x x).mpr (Relation.EqvGen.refl x)⟩

omit [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem component_closed (T : Finset E) (x : V) (e : E) (he : e ∈ T) :
    a e ∈ component a b T x ↔ b e ∈ component a b T x := by
  rw [mem_component,mem_component]
  have hrel : Relation.EqvGen (tied a b T) (a e) (b e) :=
    Relation.EqvGen.rel _ _ ⟨e,he,rfl,rfl⟩
  exact ⟨fun ha => Relation.EqvGen.trans x (a e) (b e) ha hrel, fun hb => Relation.EqvGen.trans x (b e) (a e) hb (Relation.EqvGen.symm (a e) (b e) hrel)⟩

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem tied_constant {S : Type*} (T : Finset E) (v : V → S)
    (h : ∀ e ∈ T, v (a e) = v (b e)) {x y : V}
    (hxy : Relation.EqvGen (tied a b T) x y) : v x = v y := by
  induction hxy with
  | rel x y hh =>
    obtain ⟨e,he,ha,hb⟩ := hh
    rw [← ha,← hb]
    exact h e he
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

def flowOn (T : Finset E) (weight : E → S) (x : V) : S :=
  ∑ e ∈ T, weight e * ((if x = a e then 1 else 0) - (if x = b e then 1 else 0))

omit [Fintype V] [Fintype E] [DecidableEq E] [CharZero S] in
theorem closed_flow_zero (T : Finset E) (U : Finset V) (weight : E → S)
    (hc : ∀ e ∈ T, a e ∈ U ↔ b e ∈ U) :
    (∑ x ∈ U, flowOn a b T weight x) = 0 := by
  unfold flowOn
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro e he
  simp only [mul_sub,mul_ite,mul_one,mul_zero,Finset.sum_sub_distrib,Finset.sum_ite_eq']
  by_cases hmem : a e ∈ U
  · simp [hmem,(hc e he).mp hmem]
  · have hnot : b e ∉ U := fun hb => hmem ((hc e he).mpr hb)
    simp [hmem,hnot]

omit [Fintype E] [DecidableEq E] in
theorem component_average (T : Finset E) (weight : E → S) (w : V → ℤ) (v : V → S)
    (ht : ∀ e ∈ T, v (a e) = v (b e))
    (hdec : ∀ x, v x = (w x : S) + flowOn a b T weight x)
    (x : V) :
    v x = ((∑ y ∈ component a b T x, w y : ℤ) : S) / ((component a b T x).card : S) := by
  classical
  let U := component a b T x
  have hU : 0 < U.card := Finset.card_pos.mpr (component_nonempty a b T x)
  have hc : (U.card : S) ≠ 0 := by exact_mod_cast Nat.ne_of_gt hU
  have hsum : (∑ y ∈ U, v y) = (U.card : S) * v x := by
    calc
      _ = ∑ y ∈ U, v x := by
        apply Finset.sum_congr rfl
        intro y hy
        exact (tied_constant a b T v ht ((mem_component a b T x y).mp hy)).symm
      _ = _ := by simp [nsmul_eq_mul]
  have hsum2 : (∑ y ∈ U, v y) = ((∑ y ∈ U, w y : ℤ) : S) := by
    simp_rw [hdec,Finset.sum_add_distrib,← Int.cast_sum]
    rw [closed_flow_zero a b T U weight (component_closed a b T x),add_zero]
  change v x = ((∑ y ∈ U, w y : ℤ) : S) / (U.card : S)
  apply (eq_div_iff hc).mpr
  rw [mul_comm,← hsum,hsum2]

omit [Fintype E] [DecidableEq E] in
theorem rational_candidate (T : Finset E) (weight : E → S) (w : V → ℤ) (v : V → S)
    (ht : ∀ e ∈ T, v (a e) = v (b e))
    (hdec : ∀ x, v x = (w x : S) + flowOn a b T weight x)
    (x : V) : ∃ z : ℤ, ∃ n : ℕ, 0 < n ∧ n ≤ Fintype.card V ∧
      v x = (z : S) / (n : S) := by
  refine ⟨∑ y ∈ component a b T x, w y, (component a b T x).card,
    Finset.card_pos.mpr (component_nonempty a b T x),Finset.card_le_univ _,
    component_average a b T weight w v ht hdec x⟩
end Velocity
theorem stable_iff_no_improvement (o : E → Bool) (hne : ∀ e, a e ≠ b e) :
    stable a b o ↔ ∀ e, potential a b (flip o e) ≤ potential a b o := by
  constructor
  · intro hs e
    rw [flip_potential a b o e (hne e)]
    have he := hs e
    omega
  · intro hh e
    have he := hh e
    rw [flip_potential a b o e (hne e)] at he
    omega

def sink (o : E → Bool) (x : V) : Prop := ∀ y, ¬arc a b o x y

omit [DecidableEq E] in
theorem stable_sink (o : E → Bool) (hs : stable a b o) (x0 : V) :
    ∃ x, sink a b o x := by
  obtain ⟨x,_,hx⟩ := Finset.exists_min_image (univ : Finset V) (score a b o)
    ⟨x0,mem_univ _⟩
  refine ⟨x, ?_⟩
  intro y hy
  exact (not_lt_of_ge (hx y (mem_univ y))) (stable_decrease a b o hs hy)

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem arc_either (o : E → Bool) (x y : V)
    (hcover : ∃ e, (a e = x ∧ b e = y) ∨ (a e = y ∧ b e = x)) :
    arc a b o x y ∨ arc a b o y x := by
  obtain ⟨e,he|he⟩ := hcover <;> cases ho : o e
  · exact Or.inr ⟨e,by simpa [winner,ho] using he.2,by simpa [loser,ho] using he.1⟩
  · exact Or.inl ⟨e,by simpa [winner,ho] using he.1,by simpa [loser,ho] using he.2⟩
  · exact Or.inl ⟨e,by simpa [winner,ho] using he.2,by simpa [loser,ho] using he.1⟩
  · exact Or.inr ⟨e,by simpa [winner,ho] using he.1,by simpa [loser,ho] using he.2⟩

omit [DecidableEq E] in
theorem unique_sink_complete (o : E → Bool) (hs : stable a b o) (x0 : V)
    (complete : ∀ x y : V, x ≠ y → ∃ e, (a e = x ∧ b e = y) ∨ (a e = y ∧ b e = x)) :
    ∃! x, sink a b o x := by
  obtain ⟨x,hx⟩ := stable_sink a b o hs x0
  refine ⟨x,hx,?_⟩
  intro y hy
  by_contra hne
  rcases arc_either a b o y x (complete y x hne) with he|he
  · exact hy x he
  · exact hx y he

#print axioms flip_winner
#print axioms flip_loser
#print axioms flip_contrib_self
#print axioms flip_contrib_other
#print axioms flip_score
#print axioms winner_ne_loser
#print axioms flip_square
#print axioms flip_potential
#print axioms score_max_stable
#print axioms exists_stable
#print axioms stable_decrease
#print axioms trans_decrease
#print axioms acyclic
#print axioms score_sum_zero
#print axioms bip_winner
#print axioms bip_loser
#print axioms bip_score_win
#print axioms bip_score_lose
#print axioms bip_stable
#print axioms bip_sink
#print axioms mem_component
#print axioms component_nonempty
#print axioms component_closed
#print axioms tied_constant
#print axioms closed_flow_zero
#print axioms component_average
#print axioms rational_candidate
#print axioms stable_iff_no_improvement
#print axioms stable_sink
#print axioms arc_either
#print axioms unique_sink_complete
end ScoreOrientation
