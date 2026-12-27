import Mathlib.Topology.MetricSpace.Pseudo.Basic
import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
open Set
namespace StrictPacking
variable {X : Type*} [PseudoMetricSpace X]

theorem near_all_strict (S : Set X) (v : X) (h : v ∈ closure S)
    {I : Type*} [Finite I] (w : I → X) (r : ℝ)
    (hd : ∀ i, r < dist v (w i)) :
    ∃ x ∈ S, ∀ i, r < dist x (w i) := by
  let U : Set X := ⋂ i, {x | r < dist x (w i)}
  have hu : IsOpen U := isOpen_iInter_of_finite fun i =>
    isOpen_lt continuous_const (continuous_id.dist continuous_const)
  have hv : v ∈ U := Set.mem_iInter.mpr hd
  obtain ⟨x,hx⟩ := (mem_closure_iff_nhds.mp h) U (hu.mem_nhds hv)
  exact ⟨x,hx.2,Set.mem_iInter.mp hx.1⟩
theorem reverse_perturbation (n : ℕ) (v : Fin n → X) (S : Fin n → Set X) (r : ℝ)
    (hc : ∀ i, v i ∈ closure (S i))
    (hf : ∀ i j, i < j → ∀ x ∈ S j, r < dist (v i) x) :
    ∃ w : Fin n → X, (∀ i, w i ∈ S i) ∧
      (∀ i j, i < j → r < dist (w i) (w j)) := by
  induction n with
  | zero =>
    refine ⟨v, ?_, ?_⟩ <;> intro i <;> exact Fin.elim0 i
  | succ n ih =>
    obtain ⟨w,hw,hsep⟩ := ih (fun i => v i.succ) (fun i => S i.succ)
      (fun i => hc _) (fun i j hij => hf _ _ (Fin.succ_lt_succ_iff.mpr hij))
    have hd : ∀ i, r < dist (v 0) (w i) := fun i =>
      hf 0 i.succ (Fin.succ_pos i) _ (hw i)
    obtain ⟨x,hx,hxd⟩ := near_all_strict (S 0) (v 0) (hc 0) w r hd
    refine ⟨Fin.cons x w, ?_, ?_⟩
    · intro i
      exact Fin.cases (by simpa using hx) (fun k => by simpa using hw k) i
    · intro i j hij
      revert j
      refine Fin.cases ?_ ?_ i
      · intro j hj
        revert hj
        refine Fin.cases ?_ ?_ j
        · intro hj
          exact False.elim (lt_irrefl _ hj)
        · intro k hk
          simpa using hxd k
      · intro k j hj
        revert hj
        refine Fin.cases ?_ ?_ j
        · intro hj
          exact False.elim (not_lt_of_ge (Fin.zero_le _) hj)
        · intro l hl
          simpa using hsep k l (Fin.succ_lt_succ_iff.mp hl)

def uncovered {n c : ℕ} (P : Set X) (centers : Fin n → Fin c → X) (δ : ℝ) (i : Fin n) :
    Set X :=
  {x ∈ P | ∀ j : Fin n, j < i → ∀ a : Fin c, δ < dist x (centers j a)}
theorem uncovered_mono {n c : ℕ} (P : Set X) (centers : Fin n → Fin c → X) (δ : ℝ)
    {i j : Fin n} (h : i ≤ j) :
    uncovered P centers δ j ⊆ uncovered P centers δ i := by
  intro x hx
  exact ⟨hx.1,fun k hk a => hx.2 k (lt_of_lt_of_le hk h) a⟩
theorem loop_far {n c : ℕ} (P : Set X) (centers : Fin n → Fin c → X) (δ : ℝ)
    (v : Fin n → X)
    (H : ∀ i x, x ∈ closure (uncovered P centers δ i) → dist (v i) x ≤ 2*δ →
      ∃ a, dist x (centers i a) ≤ δ) :
    ∀ i j, i < j → ∀ x ∈ uncovered P centers δ j, 2*δ < dist (v i) x := by
  intro i j hij x hx
  by_contra hn
  have hs := uncovered_mono P centers δ (le_of_lt hij) hx
  obtain ⟨a,ha⟩ := H i x (subset_closure hs) (le_of_not_gt hn)
  exact (not_lt_of_ge ha) (hx.2 i hij a)
