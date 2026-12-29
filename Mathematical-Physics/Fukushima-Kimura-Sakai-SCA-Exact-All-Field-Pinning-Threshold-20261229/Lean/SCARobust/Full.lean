import Mathlib.Tactic
import Mathlib.Data.Fintype.BigOperators

namespace SCARobustFormal

noncomputable section Formulas

def spin (b : Bool) : ℝ := if b then 1 else -1
@[simp] theorem spin_false : spin false = -1 := rfl
@[simp] theorem spin_true : spin true = 1 := rfl
theorem spin_neg (b : Bool) : spin (!b) = -spin b := by cases b <;> norm_num [spin]

def H (a : ℝ) (s : Bool × Bool) : ℝ :=
  -a * spin s.1 * spin s.2 + a * spin s.1 - a * spin s.2

def F (a q : ℝ) (s t : Bool × Bool) : ℝ :=
  -a / 2 * (spin s.1 * spin t.2 + spin s.2 * spin t.1) +
  a / 2 * (spin s.1 + spin t.1) - a / 2 * (spin s.2 + spin t.2) -
  q / 2 * spin s.2 * spin t.2

def ground (s : Bool × Bool) : Prop := s ≠ (true, false)

def pairs (s t : Bool × Bool) : Prop :=
  (ground s ∧ s = t) ∨
  (s = (true,true) ∧ t = (false,true)) ∨
  (s = (false,true) ∧ t = (true,true))

theorem ground_exact (a : ℝ) (ha : 0 < a) (s : Bool × Bool) :
    -a ≤ H a s ∧ (H a s = -a ↔ ground s) := by
  rcases s with ⟨i,j⟩
  cases i <;> cases j <;> simp [H, spin, ground]
  all_goals first | linarith | constructor <;> linarith

theorem pairs_exact (a q : ℝ) (ha : 0 < a) (hq : 0 < q) (s t : Bool × Bool) :
    -a-q/2 ≤ F a q s t ∧ (F a q s t = -a-q/2 ↔ pairs s t) := by
  rcases s with ⟨i,j⟩
  rcases t with ⟨k,l⟩
  cases i <;> cases j <;> cases k <;> cases l <;>
    simp [F, spin, pairs, ground] <;> constructor <;> linarith

instance groundDecidable (s : Bool × Bool) : Decidable (ground s) := by
  unfold ground; infer_instance
instance pairsDecidable (s t : Bool × Bool) : Decidable (pairs s t) := by
  unfold pairs; infer_instance

theorem ground_count : (Finset.univ.filter ground).card = 3 := by decide
theorem pair_count : (Finset.univ.filter (fun p : (Bool × Bool) × (Bool × Bool) => pairs p.1 p.2)).card = 5 := by decide
theorem fiber_count (s : Bool × Bool) :
    (Finset.univ.filter (pairs s)).card =
      if s = (true,true) ∨ s = (false,true) then 2 else if s = (false,false) then 1 else 0 := by
  rcases s with ⟨i,j⟩
  cases i <;> cases j <;> decide

theorem nonuniform (a q : ℝ) (ha : 0 < a) (hq : 0 < q) :
    ((Finset.univ.filter (fun t => F a q (true,true) t = -a-q/2)).card : ℝ) /
      ((Finset.univ.filter (fun p : (Bool × Bool) × (Bool × Bool) => F a q p.1 p.2 = -a-q/2)).card : ℝ) = 2/5 ∧
    ((Finset.univ.filter (fun t => F a q (false,true) t = -a-q/2)).card : ℝ) /
      ((Finset.univ.filter (fun p : (Bool × Bool) × (Bool × Bool) => F a q p.1 p.2 = -a-q/2)).card : ℝ) = 2/5 ∧
    ((Finset.univ.filter (fun t => F a q (false,false) t = -a-q/2)).card : ℝ) /
      ((Finset.univ.filter (fun p : (Bool × Bool) × (Bool × Bool) => F a q p.1 p.2 = -a-q/2)).card : ℝ) = 1/5 := by
  classical
  simp only [(pairs_exact a q ha hq _ _).2, pair_count, fiber_count]
  norm_num

