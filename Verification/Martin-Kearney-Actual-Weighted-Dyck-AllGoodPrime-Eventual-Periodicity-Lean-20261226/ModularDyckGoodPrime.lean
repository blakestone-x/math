import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Finset.Card
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.RingTheory.Int.Basic
import Mathlib.RingTheory.PrincipalIdealDomain
import Mathlib.Tactic

open scoped BigOperators
namespace ModularDyck

def step (H : ℕ → ℕ) (i : ℕ) : Prop :=
  H (i+1) = H i+1 ∨ H i = H (i+1)+1

instance (H : ℕ → ℕ) (i : ℕ) : Decidable (step H i) := by unfold step; infer_instance

def downWeight (H : ℕ → ℕ) (ell : ℕ → ℤ) (i : ℕ) : ℤ :=
  if H (i+1) < H i then ell (H i) else 1

theorem descends_through (N : ℕ) (H : ℕ → ℕ)
    (hstep : ∀ i < N, step H i) (hend : H N=0)
    (peak level : ℕ) (hpeak : peak ≤ N) (hlevel : 0 < level)
    (hh : level ≤ H peak) :
    ∃ i < N, H i=level ∧ H (i+1)+1=level := by
  have hex : ∃ j, peak ≤ j ∧ j ≤ N ∧ H j < level :=
    ⟨N,hpeak,le_rfl,by omega⟩
  let j := Nat.find hex
  have hj := Nat.find_spec hex
  change peak ≤ j ∧ j ≤ N ∧ H j < level at hj
  have hjp : peak < j := by
    by_contra h
    have : j = peak := by omega
    rw [this] at hj
    omega
  let i := j-1
  have hi : i+1=j := by dsimp [i]; omega
  have hiN : i < N := by omega
  have hpi : peak ≤ i := by dsimp [i]; omega
  have hnot : ¬(peak ≤ i ∧ i ≤ N ∧ H i < level) :=
    Nat.find_min hex (by omega : i < Nat.find hex)
  have hge : level ≤ H i := by omega
  have hss := hstep i hiN
  rw [step, hi] at hss
  refine ⟨i,hiN,by omega,?_⟩
  rw [hi]
  omega

theorem high_path_divisible (N : ℕ) (H : ℕ → ℕ) (ell : ℕ → ℤ)
    (p : ℤ) (h offset peak : ℕ) (hoff : 1 ≤ offset ∧ offset ≤ 2)
    (hstep : ∀ i < N, step H i) (hend : H N = 0)
    (hpeak : peak ≤ N) (hheight : 2*h ≤ H peak)
    (hdiv : ∀ t < h, p ∣ ell (2*t+offset)) :
    p^h ∣ ∏ i ∈ Finset.range N, downWeight H ell i := by
  classical
  have hex (t : ℕ) (ht : t < h) :
      ∃ i < N, H i=2*t+offset ∧ H (i+1)+1=2*t+offset :=
    descends_through N H hstep hend peak (2*t+offset) hpeak (by omega) (by omega)
  let f (t : ℕ) : ℕ := if ht : t<h then Classical.choose (hex t ht) else 0
  have hf (t : ℕ) (ht : t<h) :
      f t < N ∧ H (f t)=2*t+offset ∧ H (f t+1)+1=2*t+offset := by
    dsimp [f]
    rw [dif_pos ht]
    exact Classical.choose_spec (hex t ht)
  let S := (Finset.range h).image f
  have hcard : S.card=h := by
    dsimp [S]
    rw [Finset.card_image_of_injOn, Finset.card_range]
    intro x hx y hy hxy
    have hx' := hf x (Finset.mem_range.mp hx)
    have hy' := hf y (Finset.mem_range.mp hy)
    rw [hxy] at hx'
    omega
  have hsub : S ⊆ Finset.range N := by
    intro i hi
    obtain ⟨t,ht,rfl⟩ := Finset.mem_image.mp hi
    exact Finset.mem_range.mpr (hf t (Finset.mem_range.mp ht)).1
  have hd : ∀ i∈S, p ∣ downWeight H ell i := by
    intro i hi
    obtain ⟨t,ht,rfl⟩ := Finset.mem_image.mp hi
    have ht' := Finset.mem_range.mp ht
    have hhit := hf t ht'
    rw [downWeight, if_pos (by omega : H (f t+1) < H (f t)), hhit.2.1]
    exact hdiv t ht'
  have hprod := Finset.prod_dvd_prod_of_dvd (s:=S) (fun _ => p) (downWeight H ell) hd
  simp only [Finset.prod_const, hcard] at hprod
  exact dvd_trans hprod (Finset.prod_dvd_prod_of_subset S (Finset.range N) (downWeight H ell) hsub)