theorem loop_certificate {n c : ℕ} (P : Set X) (centers : Fin n → Fin c → X) (δ : ℝ)
    (v : Fin n → X)
    (hc : ∀ i, v i ∈ closure (uncovered P centers δ i))
    (H : ∀ i x, x ∈ closure (uncovered P centers δ i) → dist (v i) x ≤ 2*δ →
      ∃ a, dist x (centers i a) ≤ δ) :
    ∃ w : Fin n → X, (∀ i, w i ∈ uncovered P centers δ i) ∧
      ∀ i j, i < j → 2*δ < dist (w i) (w j) :=
  reverse_perturbation n v (uncovered P centers δ) (2*δ) hc (loop_far P centers δ v H)
theorem strict_pairwise {n : ℕ} (w : Fin n → X) (r : ℝ)
    (h : ∀ i j, i < j → r < dist (w i) (w j)) :
    ∀ i j, i ≠ j → r < dist (w i) (w j) := by
  intro i j hij
  rcases lt_or_gt_of_ne hij with hh | hh
  · exact h i j hh
  · rw [dist_comm]
    exact h j i hh
theorem strict_disjoint_balls {n : ℕ} (w : Fin n → X) (δ : ℝ)
    (h : ∀ i j, i < j → 2*δ < dist (w i) (w j)) :
    ∀ i j, i ≠ j → Disjoint (Metric.closedBall (w i) δ) (Metric.closedBall (w j) δ) := by
  intro i j hij
  rw [Set.disjoint_left]
  intro x hi hj
  have hd := strict_pairwise w (2*δ) h i j hij
  have htri := dist_triangle (w i) x (w j)
  have hi' := Metric.mem_closedBall.mp hi
  have hj' := Metric.mem_closedBall.mp hj
  rw [dist_comm (w i) x] at htri
  linarith
theorem strict_packing_le_cover {n k : ℕ} (P : Set X) (w : Fin n → X)
    (pieces : Fin k → Set X) (r : ℝ)
    (hw : ∀ i, w i ∈ P)
    (hsep : ∀ i j, i < j → r < dist (w i) (w j))
    (hcover : ∀ x ∈ P, ∃ a, x ∈ pieces a)
    (hdiam : ∀ a x y, x ∈ pieces a → y ∈ pieces a → dist x y ≤ r) :
    n ≤ k := by
  classical
  choose f hf using fun i => hcover (w i) (hw i)
  have hinj : Function.Injective f := by
    intro i j he
    by_contra hn
    have hh := strict_pairwise w r hsep i j hn
    have hj : w j ∈ pieces (f i) := by rw [he]; exact hf j
    exact (not_lt_of_ge (hdiam _ _ _ (hf i) hj)) hh
  simpa using Fintype.card_le_of_injective f hinj
theorem loop_cover_approx {n c k : ℕ} (P : Set X) (centers : Fin n → Fin c → X) (δ : ℝ)
    (v : Fin n → X) (pieces : Fin k → Set X)
    (hc : ∀ i, v i ∈ closure (uncovered P centers δ i))
    (H : ∀ i x, x ∈ closure (uncovered P centers δ i) → dist (v i) x ≤ 2*δ →
      ∃ a, dist x (centers i a) ≤ δ)
    (hcover : ∀ x ∈ P, ∃ a, x ∈ pieces a)
    (hdiam : ∀ a x y, x ∈ pieces a → y ∈ pieces a → dist x y ≤ 2*δ) :
    n ≤ k ∧ n*c ≤ c*k := by
  obtain ⟨w,hw,hs⟩ := loop_certificate P centers δ v hc H
  have hn := strict_packing_le_cover P w pieces (2*δ) (fun i => (hw i).1) hs hcover hdiam
  exact ⟨hn, by simpa [Nat.mul_comm] using Nat.mul_le_mul_right c hn⟩

def finalUncovered {n c : ℕ} (P : Set X) (centers : Fin n → Fin c → X) (δ : ℝ) : Set X :=
  {x ∈ P | ∀ i a, δ < dist x (centers i a)}
theorem terminal_covers {n c : ℕ} (P : Set X) (centers : Fin n → Fin c → X) (δ : ℝ)
    (h : finalUncovered P centers δ = ∅) :
    P ⊆ ⋃ f : Fin n × Fin c, Metric.closedBall (centers f.1 f.2) δ := by
  intro x hx
  by_contra hf
  have hs : ∀ i a, δ < dist x (centers i a) := by
    intro i a
    by_contra hn
    apply hf
    exact Set.mem_iUnion.mpr ⟨(i,a), Metric.mem_closedBall.mpr (le_of_not_gt hn)⟩
  have hh : x ∈ finalUncovered P centers δ := ⟨hx,hs⟩
  rw [h] at hh
  exact hh
