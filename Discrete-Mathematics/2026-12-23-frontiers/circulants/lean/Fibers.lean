import Pairs
import Assemble
/-! Multiplying the horizontal modulus by 130. The first ordinary
fiber lies over 65. Its first digit has center −1/2, so negation costs
no second copy of the fiber. -/
namespace Lewis
open Finset
set_option maxHeartbeats 180000
noncomputable section

irreducible_def N (p : J → ℕ) := 130 * ∏ j, (p j - 1)
abbrev Plane (p : J → ℕ) := ZMod (N p) × V p

def project (p : J → ℕ) : Plane p →+ ZMod 130 :=
  (ZMod.castHom (show 130 ∣ N p by rw [N]; exact dvd_mul_right _ _) (ZMod 130)).toAddMonoidHom.comp
    (AddMonoidHom.fst _ _)

theorem read (p : J → ℕ) (z : Plane p) (l : ℤ) (hz : project p z = l) :
    ∃ m : ℤ, z.1 = ((l+130*m : ℤ) : ZMod (N p)) := by
  obtain ⟨a,ha⟩ := ZMod.intCast_surjective z.1
  change ZMod.castHom (show 130 ∣ N p by rw [N]; exact dvd_mul_right _ _) (ZMod 130) z.1 = _ at hz
  rw [← ha,map_intCast] at hz
  obtain ⟨m,hm⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mp hz.symm
  norm_num at hm
  exact ⟨m, by rw [← ha,show l+130*m = a by omega]⟩

theorem write (p : J → ℕ) (pos : ∀ j, 0 < p j) (l m t : ℤ)
    (h : R (base p) ∣ m - t) :
    ((l+130*t : ℤ) : ZMod (N p)) = ((l+130*m : ℤ) : ZMod (N p)) := by
  apply (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).mpr
  have hn : (N p : ℤ) = 130*R (base p) := by
    rw [N]; unfold R base
    push_cast
    congr 1
    refine prod_congr rfl ?_
    intro j _
    rw [Nat.cast_sub (pos j),Nat.cast_one]
  rw [hn, show l+130*m-(l+130*t) = 130*(m-t) by ring]
  exact mul_dvd_mul_left _ h

def shift (i : I) (j : J) : ℤ := if i = 0 ∧ j = 0 then 1 else 0
def box (H : ℤ) (i : I) (j : J) := Icc (-H-shift i j) H
def point (p : J → ℕ) (i : I) (y : J → ℤ) : Plane p :=
  (↑(label i + 130*hor (base p) y), high p i y)
def ordinarySet (p : J → ℕ) (H : ℤ) (i : I) : Finset (Plane p) :=
  (Fintype.piFinset (box H i)).image (point p i)
def specialPoint (p : J → ℕ) (a : W p) : Plane p :=
  (↑((1:ℤ) + 130*hor (base p) (fun j => (a j).1)),fun j => (a j).2)
def specialSet (p : J → ℕ) (S : ArrayS p) : Finset (Plane p) :=
  (Fintype.piFinset S).image (specialPoint p)

theorem inY (p : J → ℕ) (H : ℤ) (i : I) (y : J → ℤ) (h : ∀ j, |y j| ≤ H) :
    point p i y ∈ ordinarySet p H i := by
  apply mem_image_of_mem
  refine Fintype.mem_piFinset.mpr ?_
  intro j
  have := abs_le.mp (h j)
  apply mem_Icc.mpr
  unfold shift; split <;> omega

theorem inB (p : J → ℕ) (S : ArrayS p) (a : W p) (h : ∀ j, a j ∈ S j) :
    specialPoint p a ∈ specialSet p S :=
  mem_image_of_mem _ (Fintype.mem_piFinset.mpr h)

def center (p : J → ℕ) (i : I) : Plane p :=
  (↑(2*label i - 130*(if i=0 then 1 else 0) : ℤ),0)

theorem reflection (p : J → ℕ) (H : ℤ) (i : I) :
    ∀ a ∈ ordinarySet p H i, center p i - a ∈ ordinarySet p H i := by
  intro a h
  obtain ⟨y,hy,rfl⟩ := mem_image.mp h
  let u := fun j => -shift i j - y j
  have b : u ∈ Fintype.piFinset (box H i) := by
    apply Fintype.mem_piFinset.mpr
    intro j
    have hj := mem_Icc.mp (Fintype.mem_piFinset.mp hy j)
    apply mem_Icc.mpr
    unfold u
    omega
  refine mem_image.mpr ⟨u,b,?_⟩
  have hshift : hor (base p) (shift i) = if i = 0 then 1 else 0 := by
    by_cases hi : i = 0
    · simp [hor,shift,hi,mul_ite,place]
    · simp [hor,shift,hi]
  have hu : hor (base p) u = -hor (base p) (shift i) - hor (base p) y := by
    simp only [hor,u,mul_sub,mul_neg,sum_sub_distrib,sum_neg_distrib]
  apply Prod.ext
  · simp only [point,center,Prod.fst_sub,hu,hshift,← Int.cast_sub]
    congr 1
    ring
  · funext j
    have hw : node i (prev j)*shift i (prev j) = 0 := by
      unfold shift
      split
      · rename_i he
        rw [he.1,he.2]
        decide
      · ring
    simp only [point,center,Prod.snd_sub,Pi.sub_apply,Pi.zero_apply,high,u,mul_sub,mul_neg,hw]
    simp

theorem centerProject (p : J → ℕ) (i : I) :
    project p (center p i) = 2*(label i : ZMod 130) := by
  change ZMod.castHom (show 130 ∣ N p by rw [N]; exact dvd_mul_right _ _) (ZMod 130) ((↑(2*label i - 130*(if i=0 then 1 else 0) : ℤ)) : ZMod (N p)) = _
  rw [map_intCast]
  push_cast
  rw [show (130 : ZMod 130) = 0 by decide]
  ring

theorem inverseClosed (p : J → ℕ) (H : ℤ) (i : I) (h : i = 0 ∨ i = 1) :
    ∀ y ∈ ordinarySet p H i, -y ∈ ordinarySet p H i := by
  have h0 : center p i = 0 := by
    rcases h with rfl|rfl <;> simp [center,label_zero,label_one]
  simpa only [h0,zero_sub] using reflection p H i
