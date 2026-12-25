import Mathlib.Data.Fin.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith

namespace EMSStar

/-- Star order p is zero-based; cut ℓ is number of stars before the hub edge.
Each incoming contribution w is at least one (center's own label), and extra
private leaves may have already been exchanged. -/
def inputLoad (x ℓ : ℕ) (w : ℕ → ℕ) (p : ℕ) : ℕ :=
  1 + (∑ i ∈ Finset.range p, w i) + (if ℓ ≤ p then x else 0)

def hubBefore (ℓ : ℕ) (w : ℕ → ℕ) : ℕ :=
  1 + ∑ i ∈ Finset.range ℓ, w i

def hubFinal (b x : ℕ) (w : ℕ → ℕ) : ℕ :=
  1 + x + ∑ i ∈ Finset.range b, w i

/-- Pigeonhole argument: some one of the first r+1 deadlines occupies
a chronological position at least r. -/
theorem deadline_pigeonhole {b : ℕ} (π : Equiv.Perm (Fin b)) (r : Fin b) :
    ∃ p : Fin b, r ≤ p ∧ π p ≤ r := by
  classical
  by_contra! h
  let f : Fin (r.val + 1) → Fin r.val := fun i =>
    ⟨(π.symm ⟨i.val, by omega⟩).val, by
      have hh := h (π.symm ⟨i.val, by omega⟩)
      have hi : π (π.symm ⟨i.val, by omega⟩) ≤ r := by
        rw [π.apply_symm_apply]
        apply Fin.le_iff_val_le_val.mpr
        change i.val ≤ r.val
        have := i.isLt
        omega
      by_contra! hn
      have hr : r ≤ π.symm ⟨i.val, by omega⟩ := Fin.le_iff_val_le_val.mpr hn
      exact hh hr hi⟩
  have hf : Function.Injective f := by
    intro i j hij
    have he : (π.symm ⟨i.val, by omega⟩ : Fin b) = π.symm ⟨j.val, by omega⟩ :=
      Fin.ext (congrArg (fun z : Fin r.val => z.val) hij)
    have hg := π.symm.injective he
    exact Fin.ext (congrArg (fun z : Fin b => z.val) hg)
  have hc := Fintype.card_le_of_injective f hf
  simp at hc


theorem contribution_lower (w : ℕ → ℕ) (p : ℕ)
    (hw : ∀ i < p, 1 ≤ w i) : p ≤ ∑ i ∈ Finset.range p, w i := by
  induction p with
  | zero => simp
  | succ p ih =>
    rw [Finset.sum_range_succ]
    have h1 := hw p (Nat.lt_succ_self _)
    have h2 := ih (fun i hi => hw i (Nat.lt_trans hi (Nat.lt_succ_self _)))
    omega

/-- Exact local scalar feasibility: the given star deadlines are sorted and
at least their original one-based positions. The weights w are the numbers
of labels entering the hub from each chronological star exchange. -/
theorem cut_feasible_iff {b : ℕ} (x k ℓ : ℕ) (d : Fin b → ℕ)
    (hd : ∀ i j : Fin b, i ≤ j → d i ≤ d j) (hbase : ∀ i, i.val + 1 ≤ d i)  :
    (∃ (π : Equiv.Perm (Fin b)) (w : ℕ → ℕ),
      (∀ i < b, 1 ≤ w i) ∧ hubFinal b x w ≤ k ∧
      (∀ p : Fin b, inputLoad x ℓ w p.val ≤ d (π p))) ↔
    (1+x+b ≤ k ∧ ∀ r : Fin b, ℓ ≤ r.val → x+r.val+1 ≤ d r) := by
  constructor
  · rintro ⟨π,w,hw,hfinal,hstar⟩
    refine ⟨?_,?_⟩
    · have h := contribution_lower w b hw
      unfold hubFinal at hfinal
      omega
    · intro r hr
      obtain ⟨p,hpr,hπ⟩ := deadline_pigeonhole π r
      have hp : r.val ≤ p.val := Fin.le_iff_val_le_val.mp hpr
      have h₁ : ℓ ≤ p.val := by omega
      have h₂ := contribution_lower w p.val (fun i hi => hw i (Nat.lt_trans hi p.isLt))
      have h₃ := hstar p
      unfold inputLoad at h₃
      rw [if_pos h₁] at h₃
      have h₄ := hd _ _ hπ
      omega
  · rintro ⟨hfinal,hstar⟩
    refine ⟨Equiv.refl _,fun _ => 1,by simp,?_,?_⟩
    · simpa [hubFinal] using hfinal
    · intro p
      by_cases hp : ℓ ≤ p.val
      · simpa [inputLoad,hp,Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using hstar p hp
      · simpa [inputLoad,hp,Nat.add_comm] using hbase p


/-- A cut must be within the b star positions. The feasible set is upward
closed in the cut. This theorem gives the exact minimum hub-before load as one
plus the least cut for which all later deadlines are satisfied. -/
def goodCut {b : ℕ} (x : ℕ) (d : Fin b → ℕ) (ℓ : ℕ) : Prop :=
  ℓ ≤ b ∧ ∀ r : Fin b, ℓ ≤ r.val → x+r.val+1 ≤ d r

theorem goodCut_exists {b : ℕ} (x : ℕ) (d : Fin b → ℕ) :
    ∃ ℓ, goodCut x d ℓ := by
  refine ⟨b,le_rfl,?_⟩
  intro r hr
  have := r.isLt
  omega

theorem exact_minimum_load {b : ℕ} (x k : ℕ) (d : Fin b → ℕ)
    (hd : ∀ i j : Fin b, i ≤ j → d i ≤ d j)
    (hbase : ∀ i, i.val+1 ≤ d i) (hfinal : 1+x+b ≤ k) :
    ∃ M : ℕ, goodCut x d M ∧
      (∀ ℓ, goodCut x d ℓ → M ≤ ℓ) ∧
      (∀ (ℓ : ℕ) (π : Equiv.Perm (Fin b)) (w : ℕ → ℕ),
        ℓ ≤ b → (∀ i < b, 1 ≤ w i) → hubFinal b x w ≤ k →
        (∀ p : Fin b, inputLoad x ℓ w p.val ≤ d (π p)) →
        1+M ≤ hubBefore ℓ w) ∧
      (∃ (π : Equiv.Perm (Fin b)) (w : ℕ → ℕ),
        (∀ i < b, 1 ≤ w i) ∧ hubFinal b x w ≤ k ∧
        (∀ p : Fin b, inputLoad x M w p.val ≤ d (π p)) ∧
        hubBefore M w = 1+M) := by
  classical
  let M := Nat.find (goodCut_exists x d)
  have hM : goodCut x d M := Nat.find_spec (goodCut_exists x d)
  have hmin : ∀ ℓ, goodCut x d ℓ → M ≤ ℓ := fun ℓ h => Nat.find_min' _ h
  refine ⟨M,hM,hmin,?_,?_⟩
  · intro ℓ π w hb hw hf hs
    have h := (cut_feasible_iff x k ℓ d hd hbase).mp ⟨π,w,hw,hf,hs⟩
    have hm := hmin ℓ ⟨hb,h.2⟩
    have hl := contribution_lower w ℓ (fun i hi => hw i (Nat.lt_of_lt_of_le hi hb))
    unfold hubBefore
    omega
  · refine ⟨Equiv.refl _,fun _ => 1,by simp,?_,?_,by simp [hubBefore]⟩
    · simpa [hubFinal] using hfinal
    · intro p
      by_cases hp : M ≤ p.val
      · simpa [inputLoad,hp,Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using hM.2 p hp
      · simpa [inputLoad,hp,Nat.add_comm] using hbase p


/-- Manuscript (4), expressed using the quotient of the one-based index.
The threshold is T_h=D_h-ha. -/
def jobDeadline (a m : ℕ) (T : ℕ → ℕ) (i : Fin (m*a-1)) : ℕ :=
  let h := (i.val+1)/a
  if h=0 then i.val+1 else i.val+1+T h+1

/-- For a positive item and a feasible least rate j, the minimal cut in the
tailored star gadget is exactly ja-1. -/
theorem tailored_cut_exact (a m j x : ℕ) (T : ℕ → ℕ)
    (ha : 0 < a) (hj : 0 < j) (hjm : j ≤ m) (hx : 0 < x)
    (hmono : ∀ u v, u ≤ v → T u ≤ T v)
    (hgood : x ≤ T j+1) (hbad : ∀ h, 0<h → h<j → T h+1<x) :
    goodCut x (jobDeadline a m T) (j*a-1) ∧
     ∀ ℓ, goodCut x (jobDeadline a m T) ℓ → j*a-1 ≤ ℓ := by
  have hjp : 0 < j*a := Nat.mul_pos hj ha
  have hjma : j*a ≤ m*a := Nat.mul_le_mul_right a hjm
  constructor
  · refine ⟨by omega,?_⟩
    intro r hr
    have hja : j*a ≤ r.val+1 := by omega
    have hdiv : j ≤ (r.val+1)/a := (Nat.le_div_iff_mul_le ha).mpr hja
    have hn : (r.val+1)/a ≠ 0 := by omega
    have ht := hmono j ((r.val+1)/a) hdiv
    simp only [jobDeadline, hn, if_false]
    omega
  · intro ℓ hℓ
    by_contra! hn
    have hi : j*a-2 < m*a-1 := by omega
    let i : Fin (m*a-1) := ⟨j*a-2,hi⟩
    have hi1 : i.val+1 = j*a-1 := by
      change j*a-2+1 = j*a-1
      omega
    have hlt : (j*a-1)/a < j := (Nat.div_lt_iff_lt_mul ha).mpr (by omega)
    have hcond : ℓ ≤ i.val := by
      change ℓ ≤ j*a-2
      omega
    have hs := hℓ.2 i hcond
    by_cases hz : (j*a-1)/a = 0
    · simp only [jobDeadline, hi1, hz, if_true] at hs
      omega
    · have ht := hbad ((j*a-1)/a) (Nat.pos_of_ne_zero hz) hlt
      simp only [jobDeadline, hi1, hz, if_false] at hs
      omega


/-- The actual job-deadline formula has sorted deadlines and pointwise base
bound, so it can be substituted into the full minimum-load result. -/
theorem job_deadline_order (a m : ℕ) (T : ℕ → ℕ)
    (hmono : ∀ u v, u ≤ v → T u ≤ T v) :
    (∀ i j : Fin (m*a-1), i ≤ j →
      jobDeadline a m T i ≤ jobDeadline a m T j) ∧
    (∀ i : Fin (m*a-1), i.val+1 ≤ jobDeadline a m T i) := by
  constructor
  · intro i j hij
    have hh : i.val+1 ≤ j.val+1 := by
      have := Fin.le_iff_val_le_val.mp hij
      omega
    have hq : (i.val+1)/a ≤ (j.val+1)/a := Nat.div_le_div_right hh
    have ht := hmono _ _ hq
    simp only [jobDeadline]
    by_cases hi0 : (i.val+1)/a=0
    · by_cases hj0 : (j.val+1)/a=0
      · simp only [hi0,hj0,if_true]
        exact hh
      · simp only [hi0,hj0,if_true,if_false]
        omega
    · by_cases hj0 : (j.val+1)/a=0
      · rw [hj0] at hq
        exact False.elim (hi0 (Nat.eq_zero_of_le_zero hq))
      · simp only [hi0,hj0,if_false]
        omega
  · intro i
    simp only [jobDeadline]
    split <;> omega

/-- Exact scalar job-gadget rate theorem. The threshold assumptions say j is
the least feasible rate for the scheduling start x-1. The actual scalar
hub-before load has minimum j*a and is attained with sorted stars w=1. -/
theorem tailored_minimum_load (a m j x k : ℕ) (T : ℕ → ℕ)
    (ha : 0 < a) (hj : 0 < j) (hjm : j ≤ m) (hx : 0 < x)
    (hmono : ∀ u v, u ≤ v → T u ≤ T v)
    (hgood : x ≤ T j+1) (hbad : ∀ h, 0<h → h<j → T h+1<x)
    (hfinal : 1+x+(m*a-1) ≤ k) :
    (∀ (ℓ : ℕ) (π : Equiv.Perm (Fin (m*a-1))) (w : ℕ → ℕ),
      ℓ ≤ m*a-1 → (∀ i < m*a-1, 1 ≤ w i) →
      hubFinal (m*a-1) x w ≤ k →
      (∀ p : Fin (m*a-1), inputLoad x ℓ w p.val ≤ jobDeadline a m T (π p)) →
      j*a ≤ hubBefore ℓ w) ∧
    (∃ (π : Equiv.Perm (Fin (m*a-1))) (w : ℕ → ℕ),
      (∀ i < m*a-1, 1 ≤ w i) ∧ hubFinal (m*a-1) x w ≤ k ∧
      (∀ p : Fin (m*a-1), inputLoad x (j*a-1) w p.val ≤ jobDeadline a m T (π p)) ∧
      hubBefore (j*a-1) w = j*a) := by
  obtain ⟨hd,hbase⟩ := job_deadline_order a m T hmono
  obtain ⟨M,hM,hmin,hlower,hex⟩ :=
    exact_minimum_load x k (jobDeadline a m T) hd hbase hfinal
  obtain ⟨hcut,hleast⟩ := tailored_cut_exact a m j x T ha hj hjm hx hmono hgood hbad
  have hMeq : M=j*a-1 := Nat.le_antisymm (hmin _ hcut) (hleast _ hM)
  have hjp : 0 < j*a := Nat.mul_pos hj ha
  have hplus : 1+M=j*a := by omega
  constructor
  · intro ℓ π w hb hw hf hs
    rw [← hplus]
    exact hlower ℓ π w hb hw hf hs
  · rw [← hMeq, ← hplus]
    exact hex

#print axioms job_deadline_order
#print axioms tailored_minimum_load
#print axioms tailored_cut_exact
#print axioms deadline_pigeonhole
#print axioms contribution_lower
#print axioms cut_feasible_iff
#print axioms exact_minimum_load
end EMSStar
