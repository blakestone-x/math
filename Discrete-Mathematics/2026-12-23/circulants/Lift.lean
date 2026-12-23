import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Int.Interval
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! A polynomial construction of diameter-three circulants. The three
selected directions may be any distinct members of the seven directions. -/
namespace Cubic
set_option maxHeartbeats 1600000

abbrev I := Fin 7
def idx (i : I) : ℤ := (i.val : ℤ) - 3
def g (i : I) (q : ℤ) := 129600 + 360 * idx i * q + idx i ^ 2 * q ^ 2
def d (i j k : I) := (360 : ℤ) / ((idx i - idx j) * (idx i - idx k))
def r (i j k : I) (x y z : ℤ) :=
  d i j k * (idx j * idx k * x - (idx j + idx k) * y + z)

def moments (i j k : I) (x y z : ℤ) : Prop :=
  r i j k x y z + r j k i x y z + r k i j x y z = 360*x ∧
  idx i*r i j k x y z + idx j*r j k i x y z + idx k*r k i j x y z = 360*y ∧
  idx i^2*r i j k x y z + idx j^2*r j k i x y z + idx k^2*r k i j x y z = 360*z

instance (i j k : I) (x y z : ℤ) : Decidable (moments i j k x y z) := by
  unfold moments
  infer_instance

theorem basis : ∀ i j k : I, i < j → j < k →
    moments i j k 1 0 0 ∧ moments i j k 0 1 0 ∧ moments i j k 0 0 1 := by
  decide +kernel

