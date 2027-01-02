import Candidates
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.Convex.Combination
import Mathlib.Topology.Constructions
import Mathlib.Tactic.Abel
open scoped Pointwise BigOperators
namespace FreyerHenk
open Set
noncomputable section
def bq {n : ℕ} (w : RVec n) (δ : ℝ) (x y : RVec n) : ℝ :=
  dotv x y+δ*dotv w x*dotv w y
theorem bq_symm {n : ℕ} (w : RVec n) (δ : ℝ) (x y : RVec n) :
    bq w δ x y=bq w δ y x := by
  unfold bq
  rw [dotv_symm x y]
  ring
theorem bq_self {n : ℕ} (w : RVec n) (δ : ℝ) (x : RVec n) :
    bq w δ x x=qnorm w δ x := by simp [bq,qnorm,dotv_self,pow_two,mul_assoc]
theorem bq_add_left {n : ℕ} (w : RVec n) (δ : ℝ) (x y z : RVec n) :
    bq w δ (x+y) z=bq w δ x z+bq w δ y z := by
  simp only [bq,dotv_add_left,dotv_add_right]
  ring
theorem bq_add_right {n : ℕ} (w : RVec n) (δ : ℝ) (x y z : RVec n) :
    bq w δ x (y+z)=bq w δ x y+bq w δ x z := by
  rw [bq_symm w δ x (y+z),bq_add_left,bq_symm w δ y x,bq_symm w δ z x]
theorem bq_smul_left {n : ℕ} (w : RVec n) (δ a : ℝ) (x y : RVec n) :
    bq w δ (a • x) y=a*bq w δ x y := by
  simp only [bq,dotv_smul_left,dotv_smul_right]
  ring
theorem bq_smul_right {n : ℕ} (w : RVec n) (δ a : ℝ) (x y : RVec n) :
    bq w δ x (a • y)=a*bq w δ x y := by
  rw [bq_symm w δ x (a • y),bq_smul_left,bq_symm w δ y x]
theorem bq_neg_left {n : ℕ} (w : RVec n) (δ : ℝ) (x y : RVec n) :
    bq w δ (-x) y= -bq w δ x y := by simpa using bq_smul_left w δ (-1) x y
theorem bq_neg_right {n : ℕ} (w : RVec n) (δ : ℝ) (x y : RVec n) :
    bq w δ x (-y)= -bq w δ x y := by simpa using bq_smul_right w δ (-1) x y
theorem bq_sub_left {n : ℕ} (w : RVec n) (δ : ℝ) (x y z : RVec n) :
    bq w δ (x-y) z=bq w δ x z-bq w δ y z := by
  simp only [sub_eq_add_neg,bq_add_left,bq_neg_left]
theorem bq_sub_right {n : ℕ} (w : RVec n) (δ : ℝ) (x y z : RVec n) :
    bq w δ x (y-z)=bq w δ x y-bq w δ x z := by
  simp only [sub_eq_add_neg,bq_add_right,bq_neg_right]
theorem qnorm_smul {n : ℕ} (w : RVec n) (δ a : ℝ) (x : RVec n) :
    qnorm w δ (a • x)=a^2*qnorm w δ x := by
  simp only [qnorm,nsq_smul,dotv_smul_right]
  ring
theorem qnorm_neg {n : ℕ} (w : RVec n) (δ : ℝ) (x : RVec n) :
    qnorm w δ (-x)=qnorm w δ x := by simpa using qnorm_smul w δ (-1) x
theorem qnorm_diff {n : ℕ} (w : RVec n) (δ : ℝ) (x y : RVec n) :
    qnorm w δ (x-y)=qnorm w δ x-2*bq w δ x y+qnorm w δ y := by
  rw [←bq_self w δ (x-y),←bq_self w δ x,←bq_self w δ y]
  simp only [bq_sub_left,bq_sub_right]
  rw [bq_symm w δ y x]
  ring
