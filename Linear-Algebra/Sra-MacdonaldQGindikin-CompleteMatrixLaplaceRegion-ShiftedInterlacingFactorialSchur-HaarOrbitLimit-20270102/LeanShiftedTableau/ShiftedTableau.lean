import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
open scoped BigOperators
namespace GindikinTableau
noncomputable section
def Cell {l : ℕ} (shape : Fin l→ℕ) := Σ i : Fin l, Fin (shape i)
instance {l : ℕ} (shape : Fin l→ℕ) : Fintype (Cell shape) := inferInstanceAs (Fintype (Σ i : Fin l,Fin (shape i)))
def Semistandard {l N : ℕ} (shape : Fin l→ℕ) (T : Cell shape→Fin N) : Prop :=
  (∀ x y : Cell shape, x.1=y.1 → x.2.val≤y.2.val → T x≤T y) ∧
  (∀ x y : Cell shape, x.1<y.1 → x.2.val=y.2.val → T x<T y)
theorem entry_ge_row {l N : ℕ} {shape : Fin l→ℕ} (hshape : Antitone shape)
    {T : Cell shape→Fin N} (hT : Semistandard shape T) (x : Cell shape) :
    x.1.val≤(T x).val := by
  have he : ∀ n : ℕ, ∀ hn : n<l, ∀ j : Fin (shape ⟨n,hn⟩),
      n≤(T ⟨⟨n,hn⟩,j⟩).val := by
    intro n
    induction n with
    | zero => intro hn j; exact Nat.zero_le _
    | succ n ih =>
      intro hn j
      let i : Fin l := ⟨n,by omega⟩
      let i' : Fin l := ⟨n+1,hn⟩
      have hlt : i < i' := by change n<n+1; omega
      have hle : shape i'≤shape i := hshape hlt.le
      let j' : Fin (shape i) := ⟨j.val,lt_of_lt_of_le j.isLt hle⟩
      have hprev := ih i.isLt j'
      have hnext := hT.2 ⟨i,j'⟩ ⟨i',j⟩ hlt rfl
      change (T ⟨i,j'⟩).val < (T ⟨i',j⟩).val at hnext
      exact Nat.succ_le_of_lt (lt_of_le_of_lt hprev hnext)
  obtain ⟨⟨i,hi⟩,j⟩ := x
  exact he i hi j

def padded (a : ℕ→ℝ) (M k : ℕ) : ℝ := if k<M then a k else 0

def weight {l N : ℕ} {shape : Fin l→ℕ} (a : ℕ→ℝ) (M : ℕ)
    (b : Fin N→ℝ) (T : Cell shape→Fin N) : ℝ :=
  ∏ x : Cell shape, (b (T x)-padded a M ((T x).val+x.2.val-x.1.val))

theorem index_factor_nonneg {d l N M : ℕ} {shape : Fin l→ℕ}
    (hd : l≤d) (hN : M+d-1≤N)
    (a : ℕ→ℝ) (b : Fin N→ℝ) (hb : ∀ i, 0≤b i) (hord : Antitone b)
    (hshift : ∀ k (_hk : k<M) (hi : k+d-1<N), a k≤b ⟨k+d-1,hi⟩)
    (T : Cell shape→Fin N) (x : Cell shape) (hentry : x.1.val≤(T x).val) :
    0≤b (T x)-padded a M ((T x).val+x.2.val-x.1.val) := by
  let k := (T x).val+x.2.val-x.1.val
  change 0≤b (T x)-padded a M k
  by_cases hk : k<M
  · have hi : k+d-1<N := by
      have hx := x.1.isLt
      omega
    have hidx : T x≤(⟨k+d-1,hi⟩ : Fin N) := by
      change (T x).val≤k+d-1
      have hx := x.1.isLt
      dsimp [k]
      omega
    rw [padded,if_pos hk]
    exact sub_nonneg.mpr ((hshift k hk hi).trans (hord hidx))
  · rw [padded,if_neg hk,sub_zero]
    exact hb _