section Subset
variable {D : Type*} [Fintype D]

def energy (J : D → D → ℝ) (s : D → Bool) : ℝ :=
  (∑ i, ∑ j, J i j * spin (s i) * spin (s j)) / 2

def field (b : D → ℝ) (s : D → Bool) : ℝ := ∑ i, b i * spin (s i)

def flip (s : D → Bool) : D → Bool := fun i => !(s i)

theorem energy_flip (J : D → D → ℝ) (s : D → Bool) :
    energy J (flip s) = energy J s := by
  unfold energy flip
  simp only [spin_neg, mul_neg, neg_mul, neg_neg]

theorem field_flip (b : D → ℝ) (s : D → Bool) :
    field b (flip s) = -field b s := by
  unfold field flip
  simp only [spin_neg, mul_neg, Finset.sum_neg_distrib]

def diag (A : ℝ) (J : D → D → ℝ) (b : D → ℝ) (s : D → Bool) : ℝ :=
  A - energy J s - field b s

def off (A Q : ℝ) (J : D → D → ℝ) (s : D → Bool) : ℝ :=
  A + Q + energy J s

theorem subset_gap (A Q m M f : ℝ) (J : D → D → ℝ) (b : D → ℝ)
    (s u : D → Bool) (hm : m ≤ energy J s) (hM : energy J u = M)
    (hf : ∀ v, f ≤ diag A J b v) :
    Q + m + M ≤ off A Q J s - f := by
  have h1 := hf u
  have h2 := hf (flip u)
  rw [diag, hM] at h1
  rw [diag, energy_flip, field_flip, hM] at h2
  unfold off
  linarith

theorem subset_gap_attained (A Q m M : ℝ) (J : D → D → ℝ)
    (s u : D → Bool) (hm : energy J s = m) (hM : energy J u = M)
    (hmax : ∀ v, energy J v ≤ M) :
    (∀ v, A-M ≤ diag A J (fun _ => 0) v) ∧
    diag A J (fun _ => 0) u = A-M ∧
    off A Q J s - (A-M) = Q+m+M := by
  simp only [diag, field, zero_mul, Finset.sum_const_zero, sub_zero, off]
  refine ⟨fun v => by linarith [hmax v], by rw [hM], by rw [hm]; ring⟩
end Subset

section Blocks
variable {D C : Type*} [Fintype D] [Fintype C]

def bilinear (J : D → C → ℝ) (s : D → Bool) (z : C → Bool) : ℝ :=
  ∑ i, ∑ j, J i j * spin (s i) * spin (z j)

theorem bilinear_flip (J : D → C → ℝ) (s : D → Bool) (z : C → Bool) :
    bilinear J (flip s) z = -bilinear J s z := by
  unfold bilinear flip
  simp only [spin_neg, mul_neg, neg_mul, Finset.sum_neg_distrib]

theorem bilinear_self (J : D → D → ℝ) (s : D → Bool) :
    bilinear J s s = 2 * energy J s := by
  unfold bilinear energy
  ring

def crossField (J : D → C → ℝ) (z : C → Bool) (i : D) : ℝ :=
    ∑ j, J i j * spin (z j)

theorem cross_field (J : D → C → ℝ) (s : D → Bool) (z : C → Bool) :
    bilinear J s z = field (crossField J z) s := by
  unfold bilinear field crossField
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem add_field (b c : D → ℝ) (s : D → Bool) :
    field (fun i => b i + c i) s = field b s + field c s := by
  unfold field
  simp only [add_mul, Finset.sum_add_distrib]

/-- Literal pair Hamiltonian for a block decomposition, up to common pin constant.
    The diagonal of J within either block can be zero; cross block is encoded
    once with its transpose implicit. P is the summed disagreement pin charge. -/