def qCell {n : ℕ} (w : RVec n) (δ : ℝ) (L : AddSubgroup (RVec n)) : Set (RVec n) :=
  {x | ∀ l∈L,l≠0→2*bq w δ x l<qnorm w δ l}
theorem qCell_iff_min {n : ℕ} (w : RVec n) (δ : ℝ) (L : AddSubgroup (RVec n)) (x : RVec n) :
    x∈qCell w δ L ↔ ∀ l∈L,l≠0→qnorm w δ x<qnorm w δ (x-l) := by
  constructor
  · intro h l hl hn
    have hh := h l hl hn
    rw [qnorm_diff]
    linarith
  · intro h l hl hn
    have hh := h l hl hn
    rw [qnorm_diff] at hh
    linarith
theorem qCell_convex {n : ℕ} (w : RVec n) (δ : ℝ) (L : AddSubgroup (RVec n)) : Convex ℝ (qCell w δ L) := by
  intro x hx y hy a b ha hb hab l hl hn
  have h1 := hx l hl hn
  have h2 := hy l hl hn
  rw [bq_add_left,bq_smul_left,bq_smul_left]
  have he : a*qnorm w δ l+b*qnorm w δ l=qnorm w δ l := by rw [←add_mul,hab,one_mul]
  have hp : 0<a∨0<b := by
    by_cases h : 0<a
    · exact Or.inl h
    · exact Or.inr (by linarith)
  rcases hp with hp|hp
  · linarith [mul_lt_mul_of_pos_left h1 hp,mul_le_mul_of_nonneg_left h2.le hb]
  · linarith [mul_le_mul_of_nonneg_left h1.le ha,mul_lt_mul_of_pos_left h2 hp]
theorem qCell_symm {n : ℕ} (w : RVec n) (δ : ℝ) (L : AddSubgroup (RVec n)) (x : RVec n)
    (hx : x∈qCell w δ L) : -x∈qCell w δ L := by
  intro l hl hn
  have h := hx (-l) (L.neg_mem hl) (neg_ne_zero.mpr hn)
  simpa only [bq_neg_right,bq_neg_left,qnorm_neg] using h
theorem qCell_excludes_half {n : ℕ} (w : RVec n) (δ : ℝ) (L : AddSubgroup (RVec n))
    (x : RVec n) (hx : x∈qCell w δ L) (h2 : (2:ℝ) • x∈L) : x=0 := by
  by_contra hn
  have hnon : (2:ℝ) • x≠0 := smul_ne_zero (by norm_num) hn
  have h := hx ((2:ℝ) • x) h2 hnon
  rw [bq_smul_right,bq_self,qnorm_smul] at h
  linarith
def castVecHom {n : ℕ} : ZVec n→+RVec n where
  toFun := castVec
  map_zero' := by funext i; simp [castVec]
  map_add' := castVec_add
def castLattice {n : ℕ} (A : ZVec n→+ZVec n) : AddSubgroup (RVec n) :=
  (latticeL A).map (castVecHom (n:=n))