abbrev HeightPath (N : ℕ) := Fin (N+1) → Fin (N+1)

def heightAt {N : ℕ} (path : HeightPath N) (t : ℕ) : ℕ :=
  if ht : t ≤ N then (path ⟨t,by omega⟩).val else 0

def isDyck {N : ℕ} (H : HeightPath N) : Prop :=
  heightAt H 0 = 0 ∧ heightAt H N = 0 ∧ ∀ i : Fin N, step (heightAt H) i.val

def lowPath {N : ℕ} (h : ℕ) (H : HeightPath N) : Prop :=
  ∀ i : Fin (N+1), (H i).val < 2*h

noncomputable def dyckPaths (N : ℕ) : Finset (HeightPath N) := by
  classical
  exact Finset.univ.filter isDyck

def pathWeight {N : ℕ} (ell : ℕ → ℤ) (H : HeightPath N) : ℤ :=
  ∏ i ∈ Finset.range N, downWeight (heightAt H) ell i

noncomputable def fullCoefficient (N : ℕ) (ell : ℕ → ℤ) : ℤ :=
  ∑ H ∈ dyckPaths N, pathWeight ell H

noncomputable def truncatedCoefficient (N h : ℕ) (ell : ℕ → ℤ) : ℤ := by
  classical
  exact ∑ H ∈ (dyckPaths N).filter (lowPath h), pathWeight ell H

theorem truncation_divisibility (N h offset : ℕ) (ell : ℕ → ℤ) (p : ℤ)
    (hoff : 1 ≤ offset ∧ offset ≤ 2)
    (hdiv : ∀ t < h, p ∣ ell (2*t+offset)) :
    p^h ∣ fullCoefficient N ell - truncatedCoefficient N h ell := by
  classical
  have eqsum := Finset.sum_filter_add_sum_filter_not (dyckPaths N) (lowPath h) (pathWeight ell)
  have heq : fullCoefficient N ell - truncatedCoefficient N h ell =
      ∑ H ∈ (dyckPaths N).filter (fun H => ¬ lowPath h H), pathWeight ell H := by
    unfold fullCoefficient truncatedCoefficient
    linarith
  rw [heq]
  apply Finset.dvd_sum
  intro H hH
  have hmem := (Finset.mem_filter.mp hH).1
  have hDyck : isDyck H := by simpa [dyckPaths] using hmem
  have hnot : ¬lowPath h H := (Finset.mem_filter.mp hH).2
  obtain ⟨peak,hpeak⟩ : ∃ peak : Fin (N+1), 2*h ≤ (H peak).val := by
    simpa [lowPath, not_forall, not_lt] using hnot
  apply high_path_divisible N (heightAt H) ell p h offset peak.val hoff
  · intro i hi
    exact hDyck.2.2 ⟨i,hi⟩
  · exact hDyck.2.1
  · exact Nat.le_of_lt_succ peak.isLt
  · simpa [heightAt, Nat.le_of_lt_succ peak.isLt] using hpeak
  · exact hdiv

/-- Actual alternating Stokes numerator in the Martin–Kearney recurrence. -/
def sourceNumerator (A a C : ℤ) (i : ℕ) : ℤ :=
  if i % 2 = 1 then a+C+(((i-1)/2 : ℕ) : ℤ)*A
  else C+((i/2 : ℕ) : ℤ)*A

theorem source_even (A a C : ℤ) (t : ℕ) :
    sourceNumerator A a C (2*t+2) = C+((t+1 : ℕ) : ℤ)*A := by
  unfold sourceNumerator
  rw [if_neg (by omega), show (2*t+2)/2=t+1 by omega]