def blockPair (JD : D → D → ℝ) (JC : C → C → ℝ) (J : D → C → ℝ)
    (b : D → ℝ) (c : C → ℝ) (P : ℝ)
    (s t : D → Bool) (z w : C → Bool) : ℝ :=
  -(bilinear JD s t + bilinear JC z w + bilinear J s w + bilinear J t z)/2
  -(field b s + field b t + field c z + field c w)/2 + P

theorem block_pair_flip (JD : D → D → ℝ) (JC : C → C → ℝ) (J : D → C → ℝ)
    (b : D → ℝ) (c : C → ℝ) (P : ℝ) (s : D → Bool) (z : C → Bool) :
    blockPair JD JC J b c P s (flip s) z z =
      off (-energy JC z-field c z) P JD s := by
  have h : bilinear JD s (flip s) = -bilinear JD s s := by
    unfold bilinear flip
    simp only [spin_neg,mul_neg,Finset.sum_neg_distrib]
  unfold blockPair off
  rw [h, bilinear_flip, field_flip, bilinear_self, bilinear_self]
  ring

theorem block_pair_diag (JD : D → D → ℝ) (JC : C → C → ℝ) (J : D → C → ℝ)
    (b : D → ℝ) (c : C → ℝ) (s : D → Bool) (z : C → Bool) :
    blockPair JD JC J b c 0 s s z z =
      diag (-energy JC z-field c z) JD (fun i => b i + crossField J z i) s := by
  unfold blockPair diag
  rw [bilinear_self, bilinear_self, add_field, cross_field]
  ring

theorem literal_gap (JD : D → D → ℝ) (JC : C → C → ℝ) (J : D → C → ℝ)
    (b : D → ℝ) (c : C → ℝ) (P m M f : ℝ)
    (s u : D → Bool) (z : C → Bool) (hm : m ≤ energy JD s)
    (hM : energy JD u = M)
    (hmin : ∀ v w, f ≤ blockPair JD JC J b c 0 v v w w) :
    P+m+M ≤ blockPair JD JC J b c P s (flip s) z z - f := by
  rw [block_pair_flip]
  apply subset_gap _ _ _ _ _ _ _ s u hm hM
  intro v
  rw [← block_pair_diag]
  exact hmin v z
theorem field_const (L : ℝ) (w : C → Bool) :
    field (fun _ => L) w = L * ∑ j, spin (w j) := by
  unfold field
  rw [Finset.mul_sum]

theorem spin_deficit (w : C → Bool) (hw : w ≠ fun _ => true) :
    ∑ j, spin (w j) ≤ (Fintype.card C : ℝ)-2 := by
  classical
  have he : ∃ j, w j = false := by
    by_contra! h
    apply hw
    funext j
    cases hj : w j
    · exact (h j hj).elim
    · rfl
  obtain ⟨j,hj⟩ := he
  have hnon : ∀ i : C, 0 ≤ 1-spin (w i) := by
    intro i
    cases w i <;> norm_num [spin]
  have hs := Finset.single_le_sum (f := fun i : C => 1-spin (w i))
    (fun i _ => hnon i) (Finset.mem_univ j)
  change 1-spin (w j) ≤ ∑ i, (1-spin (w i)) at hs
  rw [hj, spin_false, Finset.sum_sub_distrib] at hs
  simp at hs
  linarith