theorem compact_strict_bound (P : Set X) (hP : IsCompact P) (δ : ℝ) (hd : 0 < δ) :
    ∃ k : ℕ, ∀ n (w : Fin n → X),
      (∀ i, w i ∈ P) → (∀ i j, i < j → 2*δ < dist (w i) (w j)) → n ≤ k := by
  classical
  obtain ⟨t,htP,ht,htc⟩ := hP.finite_cover_balls hd
  letI : Fintype t := ht.fintype
  refine ⟨Fintype.card t, ?_⟩
  intro n w hw hs
  have hh (i : Fin n) : ∃ a : t, dist (w i) a.val < δ := by
    have hm := htc (hw i)
    rcases Set.mem_iUnion.mp hm with ⟨a,ha⟩
    rcases Set.mem_iUnion.mp ha with ⟨hat,hball⟩
    exact ⟨⟨a,hat⟩,Metric.mem_ball.mp hball⟩
  choose f hf using hh
  have hinj : Function.Injective f := by
    intro i j he
    by_contra hn
    have hfar := strict_pairwise w (2*δ) hs i j hn
    have htri := dist_triangle (w i) (f i).val (w j)
    have hi := hf i
    have hj := hf j
    rw [he] at hi htri
    rw [dist_comm (f j).val (w j)] at htri
    linarith
  simpa using Fintype.card_le_of_injective f hinj
theorem compact_prefix_bound (P : Set X) (hP : IsCompact P) (δ : ℝ) (hd : 0 < δ) (c : ℕ) :
    ∃ k : ℕ, ∀ n (centers : Fin n → Fin c → X) (v : Fin n → X),
      (∀ i, v i ∈ closure (uncovered P centers δ i)) →
      (∀ i x, x ∈ closure (uncovered P centers δ i) → dist (v i) x ≤ 2*δ →
        ∃ a, dist x (centers i a) ≤ δ) → n ≤ k := by
  obtain ⟨k,hk⟩ := compact_strict_bound P hP δ hd
  refine ⟨k,?_⟩
  intro n centers v hc H
  obtain ⟨w,hw,hs⟩ := loop_certificate P centers δ v hc H
  exact hk n w (fun i => (hw i).1) hs
theorem terminal_primal_dual_certificate {n c k : ℕ} (P : Set X)
    (centers : Fin n → Fin c → X) (δ : ℝ) (v : Fin n → X) (pieces : Fin k → Set X)
    (hc : ∀ i, v i ∈ closure (uncovered P centers δ i))
    (H : ∀ i x, x ∈ closure (uncovered P centers δ i) → dist (v i) x ≤ 2*δ →
      ∃ a, dist x (centers i a) ≤ δ)
    (hterm : finalUncovered P centers δ = ∅)
    (hcover : ∀ x ∈ P, ∃ a, x ∈ pieces a)
    (hdiam : ∀ a x y, x ∈ pieces a → y ∈ pieces a → dist x y ≤ 2*δ) :
    (P ⊆ ⋃ f : Fin n × Fin c, Metric.closedBall (centers f.1 f.2) δ) ∧
    (∃ w : Fin n → X, (∀ i, w i ∈ P) ∧ ∀ i j, i ≠ j →
       2*δ < dist (w i) (w j) ∧ Disjoint (Metric.closedBall (w i) δ) (Metric.closedBall (w j) δ)) ∧
    Fintype.card (Fin n × Fin c) ≤ c*k := by
  refine ⟨terminal_covers P centers δ hterm, ?_, ?_⟩
  · obtain ⟨w,hw,hs⟩ := loop_certificate P centers δ v hc H
    exact ⟨w,fun i => (hw i).1,fun i j hij => ⟨strict_pairwise w _ hs i j hij,
      strict_disjoint_balls w δ hs i j hij⟩⟩
  · simpa using (loop_cover_approx P centers δ v pieces hc H hcover hdiam).2

def ValidLoop {n c : ℕ} (P : Set X) (centers : Fin n → Fin c → X) (δ : ℝ) (v : Fin n → X) : Prop :=
  (∀ i a, centers i a ∈ P) ∧
  (∀ i, v i ∈ closure (uncovered P centers δ i)) ∧
  (∀ i x, x ∈ closure (uncovered P centers δ i) → dist (v i) x ≤ 2*δ →
    ∃ a, dist x (centers i a) ≤ δ)
