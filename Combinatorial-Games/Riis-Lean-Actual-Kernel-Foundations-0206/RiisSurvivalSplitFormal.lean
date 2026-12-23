import Mathlib
import RiisKernelIdentityFormal
import RiisRenewalMonotonicFormal
/-! Actual finite Bernoulli hit-free block inequality underlying the source
    lower bound on the opponent kernel. -/
noncomputable section
open Finset Classical
open scoped BigOperators
namespace RiisSurvivalSplit
open RiisUnequal RiisKernelIdentity

def noHit (w : Bits) (n L : Nat) (s : Bits) : Prop :=
  ∀ k, k+n ≤ L → ¬atPos w n k s

theorem atPos_past (w : Bits) (n k : Nat) : past (atPos w n k) (k+n) := by
  intro s t h
  unfold atPos
  apply forall_congr'
  intro j
  apply forall_congr'
  intro hj
  rw [h (k+j) (by omega)]

theorem noHit_past (w : Bits) (n L : Nat) : past (noHit w n L) L := by
  intro s t h
  unfold noHit
  apply forall_congr'
  intro k
  apply forall_congr'
  intro hk
  apply not_congr
  exact atPos_past w n k s t (fun j hj=> h j (by omega))

theorem pr_not (p : Real) (m : Nat) (e : Event) :
    pr p m (fun s=>¬e s)=1-pr p m e := by
  have H := pr_union p m e (fun s=>¬e s) (fun s hs=> by simpa using hs)
  have he : (fun s=> e s ∨ ¬e s) = (fun _=> True) := by
    funext s
    exact propext (iff_true_intro (Classical.em _))
  rw [he,pr_true] at H
  linarith

theorem pr_or_le {p : Real} (hp : 0 ≤ p) (hq : p ≤ 1) (m : Nat) (a b : Event) :
    pr p m (fun s=> a s∨b s)≤ pr p m a+pr p m b := by
  have he : (fun s=> a s∨b s)=(fun s=> a s∨(b s∧¬a s)) := by
    funext s; apply propext; tauto
  rw [he,pr_union p m a (fun s=> b s∧¬a s) (by intro s hs H; exact H.2 hs)]
  apply add_le_add_left
  exact RiisRenewalMonotonic.pr_mono hp hq m _ _ (fun s H=> H.1)

theorem pr_exists_le {p : Real} (hp : 0 ≤ p) (hq : p ≤ 1) (m : Nat) (a : Nat→Event) (k : Nat) :
    pr p m (fun s=>∃i < k,a i s)≤∑ i∈range k,pr p m (a i) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have he : (fun s=>∃i < k+1,a i s)=(fun s=>(∃i < k,a i s)∨a k s) := by
      funext s
      apply propext
      constructor
      · rintro ⟨i,hi,ha⟩
        by_cases h : i=k
        · exact Or.inr (h ▸ ha)
        · exact Or.inl ⟨i,by omega,ha⟩
      · rintro (⟨i,hi,ha⟩|ha)
        · exact ⟨i,by omega,ha⟩
        · exact ⟨k,by omega,ha⟩
    rw [he,sum_range_succ]
    exact (pr_or_le hp hq m _ _).trans (add_le_add_right ih _)

theorem exists_first_iff (w : Bits) (n L : Nat) (s : Bits) :
    (∃ i, i+n ≤ L ∧ atPos w n i s) ↔ ∃ i, i+n ≤ L ∧ firstHit w n i s := by
  constructor
  · rintro ⟨i,hi,ha⟩
    let H : ∃ j,atPos w n j s := ⟨i,ha⟩
    let j := Nat.find H
    have hj : atPos w n j s := Nat.find_spec H
    have hji : j ≤ i := Nat.find_min' H ha
    refine ⟨j,by omega,⟨hj,?_⟩⟩
    intro k hk hhit
    have HH := Nat.find_min' H hhit
    omega
  · rintro ⟨i,hi,h⟩; exact ⟨i,hi,h.1⟩

theorem noHit_compl_first (w : Bits) (n L : Nat) (hn : n ≤ L) :
    noHit w n L = fun s=>¬∃ i < L+1-n,firstHit w n i s := by
  funext s
  apply propext
  unfold noHit
  have H := exists_first_iff w n L s
  constructor
  · intro h ⟨i,hi,hfirst⟩
    exact h i (by omega) hfirst.1
  · intro h i hi hhit
    obtain ⟨j,hj,hfirst⟩ := H.mp ⟨i,hi,hhit⟩
    exact h ⟨j,by omega,hfirst⟩

theorem pr_firstHit_extended (p : Real) (w : Bits) (n L i : Nat) (hi : i+n ≤ L) :
    pr p L (firstHit w n i)=mass p w n i := by
  rw [show L=i+n+(L-(i+n)) by omega,pr_past p _ _ (first_past w n i)]
  rfl

theorem pr_atPos_extended (p : Real) (w : Bits) (n L i : Nat) (hi : i+n ≤ L) :
    pr p L (atPos w n i)=coin p w n := by
  rw [show L=i+n+(L-(i+n)) by omega,pr_past p _ _ (atPos_past w n i),pr_atPos]