theorem source_odd (A a C : ℤ) (t : ℕ) :
    sourceNumerator A a C (2*t+1) = a+C+(t : ℤ)*A := by
  unfold sourceNumerator
  rw [if_pos (by omega), show (2*t+1-1)/2=t by omega]

theorem source_truncation (A a C p : ℤ) (k h : ℕ)
    (hA : p ∣ A) (hAC : p ∣ C ∨ p ∣ a+C) :
    p^h ∣ fullCoefficient (2*k) (sourceNumerator A a C) -
      truncatedCoefficient (2*k) h (sourceNumerator A a C) := by
  rcases hAC with hC | haC
  · apply truncation_divisibility (offset:=2) <;> norm_num
    intro t _
    rw [source_even]
    exact dvd_add hC (dvd_mul_of_dvd_right hA _)
  · apply truncation_divisibility (offset:=1) <;> norm_num
    intro t _
    rw [source_odd]
    exact dvd_add haC (dvd_mul_of_dvd_right hA _)

end ModularDyck


namespace FiniteWalkTransfer

variable {V R : Type*} [Fintype V] [DecidableEq V] [CommSemiring R]

def pathProduct (M : Matrix V V R) {N : ℕ} (H : Fin (N+1) → V) : R :=
  ∏ i : Fin N, M (H i.castSucc) (H i.succ)

noncomputable def walkSum (M : Matrix V V R) (N : ℕ) (a b : V) : R := by
  classical
  exact ∑ H : Fin (N+1) → V, if H 0 = a ∧ H (Fin.last N) = b then pathProduct M H else 0

omit [Fintype V] [DecidableEq V] in
theorem product_cons (M : Matrix V V R) (N : ℕ) (x : V) (H : Fin (N+1) → V) :
    pathProduct M (Fin.cons x H) = M x (H 0) * pathProduct M H := by
  simp only [pathProduct, Fin.prod_univ_succ]
  simp