theorem tableau_weight_nonneg {d l N M : ℕ} {shape : Fin l→ℕ}
    (hshape : Antitone shape) (hd : l≤d) (hN : M+d-1≤N)
    (a : ℕ→ℝ) (b : Fin N→ℝ) (hb : ∀i,0≤b i) (hord : Antitone b)
    (hshift : ∀ k (_hk : k<M) (hi : k+d-1<N), a k≤b ⟨k+d-1,hi⟩)
    (T : Cell shape→Fin N) (hT : Semistandard shape T) :
    0≤weight a M b T := by
  unfold weight
  exact Finset.prod_nonneg (fun x _=>index_factor_nonneg hd hN a b hb hord hshift T x (entry_ge_row hshape hT x))

def factorialTableau {l N : ℕ} (shape : Fin l→ℕ) (a : ℕ→ℝ) (M : ℕ) (b : Fin N→ℝ) : ℝ := by
  classical
  exact ∑ T ∈ Finset.univ.filter (Semistandard shape), weight a M b T

theorem factorial_tableau_nonneg {d l N M : ℕ} {shape : Fin l→ℕ}
    (hshape : Antitone shape) (hd : l≤d) (hN : M+d-1≤N)
    (a : ℕ→ℝ) (b : Fin N→ℝ) (hb : ∀i,0≤b i) (hord : Antitone b)
    (hshift : ∀ k (_hk : k<M) (hi : k+d-1<N), a k≤b ⟨k+d-1,hi⟩) :
    0≤factorialTableau shape a M b := by
  classical
  unfold factorialTableau
  apply Finset.sum_nonneg
  intro T hT
  exact tableau_weight_nonneg hshape hd hN a b hb hord hshift T (Finset.mem_filter.mp hT).2
end
end GindikinTableau
namespace GindikinTilt
noncomputable section
def tilt (L x : ℝ) : ℝ := L*x/(1+L*x)

theorem tilt_nonneg {L x : ℝ} (hL : 0≤L) (hx : 0≤x) : 0≤tilt L x := by
  exact div_nonneg (mul_nonneg hL hx) (by positivity)

theorem tilt_lt_one {L x : ℝ} (hL : 0≤L) (hx : 0≤x) : tilt L x<1 := by
  unfold tilt
  apply (div_lt_iff₀ (show 0<1+L*x by positivity)).mpr
  linarith

theorem tilt_le_scale {L x : ℝ} (hL : 0≤L) (hx : 0≤x) : tilt L x≤L*x := by
  unfold tilt
  apply (div_le_iff₀ (show 0<1+L*x by positivity)).mpr
  nlinarith [sq_nonneg (L*x)]

theorem tilt_order {L x y : ℝ} (hL : 0≤L) (hx : 0≤x) (hxy : x≤y) :
    tilt L x≤tilt L y := by
  have hy : 0≤y := hx.trans hxy
  unfold tilt
  apply (div_le_div_iff₀ (show 0<1+L*x by positivity) (show 0<1+L*y by positivity)).mpr
  nlinarith [mul_nonneg hL (sub_nonneg.mpr hxy)]

theorem tilt_antitone {L : ℝ} (hL : 0≤L) {N : ℕ} (b : Fin N→ℝ)
    (hb : ∀ i,0≤b i) (hord : Antitone b) : Antitone (fun i=>tilt L (b i)) := by
  intro i j hij
  exact tilt_order hL (hb j) (hord hij)
theorem tilted_shift {d N M : ℕ} {L : ℝ} (hL : 0≤L)
    (a : ℕ→ℝ) (b : Fin N→ℝ) (ha : ∀ k<M,0≤a k)
    (hshift : ∀k (_hk:k<M) (hi:k+d-1<N),a k≤b ⟨k+d-1,hi⟩) :
    ∀k (_hk:k<M) (hi:k+d-1<N), tilt L (a k)≤tilt L (b ⟨k+d-1,hi⟩) := by
  intro k hk hi
  exact tilt_order hL (ha k hk) (hshift k hk hi)

theorem tilted_tableau_nonneg {d l N M : ℕ} {shape : Fin l→ℕ} {L : ℝ}
    (hL : 0≤L) (hshape : Antitone shape) (hd : l≤d) (hN : M+d-1≤N)
    (a : ℕ→ℝ) (b : Fin N→ℝ) (ha : ∀ k<M,0≤a k) (hb : ∀i,0≤b i)
    (hord : Antitone b)
    (hshift : ∀k (_hk:k<M) (hi:k+d-1<N),a k≤b ⟨k+d-1,hi⟩) :
    0≤GindikinTableau.factorialTableau shape (fun k=>tilt L (a k)) M (fun i=>tilt L (b i)) := by
  exact GindikinTableau.factorial_tableau_nonneg hshape hd hN _ _
    (fun i=>tilt_nonneg hL (hb i)) (tilt_antitone hL b hb hord) (tilted_shift hL a b ha hshift)