theorem int_nsq_ge_one {n : ℕ} (z : ZVec n) (hz : z≠0) : 1≤nsq (castVec z) := by
  have h : ∃ i,z i≠0 := by
    by_contra hn
    push Not at hn
    exact hz (funext hn)
  obtain ⟨i,hi⟩ := h
  have h'' : |z i|≥1 := by
    by_cases h : 0≤z i
    · rw [abs_of_nonneg h]; omega
    · rw [abs_of_nonpos (by omega)]; omega
  have h' : |(z i:ℝ)|≥1 := by exact_mod_cast h''
  have hsq : 1≤(z i:ℝ)^2 := by
    have ha := abs_nonneg (z i:ℝ)
    nlinarith [sq_abs (z i:ℝ),mul_nonneg (sub_nonneg.mpr h') (add_nonneg ha (by norm_num : (0:ℝ)≤1))]
  exact hsq.trans (Finset.single_le_sum (f:=fun i=>(castVec z i)^2) (fun _ _=>sq_nonneg _) (Finset.mem_univ i))
theorem castLattice_nsq_ge_one {n : ℕ} (A : ZVec n→+ZVec n) (l : RVec n)
    (hl : l∈castLattice A) (hn : l≠0) : 1≤nsq l := by
  obtain ⟨z,hz,rfl⟩ := AddSubgroup.mem_map.mp hl
  have hzn : z≠0 := by
    intro h
    subst z
    exact hn (by simp)
  exact int_nsq_ge_one z hzn
theorem small_qnorm_mem_cell {n : ℕ} (A : ZVec n→+ZVec n) (w : RVec n) (δ : ℝ)
    (hδ : 0≤δ) (x : RVec n) (hx : qnorm w δ x≤1/16) :
    x∈qCell w δ (castLattice A) := by
  intro l hl hn
  have hL := (castLattice_nsq_ge_one A l hl hn).trans (qnorm_lower w hδ l)
  have hn' : 0≤qnorm w δ ((1/2:ℝ) • l-(2:ℝ) • x) :=
    (nsq_nonneg _).trans (qnorm_lower w hδ _)
  rw [qnorm_diff,qnorm_smul,qnorm_smul,bq_smul_left,bq_smul_right,bq_symm w δ l x] at hn'
  norm_num at hn'
  linarith
theorem unique_rep_mem_cell {n : ℕ} (A : ZVec n→+ZVec n) (t : RVec n) (M : MinSystem A t)
    (c : ZVec n ⧸ latticeL A)
    (hu : ∀ y,qClass A y=c→y≠M.rep c→qnorm M.w M.δ (shifted t (M.rep c))<qnorm M.w M.δ (shifted t y)) :
    shifted t (M.rep c)∈qCell M.w M.δ (castLattice A) := by
  apply (qCell_iff_min _ _ _ _).mpr
  intro l hl hn
  obtain ⟨z,hz,rfl⟩ := AddSubgroup.mem_map.mp hl
  have hzn : z≠0 := by intro h; subst z; exact hn (by simp)
  let y := M.rep c-z
  have hy : qClass A y=c := by
    rw [←M.rep_class c]
    change (((M.rep c-z : ZVec n) : ZVec n ⧸ latticeL A))=(M.rep c : ZVec n ⧸ latticeL A)
    rw [QuotientAddGroup.eq_iff_sub_mem]
    have he : M.rep c-z-M.rep c= -z := by abel
    rw [he]
    exact (latticeL A).neg_mem hz
  have hyne : y≠M.rep c := by
    intro h
    apply hzn
    exact sub_eq_self.mp h
  have he : shifted t y=shifted t (M.rep c)-castVecHom z := by
    funext i
    change ((M.rep c i-z i:ℤ):ℝ)-t i=((M.rep c i:ℤ):ℝ)-t i-(z i:ℝ)
    push_cast
    ring
  rw [←he]
  exact hu y hy hyne
end
end FreyerHenk
#print axioms FreyerHenk.bq_symm
#print axioms FreyerHenk.bq_self
#print axioms FreyerHenk.bq_add_left
#print axioms FreyerHenk.bq_add_right
#print axioms FreyerHenk.bq_smul_left
#print axioms FreyerHenk.bq_smul_right
#print axioms FreyerHenk.bq_neg_left
#print axioms FreyerHenk.bq_neg_right
#print axioms FreyerHenk.bq_sub_left
#print axioms FreyerHenk.bq_sub_right
#print axioms FreyerHenk.qnorm_smul
#print axioms FreyerHenk.qnorm_neg
#print axioms FreyerHenk.qnorm_diff
#print axioms FreyerHenk.qCell_iff_min
#print axioms FreyerHenk.qCell_convex
#print axioms FreyerHenk.qCell_symm
#print axioms FreyerHenk.qCell_excludes_half
#print axioms FreyerHenk.int_nsq_ge_one
#print axioms FreyerHenk.castLattice_nsq_ge_one
#print axioms FreyerHenk.small_qnorm_mem_cell
#print axioms FreyerHenk.unique_rep_mem_cell