theorem synth (i j k : I) (h : i < j) (h' : j < k) (q x y z : ℤ) :
    r i j k x y z * g i q + r j k i x y z * g j q + r k i j x y z * g k q =
      360 * (129600*x + 360*q*y + q^2*z) := by
  have aux : ∀ a b c, moments i j k a b c →
      r i j k a b c * g i q + r j k i a b c * g j q + r k i j a b c * g k q =
        360 * (129600*a + 360*q*b + q^2*c) := by
    rintro a b c ⟨h₀, h₁, h₂⟩
    unfold g
    linear_combination 129600*h₀ + 360*q*h₁ + q^2*h₂
  obtain ⟨h₀, h₁, h₂⟩ := basis i j k h h'
  have ha := aux _ _ _ h₀
  have hb := aux _ _ _ h₁
  have hc := aux _ _ _ h₂
  unfold r at ha hb hc ⊢
  linear_combination x*ha + y*hb + z*hc

theorem data_bounds : ∀ i j k : I,
    |idx i| ≤ 3 ∧ |d i j k| ≤ 360 ∧ |d i j k * idx j * idx k| ≤ 3240 ∧
      |d i j k * (idx j + idx k)| ≤ 2160 := by
  decide +kernel

theorem bound (i j k : I) (x y z a b c : ℤ)
    (hx : |x| ≤ a) (hy : |y| ≤ b) (hz : |z| ≤ c) :
    |r i j k x y z| ≤ 3240*a + 2160*b + 360*c := by
  obtain ⟨_, hd, he, hf⟩ := data_bounds i j k
  unfold r
  rw [show d i j k * (idx j * idx k * x - (idx j + idx k) * y + z) =
        d i j k * idx j * idx k * x - d i j k * (idx j + idx k) * y + d i j k * z by ring]
  refine (abs_add_le _ _).trans (add_le_add ((abs_sub _ _).trans (add_le_add ?_ ?_)) ?_)
  · rw [abs_mul]; exact mul_le_mul he hx (abs_nonneg _) (by decide)
  · rw [abs_mul]; exact mul_le_mul hf hy (abs_nonneg _) (by decide)
  · rw [abs_mul]; exact mul_le_mul hd hz (abs_nonneg _) (by decide)

def raw (i j k : I) (x y z : ℤ) := r i j k x (360*y) (129600*z)
theorem carries (i j k : I) (q x y z : ℤ) (hq : 0 < q)
    (hx : |x| ≤ q) (hy : |y| ≤ q) (hz : |z| ≤ q) :
    |raw i j k x y z / q| ≤ 48000000 := by
  have hy' : |360*y| ≤ 360*q := by rw [abs_mul]; exact mul_le_mul (by decide) hy (abs_nonneg _) (by decide)
  have hz' : |129600*z| ≤ 129600*q := by rw [abs_mul]; exact mul_le_mul (by decide) hz (abs_nonneg _) (by decide)
  have hb := abs_le.mp (bound i j k _ _ _ _ _ _ hx hy' hz')
  unfold raw
  rw [abs_le]
  constructor
  · exact (Int.le_ediv_iff_mul_le hq).mpr (by linarith)
  · have hlt : r i j k x (360*y) (129600*z) / q < 48000001 :=
      (Int.ediv_lt_iff_lt_mul hq).mpr (by linarith)
    omega

-- A shift by q on a direction reduces to a linear combination of the
-- same three directions, up to an arbitrary multiple of q³.
theorem reduce (i j k : I) (h : i < j) (h' : j < k) (q u v w : ℤ) (hq : 0 < q)
    (hu : |u/q| ≤ 48000000) (hv : |v/q| ≤ 48000000) (hw : |w/q| ≤ 48000000) :
    ∃ a b c l : ℤ,
      -466560000000 ≤ a ∧ a < q+466560000000 ∧
      -466560000000 ≤ b ∧ b < q+466560000000 ∧
      -466560000000 ≤ c ∧ c < q+466560000000 ∧
      a*g i q + b*g j q + c*g k q =
        u*g i q + v*g j q + w*g k q - q^3*l := by
  let A := u/q + v/q + w/q
  let B := idx i*(u/q) + idx j*(v/q) + idx k*(w/q)
  have ha : |A| ≤ 144000000 := (abs_add_le _ _).trans
    (add_le_add ((abs_add_le _ _).trans (add_le_add hu hv)) hw)
  have hb : |B| ≤ 432000000 := by
    have f : ∀ p : I, ∀ m : ℤ, |m| ≤ 48000000 → |idx p*m| ≤ 144000000 := by
      intro p m hm
      rw [abs_mul]
      exact mul_le_mul (data_bounds p p p).1 hm (abs_nonneg _) (by decide)
    exact (abs_add_le _ _).trans
      (add_le_add ((abs_add_le _ _).trans (add_le_add (f i _ hu) (f j _ hv))) (f k _ hw))
  have box : ∀ p s t : I, ∀ m : ℤ, -466560000000 ≤ m%q + r p s t 0 A B ∧
      m%q + r p s t 0 A B < q+466560000000 := by
    intro p s t m
    have e := abs_le.mp (bound p s t 0 A B 0 _ _ (by decide) ha hb)
    have := Int.emod_nonneg m hq.ne'
    have := Int.emod_lt_of_pos m hq
    omega
  refine ⟨u%q + r i j k 0 A B, v%q + r j k i 0 A B, w%q + r k i j 0 A B,
    idx i^2*(u/q) + idx j^2*(v/q) + idx k^2*(w/q),
    (box i j k u).1, (box i j k u).2, (box j k i v).1, (box j k i v).2,
    (box k i j w).1, (box k i j w).2, ?_⟩
  have hs := synth i j k h h' q 0 A B
  unfold A B g at hs
  unfold g
  linear_combination hs + (129600+360*idx i*q+idx i^2*q^2)*(Int.emod_add_mul_ediv u q) +
    (129600+360*idx j*q+idx j^2*q^2)*(Int.emod_add_mul_ediv v q) +
    (129600+360*idx k*q+idx k^2*q^2)*(Int.emod_add_mul_ediv w q)

theorem digits (q t m : ℤ) (hq : 0 < q) (he : q = 360*t+1) :
    ∃ x y z l : ℤ, |x| ≤ q ∧ |y| ≤ q ∧ |z| ≤ q ∧
      46656000*(x + q*y + q^2*z) = m + q^3*l := by
  -- 360 is a unit modulo q³.
  let v := -t * (q^2+q+1)
  have hv : 360*v = 1-q^3 := by unfold v; rw [he]; ring
  let a := v^3*m
  have h : ∀ b : ℤ, |b%q| ≤ q := fun b => by
    rw [abs_of_nonneg (Int.emod_nonneg b hq.ne')]
    exact (Int.emod_lt_of_pos b hq).le
  refine ⟨a%q, a/q%q, a/q/q%q, (-3+3*q^3-q^6)*m - 46656000*(a/q/q/q),
    h a, h _, h _, ?_⟩
  have e : a%q + q*(a/q%q) + q^2*(a/q/q%q) = a - q^3*(a/q/q/q) := by
    linear_combination Int.emod_add_mul_ediv a q + q*(Int.emod_add_mul_ediv (a/q) q) +
      q^2*(Int.emod_add_mul_ediv (a/q/q) q)
  rw [e]
  have e' : 46656000*a = (1-q^3)^3*m := by rw [← hv]; unfold a; ring
  linear_combination e'

def radius (t : ℤ) := 180*t+466560000000

theorem liftThree (i j k : I) (h : i < j) (h' : j < k)
    (q t m : ℤ) (hq : 0 < q) (he : q = 360*t+1) :
    ∃ a b c l : ℤ, |a| ≤ radius t ∧ |b| ≤ radius t ∧ |c| ≤ radius t ∧
      a*g i q + b*g j q + c*g k q = m + q^3*l := by
  obtain ⟨x,y,z,l,hx,hy,hz,e⟩ := digits q t
    (m + 180*t*(g i q + g j q + g k q)) hq he
  obtain ⟨a,b,c,l',ha,ha',hb,hb',hc,hc',e'⟩ :=
    reduce i j k h h' q _ _ _ hq (carries i j k q x y z hq hx hy hz)
      (carries j k i q x y z hq hx hy hz) (carries k i j q x y z hq hx hy hz)
  refine ⟨a-180*t, b-180*t, c-180*t, l-l', ?_, ?_, ?_, ?_⟩
  · unfold radius; rw [abs_le]; omega
  · unfold radius; rw [abs_le]; omega
  · unfold radius; rw [abs_le]; omega
  · unfold raw at e'
    linear_combination e' + synth i j k h h' q x (360*y) (129600*z) + e

def signed (b : I → ℤ) (i : I) (e : Bool) : ℤ := if e then b i else -b i
abbrev Cover (w : ℕ) (b : I → ℤ) : Prop :=
  ∀ m : Fin w, ∃ i j k : I, i < j ∧ j < k ∧ ∃ e f h : Bool,
    (signed b i e + signed b j f + signed b k h) % (w : ℤ) = (m.val : ℤ)

-- Even-modulus labels from cslib-community/cslib-frontier PR 15698.
def labels168 : I → ℤ := fun i => [79,56,52,62,49,27,45].get i
-- Found by enumerating signed zero triples and completing the remaining labels.
def labels171 : I → ℤ := fun i => [1,28,29,6,17,83,85].get i
set_option maxRecDepth 8192 in
theorem evenSeed : Cover 168 labels168 := by decide +kernel
set_option maxRecDepth 8192 in
theorem oddSeed : Cover 171 labels171 := by decide +kernel

def Good (n D : ℕ) : Prop :=
  ∃ S : Finset (ZMod n), 0 ∉ S ∧ (∀ x ∈ S, -x ∈ S) ∧ S.card ≤ D ∧
    ∀ x : ZMod n, ∃ a ∈ insert 0 S, ∃ b ∈ insert 0 S, ∃ c ∈ insert 0 S, a+b+c = x

theorem assemble (w : ℕ) (hw : 0 < w) (B : I → ℤ) (seed : Cover w B)
    (M : ℕ) (R : ℤ) (G : I → ℤ)
    (lift : ∀ i j k : I, i < j → j < k → ∀ m : ℤ, ∃ a b c l : ℤ,
      |a| ≤ R ∧ |b| ≤ R ∧ |c| ≤ R ∧ a*G i + b*G j + c*G k = m + (M : ℤ)*l) :
    Good (w*M) (14*(2*R+1).toNat) := by
  let n := w*M
  let P := (Finset.univ : Finset I) ×ˢ Finset.Icc (-R) R
  let step (p : I × ℤ) : ZMod n := ↑(B p.1 + w*p.2*G p.1)
  let F := P.image step
  let both := F ∪ F.image Neg.neg
  let S := both.erase 0
  have hc : F.card ≤ 7 * (2*R+1).toNat := by
    refine Finset.card_image_le.trans ?_
    simp only [P, Finset.card_product, Finset.card_univ, Fintype.card_fin, Int.card_Icc, I]
    omega
  refine ⟨S, Finset.notMem_erase _ _, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨hx0,hxG⟩ := Finset.mem_erase.mp hx
    apply Finset.mem_erase.mpr
    refine ⟨neg_ne_zero.mpr hx0, Finset.mem_union.mpr ?_⟩
    rcases Finset.mem_union.mp hxG with hxF|hxF
    · exact Or.inr (Finset.mem_image_of_mem _ hxF)
    · obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hxF
      exact Or.inl (by simpa using hy)
  · apply Finset.card_erase_le.trans
    apply (Finset.card_union_le _ _).trans
    have hc' : (F.image Neg.neg).card ≤ F.card := Finset.card_image_le
    omega
  have mem : ∀ (i : I) (e : Bool) (a : ℤ), |a| ≤ R →
      ((signed B i e + w*a*G i : ℤ) : ZMod n) ∈ insert 0 S := by
    intro i e a ha
    have incl : ∀ z ∈ both, z ∈ insert 0 S := by
      intro z hz
      by_cases e0 : z = 0
      · exact Finset.mem_insert.mpr (.inl e0)
      · exact Finset.mem_insert.mpr (.inr (Finset.mem_erase.mpr ⟨e0,hz⟩))
    apply incl
    apply Finset.mem_union.mpr
    have aux : ∀ u : ℤ, |u| ≤ R → step (i,u) ∈ F := by
      intro u hu
      exact Finset.mem_image_of_mem _ (Finset.mem_product.mpr
        ⟨Finset.mem_univ _, Finset.mem_Icc.mpr (abs_le.mp hu)⟩)
    cases e
    · right
      refine Finset.mem_image.mpr ⟨_,aux (-a) (by simpa),?_⟩
      simp [step,signed]; ring
    · exact Or.inl (aux a ha)
  intro x
  obtain ⟨z,rfl⟩ := ZMod.intCast_surjective x
  have hw' : 0 < (w : ℤ) := by omega
  have hor := Int.emod_nonneg z hw'.ne'
  have hlt := Int.emod_lt_of_pos z hw'
  let u := z % (w : ℤ)
  obtain ⟨i,j,k,hij,hjk,e,f,h,hs⟩ := seed ⟨u.toNat,by unfold u; omega⟩
  let v := signed B i e + signed B j f + signed B k h
  have eq : v % (w : ℤ) = z % (w : ℤ) := hs.trans (Int.toNat_of_nonneg hor)
  let m := z / (w : ℤ) - v / (w : ℤ)
  have hm : v + w*m = z := by
    unfold m
    linear_combination Int.emod_add_mul_ediv z (w : ℤ) -
      Int.emod_add_mul_ediv v (w : ℤ) + eq
  obtain ⟨a,b,c,l,ha,hb,hc1,H⟩ := lift i j k hij hjk m
  refine ⟨_,mem i e a ha,_,mem j f b hb,_,mem k h c hc1,?_⟩
  rw [← Int.cast_add, ← Int.cast_add]
  apply (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ n).mpr
  refine ⟨-l,?_⟩
  have hn : (n : ℤ) = (w : ℤ)*(M : ℤ) := by unfold n; push_cast; rfl
  rw [hn]
  unfold v at hm
  linear_combination -hm - (w : ℤ)*H

theorem construct (w : ℕ) (hw : 0 < w) (B : I → ℤ) (seed : Cover w B) (t : ℕ) :
    Good (w*(360*t+1)^3) (14*(360*t+933120000001)) := by
  let q : ℤ := 360*(t : ℤ)+1
  have h := assemble w hw B seed ((360*t+1)^3) (radius t) (fun i => g i q) (by
    intro i j k hij hjk m
    push_cast
    exact liftThree i j k hij hjk q t m (by unfold q; omega) rfl)
  rwa [show (2*radius (t : ℤ)+1).toNat = 360*t+933120000001 by unfold radius; omega] at h

theorem evenFamily (t : ℕ) :
    Good (168*(360*t+1)^3) (14*(360*t+933120000001)) :=
  construct 168 (by decide) labels168 evenSeed t

theorem oddFamily (t : ℕ) :
    Good (171*(360*t+1)^3) (14*(360*t+933120000001)) :=
  construct 171 (by decide) labels171 oddSeed t

#print axioms evenFamily
#print axioms oddFamily
end Cubic