theorem tilt_factor {L x z : ℝ} (hL : 0≤L) (hx : 0≤x) :
    1-tilt L x*z=(1+x*(L*(1-z)))/(1+x*L) := by
  have he : 0<1+L*x := by positivity
  unfold tilt
  rw [mul_comm x L,show x*(L*(1-z))=L*x*(1-z) by ring]
  field_simp
  ring

def finiteF {M N : ℕ} (a : Fin M→ℝ) (b : Fin N→ℝ) (s : ℝ) : ℝ :=
  (∏ j, (1+a j*s))/(∏ i, (1+b i*s))
theorem finiteF_pos {M N : ℕ} (a : Fin M→ℝ) (b : Fin N→ℝ)
    (ha : ∀j,0≤a j) (hb : ∀i,0≤b i) {s : ℝ} (hs : 0≤s) :
    0<finiteF a b s := by
  unfold finiteF
  apply div_pos
  · exact Finset.prod_pos (fun j _=>by have := ha j; positivity)
  · exact Finset.prod_pos (fun i _=>by have := hb i; positivity)
theorem tilted_finite_product {M N : ℕ} (a : Fin M→ℝ) (b : Fin N→ℝ)
    (ha : ∀j,0≤a j) (hb : ∀i,0≤b i) {L z : ℝ} (hL : 0≤L) :
    (∏ j,(1-tilt L (a j)*z))/(∏ i,(1-tilt L (b i)*z)) =
      finiteF a b (L*(1-z))/finiteF a b L := by
  simp only [tilt_factor hL (ha _),tilt_factor hL (hb _),Finset.prod_div_distrib]
  unfold finiteF
  ring
end
end GindikinTilt
namespace GindikinTilt
theorem tilt_summable {L : ℝ} (hL : 0≤L) (a : ℕ→ℝ) (ha : ∀n,0≤a n) (hs : Summable a) :
    Summable (fun n=>tilt L (a n)) := by
  exact Summable.of_nonneg_of_le (fun n=>tilt_nonneg hL (ha n)) (fun n=>tilt_le_scale hL (ha n)) (hs.mul_left L)
theorem geometric_shift {q t : ℝ} (hq : 0≤q) (d : ℕ) (hd : 0<d) (ht : t≤q^(d-1)) (j : ℕ) :
    t*q^j≤q^(j+d-1) := by
  have he : j+d-1=j+(d-1) := by omega
  rw [he,pow_add,mul_comm t]
  exact mul_le_mul_of_nonneg_left ht (pow_nonneg hq _)
theorem geometric_summable {q t : ℝ} (hq : 0≤q) (hq1 : q<1) :
    Summable (fun j : ℕ=>q^j) ∧ Summable (fun j : ℕ=>t*q^j) :=
  ⟨summable_geometric_of_lt_one hq hq1,(summable_geometric_of_lt_one hq hq1).mul_left t⟩
end GindikinTilt

#print axioms GindikinTableau.entry_ge_row
#print axioms GindikinTableau.index_factor_nonneg
#print axioms GindikinTableau.tableau_weight_nonneg
#print axioms GindikinTableau.factorial_tableau_nonneg
#print axioms GindikinTilt.tilt_nonneg
#print axioms GindikinTilt.tilt_lt_one
#print axioms GindikinTilt.tilt_le_scale
#print axioms GindikinTilt.tilt_order
#print axioms GindikinTilt.tilt_antitone
#print axioms GindikinTilt.tilted_shift
#print axioms GindikinTilt.tilted_tableau_nonneg
#print axioms GindikinTilt.tilt_factor
#print axioms GindikinTilt.finiteF_pos
#print axioms GindikinTilt.tilted_finite_product
#print axioms GindikinTilt.tilt_summable
#print axioms GindikinTilt.geometric_shift
#print axioms GindikinTilt.geometric_summable