theorem cdf_full_sum {n : Nat} (A : Law n) (L : Nat) (hn : n ≤ L) :
    cdf (full A) L=∑ i∈range (L+1-n),A.mass i := by
  unfold cdf
  rw [show L+1=n+(L+1-n) by omega,sum_range_add,
    sum_eq_zero (fun i hi=> full_zero A i (mem_range.mp hi)),zero_add]
  simp_rw [full_shift]
  rw [show n+(L+1-n)-n=L+1-n by omega]

theorem pr_noHit {p : Real} (hp : 0 < p) (hq : p < 1) (w : Bits) (n L : Nat) :
    pr p L (noHit w n L)=tail (full (lawOf hp hq w n)) L := by
  by_cases hn : n ≤ L
  · rw [noHit_compl_first w n L hn,pr_not,
        pr_sum p L (firstHit w n) (by intro i j s hi hj; exact unique_first w n i j s hi hj)]
    have H (i : Nat) (hi : i∈range (L+1-n)) :
        pr p L (firstHit w n i)=mass p w n i := pr_firstHit_extended p w n L i
          (by have := mem_range.mp hi; omega)
    rw [sum_congr rfl H]
    unfold tail
    rw [cdf_full_sum (lawOf hp hq w n) L hn]
    rfl
  · have H : noHit w n L=(fun _=> True) := by
      funext s
      apply propext
      constructor
      · intro _; trivial
      · intro _ k hk; omega
    rw [H,pr_true]
    unfold tail cdf
    rw [sum_eq_zero (fun i hi=> full_zero _ i (by have := mem_range.mp hi; omega)),sub_zero]

theorem atPos_shift (w : Bits) (n i k : Nat) (s : Bits) :
    atPos w n i (fun j=> s (k+j)) ↔ atPos w n (k+i) s := by
  simp [atPos,add_assoc]

theorem survival_split {p : Real} (hp : 0 < p) (hq : p < 1) (w : Bits) (n i j : Nat) :
    let A := lawOf hp hq w n
    tail (full A) (i+j+1) ≥ tail (full A) i*tail (full A) j-(n:Real)*coin p w n := by
  dsimp only
  let L := i+j+1
  let a := noHit w n i
  let b := noHit w n j
  let both : Event := fun s=> a s ∧ b (fun k=> s (i+1+k))
  let crossing (d : Nat) : Event := fun s=>(i-d)+n ≤ L ∧ atPos w n (i-d) s
  let bad : Event := fun s=>∃d < n,crossing d s
  have Hpast : past a (i+1) := by
    intro s t he
    exact noHit_past w n i s t (fun k hk=> he k (by omega))
  have Hboth : pr p L both=pr p i a*pr p j b := by
    unfold L both
    rw [show i+j+1=i+1+j by omega,split_pr p (i+1) j a b Hpast,
      pr_past p 1 a (noHit_past w n i)]
  have Hinclude (s : Bits) : both s→noHit w n L s∨bad s := by
    intro H
    by_cases hh : noHit w n L s
    · exact Or.inl hh
    · right
      unfold noHit at hh
      push_neg at hh
      obtain ⟨k,hk,hhit⟩ := hh
      have hk1 : ¬k+n ≤ i := by
        intro h; exact H.1 k h hhit
      have hk2 : ¬i+1 ≤ k := by
        intro h
        let l := k-(i+1)
        have hl : l+n ≤ j := by dsimp [l,L] at *; omega
        apply H.2 l hl
        rw [atPos_shift]
        have he : i+1+l=k := by dsimp [l]; omega
        rwa [he]
      let d := i-k
      have hd : d < n := by dsimp [d]; omega
      refine ⟨d,hd,?_⟩
      have he : i-d=k := by dsimp [d]; omega
      simpa [crossing,he] using And.intro hk hhit
  have Hbad : pr p L bad ≤(n:Real)*coin p w n := by
    unfold bad
    refine (pr_exists_le hp.le hq.le L crossing n).trans ?_
    calc
      _ ≤ ∑ d∈range n,coin p w n := by
        apply sum_le_sum
        intro d hd
        by_cases he : (i-d)+n ≤ L
        · have HH : crossing d=atPos w n (i-d) := by funext s; apply propext; simp [crossing,he]
          rw [HH,pr_atPos_extended p w n L (i-d) he]
        · have HH : crossing d=(fun _=> False) := by funext s; apply propext; simp [crossing,he]
          rw [HH,pr_false]
          exact (pr_bound hp.le hq.le n (atPos w n 0)).1.trans_eq (pr_block p n w)
      _ = _ := by simp [nsmul_eq_mul]
  have HI := (RiisRenewalMonotonic.pr_mono hp.le hq.le L both _ Hinclude).trans
    (pr_or_le hp.le hq.le L (noHit w n L) bad)
  rw [Hboth] at HI
  dsimp [a,b] at HI
  rw [pr_noHit hp hq,pr_noHit hp hq,pr_noHit hp hq] at HI
  linarith

end RiisSurvivalSplit
#print axioms RiisSurvivalSplit.pr_noHit
#print axioms RiisSurvivalSplit.survival_split