theorem uncovered_snoc_old {n c : ℕ} (P : Set X) (centers : Fin n → Fin c → X)
    (lastCenters : Fin c → X) (δ : ℝ) (i : Fin n) :
    uncovered P (Fin.snoc centers lastCenters) δ i.castSucc = uncovered P centers δ i := by
  ext x
  constructor
  · intro hx
    refine ⟨hx.1,?_⟩
    intro j hj a
    simpa using hx.2 j.castSucc (Fin.castSucc_lt_castSucc_iff.mpr hj) a
  · intro hx
    refine ⟨hx.1,?_⟩
    intro j hj a
    rcases Fin.eq_castSucc_or_eq_last j with ⟨j,rfl⟩ | rfl
    · simpa using hx.2 j (Fin.castSucc_lt_castSucc_iff.mp hj) a
    · exact False.elim (not_lt_of_ge i.castSucc_lt_last.le hj)
theorem uncovered_snoc_last {n c : ℕ} (P : Set X) (centers : Fin n → Fin c → X)
    (lastCenters : Fin c → X) (δ : ℝ) :
    uncovered P (Fin.snoc centers lastCenters) δ (Fin.last n) = finalUncovered P centers δ := by
  ext x
  constructor
  · intro hx
    refine ⟨hx.1,?_⟩
    intro j a
    simpa using hx.2 j.castSucc j.castSucc_lt_last a
  · intro hx
    refine ⟨hx.1,?_⟩
    intro j hj a
    rcases Fin.eq_castSucc_or_eq_last j with ⟨j,rfl⟩ | rfl
    · simpa using hx.2 j a
    · exact False.elim (lt_irrefl _ hj)
theorem extend_valid_loop {n c : ℕ} (P : Set X) (centers : Fin n → Fin c → X) (δ : ℝ)
    (v : Fin n → X) (h : ValidLoop P centers δ v)
    (lastCenters : Fin c → X) (lastV : X)
    (hcent : ∀ a, lastCenters a ∈ P)
    (hv : lastV ∈ closure (finalUncovered P centers δ))
    (hlocal : ∀ x ∈ closure (finalUncovered P centers δ), dist lastV x ≤ 2*δ →
      ∃ a, dist x (lastCenters a) ≤ δ) :
    ValidLoop P (Fin.snoc centers lastCenters) δ (Fin.snoc v lastV) := by
  refine ⟨?_,?_,?_⟩
  · intro i a
    rcases Fin.eq_castSucc_or_eq_last i with ⟨i,rfl⟩ | rfl
    · simpa using h.1 i a
    · simpa using hcent a
  · intro i
    rcases Fin.eq_castSucc_or_eq_last i with ⟨i,rfl⟩ | rfl
    · rw [uncovered_snoc_old,Fin.snoc_castSucc]
      exact h.2.1 i
    · rw [uncovered_snoc_last,Fin.snoc_last]
      exact hv
  · intro i x hx hd
    rcases Fin.eq_castSucc_or_eq_last i with ⟨i,rfl⟩ | rfl
    · rw [uncovered_snoc_old] at hx
      rw [Fin.snoc_castSucc] at hd
      obtain ⟨a,ha⟩ := h.2.2 i x hx hd
      exact ⟨a,by simpa using ha⟩
    · rw [uncovered_snoc_last] at hx
      rw [Fin.snoc_last] at hd
      obtain ⟨a,ha⟩ := hlocal x hx hd
      exact ⟨a,by simpa using ha⟩
-- Prior local covering property supplies an actual pivot in every nonempty compact T⊆P.
def LocalCoverProperty (P : Set X) (δ : ℝ) (c : ℕ) : Prop :=
  ∀ T : Set X, IsCompact T → T.Nonempty → T ⊆ P →
    ∃ (v : X) (centers : Fin c → X), v ∈ T ∧
      (∀ a, centers a ∈ P) ∧
      ∀ x ∈ T, dist v x ≤ 2*δ → ∃ a, dist x (centers a) ≤ δ