theorem block_pin_attainment (JD : D → D → ℝ) (JC : C → C → ℝ) (J : D → C → ℝ)
    (P m M : ℝ) (s u : D → Bool) (hm : energy JD s = m)
    (hM : energy JD u = M) (hmax : ∀ v, energy JD v ≤ M) :
    ∃ (b : D → ℝ) (c : C → ℝ) (f : ℝ),
      (∀ v w, f ≤ blockPair JD JC J b c 0 v v w w) ∧
      blockPair JD JC J b c 0 u u (fun _ => true) (fun _ => true) = f ∧
      blockPair JD JC J b c P s (flip s) (fun _ => true) (fun _ => true) - f = P+m+M := by
  classical
  let z : C → Bool := fun _ => true
  let b : D → ℝ := fun i => -crossField J z i
  let g : (D → Bool) × (C → Bool) → ℝ :=
    fun p => blockPair JD JC J b (fun _ => 0) 0 p.1 p.1 p.2 p.2
  let L : ℝ := 1 + ∑ p, |g p - g (u,z)|
  have hL : 0 < L := by
    unfold L
    have h := Finset.sum_nonneg (s := Finset.univ) (f := fun p => |g p - g (u,z)|)
      (fun _ _ => abs_nonneg _)
    linarith
  have hzero : (fun i => b i + crossField J z i) = fun _ => 0 := by
    funext i
    simp [b]
  have hg : ∀ v, g (u,z) ≤ g (v,z) := by
    intro v
    change blockPair JD JC J b (fun _ => 0) 0 u u z z ≤
      blockPair JD JC J b (fun _ => 0) 0 v v z z
    rw [block_pair_diag, block_pair_diag, hzero]
    simp [diag, field, hM]
    linarith [hmax v]
  have hshift : ∀ v w,
      blockPair JD JC J b (fun _ => L) 0 v v w w =
       g (v,w) - L * ∑ j, spin (w j) := by
    intro v w
    change blockPair JD JC J b (fun _ => L) 0 v v w w =
      blockPair JD JC J b (fun _ => 0) 0 v v w w - L * ∑ j, spin (w j)
    rw [block_pair_diag, block_pair_diag]
    simp [diag,field_const]
    ring
  have hz : ∑ j, spin (z j) = (Fintype.card C : ℝ) := by simp [z]
  let f := blockPair JD JC J b (fun _ => L) 0 u u z z
  refine ⟨b, fun _ => L, f, ?_, rfl, ?_⟩
  · intro v w
    change blockPair JD JC J b (fun _ => L) 0 u u z z ≤ _
    rw [hshift, hshift, hz]
    by_cases h : w = z
    · subst w
      rw [hz]
      linarith [hg v]
    · have hs := spin_deficit w h
      have hprod := mul_le_mul_of_nonneg_left hs hL.le
      have habs := Finset.single_le_sum (f := fun p : (D → Bool) × (C → Bool) =>
        |g p - g (u,z)|) (fun _ _ => abs_nonneg _) (Finset.mem_univ (v,w))
      have hlb := neg_abs_le (g (v,w) - g (u,z))
      dsimp [L] at hL
      have hbound : g (u,z) - g (v,w) ≤ L := by
        dsimp [L]
        linarith
      linarith
  · change blockPair JD JC J b (fun _ => L) P s (flip s) z z -
       blockPair JD JC J b (fun _ => L) 0 u u z z = P+m+M
    rw [block_pair_flip, block_pair_diag, hzero]
    simp [off, diag, field, hm, hM]
    ring

end Blocks

end Formulas
end SCARobustFormal

#print axioms SCARobustFormal.spin_neg
#print axioms SCARobustFormal.ground_exact
#print axioms SCARobustFormal.pairs_exact
#print axioms SCARobustFormal.ground_count
#print axioms SCARobustFormal.pair_count
#print axioms SCARobustFormal.fiber_count
#print axioms SCARobustFormal.nonuniform
#print axioms SCARobustFormal.energy_flip
#print axioms SCARobustFormal.field_flip
#print axioms SCARobustFormal.subset_gap
#print axioms SCARobustFormal.subset_gap_attained
#print axioms SCARobustFormal.bilinear_flip
#print axioms SCARobustFormal.bilinear_self
#print axioms SCARobustFormal.cross_field
#print axioms SCARobustFormal.add_field
#print axioms SCARobustFormal.block_pair_flip
#print axioms SCARobustFormal.block_pair_diag
#print axioms SCARobustFormal.literal_gap
#print axioms SCARobustFormal.field_const
#print axioms SCARobustFormal.spin_deficit
#print axioms SCARobustFormal.block_pin_attainment