theorem walkSum_succ (M : Matrix V V R) (N : ℕ) (a b : V) :
    walkSum M (N+1) a b = ∑ c, M a c * walkSum M N c b := by
  classical
  unfold walkSum
  let e := Fin.consEquiv (fun _ : Fin (N+2) => V)
  rw [← e.sum_comp]
  rw [Fintype.sum_prod_type]
  simp [e, Fin.consEquiv_apply, ← Fin.succ_last]
  change (∑ x : V, ∑ H : Fin (N+1) → V, if x = a ∧ H (Fin.last N)=b then
    pathProduct M (Fin.cons x H) else 0) = _
  simp_rw [product_cons]
  rw [Finset.sum_comm]
  simp_rw [ite_and]
  simp only [Finset.sum_ite_eq', Finset.mem_univ, if_true]
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro H _
  simp [mul_ite]

theorem walkSum_zero (M : Matrix V V R) (a b : V) :
    walkSum M 0 a b = if a=b then 1 else 0 := by
  classical
  unfold walkSum
  let e := Fin.consEquiv (fun _ : Fin 1 => V)
  rw [← e.sum_comp, Fintype.sum_prod_type]
  simp [e, Fin.consEquiv_apply, pathProduct, Fin.last, ite_and]

theorem walkSum_pow (M : Matrix V V R) (N : ℕ) (a b : V) :
    walkSum M N a b = (M^N) a b := by
  induction N generalizing a b with
  | zero => simp [walkSum_zero, Matrix.one_apply]
  | succ N ih => rw [walkSum_succ, pow_succ', Matrix.mul_apply]; simp_rw [ih]

end FiniteWalkTransfer


namespace ModularDyck
open FiniteWalkTransfer

def cutoffMatrix (K : ℕ) (ell : ℕ → ℤ) : Matrix (Fin K) (Fin K) ℤ :=
  fun i j => if j.val = i.val+1 then 1 else if i.val=j.val+1 then ell i.val else 0

noncomputable def lowEquiv (N h : ℕ) (hKN : 2*h ≤ N+1) :
    (Fin (N+1) → Fin (2*h)) ≃ {H : HeightPath N // lowPath h H} where
  toFun H := ⟨fun i => Fin.castLE hKN (H i), fun i => (H i).isLt⟩
  invFun H := fun i => ⟨(H.val i).val, H.property i⟩
  left_inv := by intro H; funext i; apply Fin.ext; rfl
  right_inv := by intro H; apply Subtype.ext; funext i; apply Fin.ext; rfl

theorem castPath_product (N h : ℕ) (hKN : 2*h ≤ N+1) (ell : ℕ → ℤ)
    (H : Fin (N+1) → Fin (2*h)) :
    pathProduct (cutoffMatrix (2*h) ell) H =
      if (∀ i : Fin N, step (heightAt ((lowEquiv N h hKN) H).val) i.val)
      then pathWeight ell ((lowEquiv N h hKN) H).val else 0 := by
  classical
  let orig := ((lowEquiv N h hKN) H).val
  by_cases hs : ∀ i : Fin N, step (heightAt orig) i.val
  · rw [if_pos hs]
    unfold pathProduct pathWeight
    rw [← Fin.prod_univ_eq_prod_range]
    apply Finset.prod_congr rfl
    intro i _
    have hstep := hs i
    have hi : i.val ≤ N := by omega
    have hi1 : i.val+1 ≤ N := by omega
    simp only [step, heightAt, dif_pos hi, dif_pos hi1, orig, lowEquiv] at hstep
    change (H i.succ).val = (H i.castSucc).val+1 ∨ (H i.castSucc).val = (H i.succ).val+1 at hstep
    simp only [cutoffMatrix, downWeight, heightAt, dif_pos hi, dif_pos hi1,
      lowEquiv]
    change (if (H i.succ).val = (H i.castSucc).val+1 then 1 else if (H i.castSucc).val = (H i.succ).val+1 then ell (H i.castSucc).val else 0) = (if (H i.succ).val < (H i.castSucc).val then ell (H i.castSucc).val else 1)
    rcases hstep with up | down
    · rw [if_pos up, if_neg (by omega)]
    · rw [if_neg (by omega), if_pos down, if_pos (by omega)]
  · rw [if_neg hs]
    obtain ⟨i,hi⟩ := not_forall.mp hs
    unfold pathProduct
    apply Finset.prod_eq_zero (Finset.mem_univ i)
    have h0 : i.val ≤ N := by omega
    have h1 : i.val+1 ≤ N := by omega
    simp only [step, heightAt, dif_pos h0, dif_pos h1, orig, lowEquiv, not_or] at hi
    change ¬ (H i.succ).val = (H i.castSucc).val+1 ∧ ¬ (H i.castSucc).val = (H i.succ).val+1 at hi
    simp [cutoffMatrix, hi.1, hi.2]

theorem truncated_eq_matrix (N h : ℕ) (hh : 0<h) (hKN : 2*h ≤ N+1)
    (ell : ℕ → ℤ) :
    truncatedCoefficient N h ell =
      ((cutoffMatrix (2*h) ell)^N) ⟨0,by omega⟩ ⟨0,by omega⟩ := by
  classical
  let zero : Fin (2*h) := ⟨0,by omega⟩
  rw [← walkSum_pow]
  unfold truncatedCoefficient dyckPaths
  have hFilter : ((Finset.univ.filter (@isDyck N)).filter (lowPath h)) =
      ((Finset.univ.filter (lowPath h)).filter (@isDyck N)) := by
    ext H; simp [and_comm]
  rw [hFilter, Finset.sum_filter]
  rw [← Finset.sum_subtype_eq_sum_filter, Finset.subtype_univ]
  rw [← (lowEquiv N h hKN).sum_comp]
  unfold walkSum
  apply Finset.sum_congr rfl
  intro H _
  rw [castPath_product N h hKN ell H]
  simp only [isDyck, heightAt, lowEquiv, dif_pos (Nat.zero_le N), dif_pos (le_rfl : N ≤ N),
    ]
  change (if (H 0).val=0 ∧ (H (Fin.last N)).val=0 ∧ _ then _ else _) = _
  have eq0 : (H 0).val=0 ↔ H 0=zero := by constructor <;> intro h0; exact Fin.ext h0; exact congrArg Fin.val h0
  have eqN : (H (Fin.last N)).val=0 ↔ H (Fin.last N)=zero := by constructor <;> intro h0; exact Fin.ext h0; exact congrArg Fin.val h0
  simp only [eq0, eqN, ite_and, zero]

end ModularDyck

namespace ModularDyck

theorem finiteMonoidPowersPeriodic {M : Type*} [Monoid M] [Finite M] (x : M) :
    ∃ L T : ℕ, 0 < T ∧ ∀ k ≥ L, x^(k+T)=x^k := by
  obtain ⟨i,j,hij,heq⟩ := Finite.exists_ne_map_eq_of_infinite (α:=ℕ) (x ^ ·)
  have hh : ∃ a b : ℕ, a < b ∧ x^a=x^b := by
    rcases lt_or_gt_of_ne hij with h | h
    · exact ⟨i,j,h,heq⟩
    · exact ⟨j,i,h,heq.symm⟩
  obtain ⟨a,b,hab,hpower⟩ := hh
  refine ⟨a,b-a,by omega,?_⟩
  intro k hk
  calc
    x^(k+(b-a)) = x^(b+(k-a)) := by congr 1; omega
    _ = x^b*x^(k-a) := pow_add _ _ _
    _ = x^a*x^(k-a) := by rw [hpower]
    _ = x^k := by rw [←pow_add,show a+(k-a)=k by omega]

theorem source_dyck_eventual_periodicity (A a C : ℤ) (p h : ℕ)
    (hp : 0<p) (hh : 0<h) (hA : (p:ℤ) ∣ A)
    (hAC : (p:ℤ) ∣ C ∨ (p:ℤ) ∣ a+C) :
    ∃ L T : ℕ, 0<T ∧ ∀ k ≥ L,
      (fullCoefficient (2*(k+T)) (sourceNumerator A a C) : ZMod (p^h)) =
      (fullCoefficient (2*k) (sourceNumerator A a C) : ZMod (p^h)) := by
  classical
  letI : NeZero (p^h) := ⟨pow_ne_zero _ (by omega)⟩
  let z : Fin (2*h) := ⟨0,by omega⟩
  let M := cutoffMatrix (2*h) (sourceNumerator A a C)
  let f := (Int.castRingHom (ZMod (p^h))).mapMatrix (m:=Fin (2*h))
  let W := f M
  have hc (k : ℕ) (hk : h ≤ k) :
      (fullCoefficient (2*k) (sourceNumerator A a C) : ZMod (p^h)) =
      ((W^2)^k) z z := by
    have hd := source_truncation A a C (p:ℤ) k h hA hAC
    have hd' : (↑(p^h) : ℤ) ∣ fullCoefficient (2*k) (sourceNumerator A a C) -
      truncatedCoefficient (2*k) h (sourceNumerator A a C) := by exact_mod_cast hd
    have hcast := (ZMod.intCast_eq_intCast_iff_dvd_sub
      (truncatedCoefficient (2*k) h (sourceNumerator A a C))
      (fullCoefficient (2*k) (sourceNumerator A a C)) (p^h)).mpr hd'
    rw [← hcast, truncated_eq_matrix (2*k) h hh (by omega)]
    have he := congrArg (fun V : Matrix (Fin (2*h)) (Fin (2*h)) (ZMod (p^h)) => V z z)
      (map_pow f M (2*k))
    simpa [f, W, M, z, RingHom.mapMatrix_apply, pow_mul] using he
  obtain ⟨L,T,hT,hper⟩ := finiteMonoidPowersPeriodic (W^2)
  refine ⟨max L h,T,hT,?_⟩
  intro k hk
  rw [hc (k+T) (by omega), hc k (by omega), hper k (by omega)]

end ModularDyck

namespace ModularDyck

theorem cutoff_zero_truncation (N h level : ℕ) (ell : ℕ → ℤ) (q : ℤ)
    (hlev : 0 < level) (hle : level ≤ 2*h) (hz : q ∣ ell level) :
    q ∣ fullCoefficient N ell - truncatedCoefficient N h ell := by
  classical
  have eqsum := Finset.sum_filter_add_sum_filter_not (dyckPaths N) (lowPath h) (pathWeight ell)
  have heq : fullCoefficient N ell - truncatedCoefficient N h ell =
      ∑ H ∈ (dyckPaths N).filter (fun H => ¬ lowPath h H), pathWeight ell H := by
    unfold fullCoefficient truncatedCoefficient
    linarith
  rw [heq]
  apply Finset.dvd_sum
  intro H hH
  have hmem := (Finset.mem_filter.mp hH).1
  have hDyck : isDyck H := by simpa [dyckPaths] using hmem
  have hnot : ¬lowPath h H := (Finset.mem_filter.mp hH).2
  obtain ⟨peak,hpeak⟩ : ∃ peak : Fin (N+1), 2*h ≤ (H peak).val := by
    simpa [lowPath, not_forall, not_lt] using hnot
  have hh : level ≤ heightAt H peak.val := by
    have ht : peak.val ≤ N := Nat.le_of_lt_succ peak.isLt
    simp only [heightAt, dif_pos ht]
    exact le_trans hle hpeak
  obtain ⟨i,hi,hD,hDown⟩ := descends_through N (heightAt H)
    (fun j hj => hDyck.2.2 ⟨j,hj⟩) hDyck.2.1 peak.val level
    (Nat.le_of_lt_succ peak.isLt) hlev hh
  unfold pathWeight
  have hs : ({i} : Finset ℕ) ⊆ Finset.range N :=
    Finset.singleton_subset_iff.mpr (Finset.mem_range.mpr hi)
  have hd : q ∣ ∏ j ∈ ({i} : Finset ℕ), downWeight (heightAt H) ell j := by
    simp only [Finset.prod_singleton, downWeight]
    rw [if_pos (by omega : heightAt H (i+1) < heightAt H i), hD]
    exact hz
  exact dvd_trans hd (Finset.prod_dvd_prod_of_subset _ _ _ hs)

theorem eventual_periodicity_of_truncation (ell : ℕ → ℤ) (q h : ℕ)
    (hq : 0<q) (hh : 0<h)
    (htrunc : ∀ k, (q:ℤ) ∣ fullCoefficient (2*k) ell -
      truncatedCoefficient (2*k) h ell) :
    ∃ L T : ℕ, 0<T ∧ ∀ k ≥ L,
      (fullCoefficient (2*(k+T)) ell : ZMod q) =
      (fullCoefficient (2*k) ell : ZMod q) := by
  classical
  letI : NeZero q := ⟨by omega⟩
  let z : Fin (2*h) := ⟨0,by omega⟩
  let M := cutoffMatrix (2*h) ell
  let f := (Int.castRingHom (ZMod q)).mapMatrix (m:=Fin (2*h))
  let W := f M
  have hc (k : ℕ) (hk : h ≤ k) :
      (fullCoefficient (2*k) ell : ZMod q) = ((W^2)^k) z z := by
    have hcast := (ZMod.intCast_eq_intCast_iff_dvd_sub
      (truncatedCoefficient (2*k) h ell) (fullCoefficient (2*k) ell) q).mpr (htrunc k)
    rw [← hcast, truncated_eq_matrix (2*k) h hh (by omega)]
    have he := congrArg (fun V : Matrix (Fin (2*h)) (Fin (2*h)) (ZMod q) => V z z)
      (map_pow f M (2*k))
    simpa [f, W, M, z, RingHom.mapMatrix_apply, pow_mul] using he
  obtain ⟨L,T,hT,hper⟩ := finiteMonoidPowersPeriodic (W^2)
  refine ⟨max L h,T,hT,?_⟩
  intro k hk
  rw [hc (k+T) (by omega), hc k (by omega), hper k (by omega)]

theorem zero_numerator_eventual_periodicity (ell : ℕ → ℤ) (q level : ℕ)
    (hq : 0<q) (hlev : 0<level) (hz : (q:ℤ) ∣ ell level) :
    ∃ L T : ℕ, 0<T ∧ ∀ k ≥ L,
      (fullCoefficient (2*(k+T)) ell : ZMod q) =
      (fullCoefficient (2*k) ell : ZMod q) := by
  apply eventual_periodicity_of_truncation ell q level hq hlev
  intro k
  apply cutoff_zero_truncation (level:=level) <;> omega

theorem coprime_zero_odd (A a C : ℤ) (q : ℕ) (hq : 0<q)
    (hcop : IsCoprime A (q:ℤ)) :
    ∃ j : ℕ, (q:ℤ) ∣ sourceNumerator A a C (2*j+1) := by
  obtain ⟨x,y,hxy⟩ := hcop
  let j0 : ℤ := -(a+C)*x
  let j : ℕ := (j0 % (q:ℤ)).toNat
  have hqz : (q:ℤ) ≠ 0 := by exact_mod_cast (by omega : q ≠ 0)
  have hj : (j:ℤ) = j0 % (q:ℤ) := Int.toNat_of_nonneg (Int.emod_nonneg _ hqz)
  refine ⟨j,?_⟩
  rw [source_odd, hj]
  refine ⟨(a+C)*y-(j0/(q:ℤ))*A,?_⟩
  have hrem := Int.emod_add_mul_ediv j0 (q:ℤ)
  dsimp [j0] at hrem ⊢
  linear_combination -(a+C)*hxy + A*hrem

theorem source_dyck_periodicity_good_prime (A a C : ℤ) (p h : ℕ)
    (hp : Nat.Prime p) (hh : 0<h)
    (hgood : ¬(p:ℤ) ∣ A ∨ (p:ℤ) ∣ C*(a+C)) :
    ∃ L T : ℕ, 0<T ∧ ∀ k ≥ L,
      (fullCoefficient (2*(k+T)) (sourceNumerator A a C) : ZMod (p^h)) =
      (fullCoefficient (2*k) (sourceNumerator A a C) : ZMod (p^h)) := by
  have hpz : Prime (p:ℤ) := Int.prime_iff_natAbs_prime.mpr (by simpa using hp)
  by_cases hA : (p:ℤ) ∣ A
  · have hAC : (p:ℤ) ∣ C*(a+C) := hgood.resolve_left (not_not_intro hA)
    exact source_dyck_eventual_periodicity A a C p h hp.pos hh hA (hpz.dvd_mul.mp hAC)
  · have hc : IsCoprime (p:ℤ) A := (hpz.coprime_iff_not_dvd).mpr hA
    have hc' : IsCoprime A (↑(p^h):ℤ) := by
      simpa using hc.symm.pow_right (n:=h)
    obtain ⟨j,hj⟩ := coprime_zero_odd A a C (p^h) (pow_pos hp.pos _) hc'
    exact zero_numerator_eventual_periodicity (sourceNumerator A a C) (p^h) (2*j+1)
      (pow_pos hp.pos _) (by omega) hj

end ModularDyck

#print axioms ModularDyck.descends_through
#print axioms ModularDyck.high_path_divisible
#print axioms ModularDyck.truncation_divisibility
#print axioms ModularDyck.source_even
#print axioms ModularDyck.source_odd
#print axioms ModularDyck.source_truncation
#print axioms FiniteWalkTransfer.product_cons
#print axioms FiniteWalkTransfer.walkSum_succ
#print axioms FiniteWalkTransfer.walkSum_zero
#print axioms FiniteWalkTransfer.walkSum_pow
#print axioms ModularDyck.castPath_product
#print axioms ModularDyck.truncated_eq_matrix
#print axioms ModularDyck.finiteMonoidPowersPeriodic
#print axioms ModularDyck.source_dyck_eventual_periodicity
#print axioms ModularDyck.cutoff_zero_truncation
#print axioms ModularDyck.eventual_periodicity_of_truncation
#print axioms ModularDyck.zero_numerator_eventual_periodicity
#print axioms ModularDyck.coprime_zero_odd
#print axioms ModularDyck.source_dyck_periodicity_good_prime