theorem exists_terminated_loop (P : Set X) (hP : IsCompact P) (hclosed : IsClosed P) (δ : ℝ)
    (hd : 0 < δ) (c : ℕ) (hloc : LocalCoverProperty P δ c) :
    ∃ (n : ℕ) (centers : Fin n → Fin c → X) (v : Fin n → X),
      ValidLoop P centers δ v ∧ finalUncovered P centers δ = ∅ := by
  classical
  obtain ⟨k,hk⟩ := compact_prefix_bound P hP δ hd c
  by_contra hn
  have hfull (n : ℕ) : ∃ (centers : Fin n → Fin c → X) (v : Fin n → X), ValidLoop P centers δ v := by
    induction n with
    | zero =>
      refine ⟨fun i => Fin.elim0 i, fun i => Fin.elim0 i, ?_,?_,?_⟩ <;>
        intro i <;> exact Fin.elim0 i
    | succ n ih =>
      obtain ⟨centers,v,hv⟩ := ih
      have hne : (finalUncovered P centers δ).Nonempty := by
        by_contra hhh
        exact hn ⟨n,centers,v,hv,Set.not_nonempty_iff_eq_empty.mp hhh⟩
      let T := closure (finalUncovered P centers δ)
      have hT : T ⊆ P := closure_minimal (fun _ hx => hx.1) hclosed
      have hTc : IsCompact T := hP.of_isClosed_subset isClosed_closure hT
      have hTn : T.Nonempty := hne.mono subset_closure
      obtain ⟨v',centers',hv',hcent,H⟩ := hloc T hTc hTn hT
      exact ⟨Fin.snoc centers centers',Fin.snoc v v',extend_valid_loop P centers δ v hv centers' v' hcent hv' H⟩
  obtain ⟨centers,v,hv⟩ := hfull (k+1)
  have hbad := hk (k+1) centers v hv.2.1 hv.2.2
  omega
theorem metric_cover_packing (P : Set X) (hP : IsCompact P) (hclosed : IsClosed P) (δ : ℝ)
    (hd : 0 < δ) (c : ℕ) (hloc : LocalCoverProperty P δ c) :
    ∃ (n : ℕ) (centers : Fin n → Fin c → X) (w : Fin n → X),
      (∀ i a, centers i a ∈ P) ∧ (∀ i, w i ∈ P) ∧
      (P ⊆ ⋃ f : Fin n × Fin c, Metric.closedBall (centers f.1 f.2) δ) ∧
      (∀ i j, i ≠ j → 2*δ < dist (w i) (w j) ∧ Disjoint (Metric.closedBall (w i) δ) (Metric.closedBall (w j) δ)) ∧
      ∀ k (pieces : Fin k → Set X),
        (∀ x ∈ P, ∃ a, x ∈ pieces a) →
        (∀ a x y, x ∈ pieces a → y ∈ pieces a → dist x y ≤ 2*δ) →
        n ≤ k ∧ Fintype.card (Fin n × Fin c) ≤ c*k := by
  obtain ⟨n,centers,v,hv,ht⟩ := exists_terminated_loop P hP hclosed δ hd c hloc
  obtain ⟨w,hw,hs⟩ := loop_certificate P centers δ v hv.2.1 hv.2.2
  refine ⟨n,centers,w,hv.1,fun i => (hw i).1,terminal_covers P centers δ ht,?_,?_⟩
  · intro i j hij
    exact ⟨strict_pairwise w _ hs i j hij,strict_disjoint_balls w _ hs i j hij⟩
  · intro k pieces hcover hdiam
    have hh := loop_cover_approx P centers δ v pieces hv.2.1 hv.2.2 hcover hdiam
    simpa using hh
end StrictPacking

#print axioms StrictPacking.near_all_strict
#print axioms StrictPacking.reverse_perturbation
#print axioms StrictPacking.uncovered
#print axioms StrictPacking.uncovered_mono
#print axioms StrictPacking.loop_far
#print axioms StrictPacking.loop_certificate
#print axioms StrictPacking.strict_pairwise
#print axioms StrictPacking.strict_disjoint_balls
#print axioms StrictPacking.strict_packing_le_cover
#print axioms StrictPacking.loop_cover_approx
#print axioms StrictPacking.finalUncovered
#print axioms StrictPacking.terminal_covers
#print axioms StrictPacking.compact_strict_bound
#print axioms StrictPacking.compact_prefix_bound
#print axioms StrictPacking.terminal_primal_dual_certificate
#print axioms StrictPacking.ValidLoop
#print axioms StrictPacking.uncovered_snoc_old
#print axioms StrictPacking.uncovered_snoc_last
#print axioms StrictPacking.extend_valid_loop
#print axioms StrictPacking.LocalCoverProperty
#print axioms StrictPacking.exists_terminated_loop
#print axioms StrictPacking.metric_cover_packing
