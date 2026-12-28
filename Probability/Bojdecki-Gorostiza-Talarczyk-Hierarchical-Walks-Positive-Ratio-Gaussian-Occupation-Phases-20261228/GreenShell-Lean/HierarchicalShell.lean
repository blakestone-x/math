import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic
namespace HierarchicalShell
open Finset
noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p

variable {A : Type*} [AddCommGroup A] {d : ℕ}

def radius (x : Fin d→A) : ℕ :=
  (univ.filter (fun i=>x i≠0)).sup (fun i=>i.val+1)

theorem radius_le_iff (x : Fin d→A) (k : ℕ) :
    radius x≤k ↔ ∀ i : Fin d,k ≤ i.val→x i=0 := by
  unfold radius
  rw [Finset.sup_le_iff]
  constructor
  · intro h i hi
    by_contra hne
    have hh:=h i (mem_filter.mpr ⟨mem_univ _,hne⟩)
    omega
  · intro h i hi
    have hne := (mem_filter.mp hi).2
    by_contra hbad
    have hh : k ≤ i.val := by omega
    exact hne (h i hh)

theorem radius_le_dim (x : Fin d→A) : radius x≤d :=
  (radius_le_iff x d).mpr (fun i hi=>False.elim ((Nat.not_le_of_lt i.isLt) hi))

theorem radius_zero : radius (0:Fin d→A)=0 := by
  unfold radius
  simp

theorem radius_neg (x : Fin d→A) : radius (-x)=radius x := by
  unfold radius
  simp

theorem radius_sub_le (x y : Fin d→A) :
    radius (x-y)≤max (radius x) (radius y) := by
  rw [radius_le_iff]
  intro i hi
  have hx: x i=0 := (radius_le_iff x _).mp le_rfl i ((le_max_left _ _).trans hi)
  have hy: y i=0 := (radius_le_iff y _).mp le_rfl i ((le_max_right _ _).trans hi)
  simp [hx,hy]

theorem radius_sub_eq_left (x y : Fin d→A) (h : radius y < radius x) :
    radius (x-y)=radius x := by
  have hu:=radius_sub_le x y
  rw [max_eq_left h.le] at hu
  have hh := radius_sub_le (x-y) (-y)
  rw [sub_neg_eq_add,sub_add_cancel,radius_neg] at hh
  omega

theorem radius_sub_eq_right (x y : Fin d→A) (h : radius x < radius y) :
    radius (x-y)=radius y := by
  have hh:=radius_sub_eq_left y x h
  rwa [←radius_neg (y-x),neg_sub] at hh

theorem radius_eq_zero_iff (x : Fin d→A) : radius x=0 ↔ x=0 := by
  constructor
  · intro hx
    funext i
    exact (radius_le_iff x 0).mp hx.le i (Nat.zero_le _)
  · rintro rfl
    exact radius_zero

section Counts
variable [Fintype A]

def ball (d k : ℕ) : Finset (Fin d→A) := univ.filter (fun x=>radius x≤k)
def shell (d k : ℕ) : Finset (Fin d→A) := univ.filter (fun x=>radius x=k)

theorem mem_ball (k : ℕ) (x : Fin d→A) : x∈ball d k ↔ radius x≤k := by simp [ball]
theorem mem_shell (k : ℕ) (x : Fin d→A) : x∈shell d k ↔ radius x=k := by simp [shell]

def prefixEquiv {k : ℕ} (hk:k ≤ d) :
    (Fin k→A) ≃ (↑(ball (A:=A) d k)) where
  toFun f := ⟨fun i:Fin d=>if hi:i.val < k then f ⟨i.val,hi⟩ else 0,by
    rw [mem_ball,radius_le_iff]
    intro i hi
    simp [dif_neg (Nat.not_lt_of_ge hi)]⟩
  invFun x i := x.val ⟨i.val,i.isLt.trans_le hk⟩
  left_inv f := by funext i; simp [i.isLt]
  right_inv x := by
    apply Subtype.ext
    funext i
    by_cases hi:i.val < k
    · simp [hi]
    · simp [hi]
      exact ((radius_le_iff x.val k).mp ((mem_ball k x.val).mp x.property) i (Nat.le_of_not_gt hi)).symm

theorem card_ball {k : ℕ} (hk:k ≤ d) :
    (ball (A:=A) d k).card=Fintype.card A^k := by
  have h:=Fintype.card_congr (prefixEquiv (A:=A) (d:=d) hk)
  simpa [Fintype.card_fun] using h.symm

theorem shell_eq_sdiff {k : ℕ} (hk:0 < k) :
    shell (A:=A) d k=ball d k\ball d (k-1) := by
  ext x
  simp [shell,ball]
  omega

theorem card_shell {k : ℕ} (hk:0 < k) (hkd:k ≤ d) :
    (shell (A:=A) d k).card=Fintype.card A^k-Fintype.card A^(k-1) := by
  have hsub : ball (A:=A) d (k-1) ⊆ ball d k := by
    intro x hx
    exact (mem_ball k x).mpr (by have := (mem_ball (k-1) x).mp hx; omega)
  rw [shell_eq_sdiff hk,Finset.card_sdiff,Finset.inter_eq_left.mpr hsub,card_ball hkd,card_ball (by omega : k-1 ≤ d)]

def radialSum (S : Finset (Fin d→A)) (f : ℕ→ℝ) : ℝ :=
    ∑ y∈S,f (radius y)

def convolution (f g : ℕ→ℝ) (x : Fin d→A) : ℝ :=
    ∑ y,f (radius (x-y))*g (radius y)

omit [Fintype A] in
theorem sub_translation_injective (x : Fin d→A) :
    Function.Injective (fun y:Fin d→A=>x-y) := by
  intro u v h
  exact (sub_right_inj).mp h

theorem equishell_translate_subset (x : Fin d→A) :
    (shell d (radius x)).image (fun y=>x-y) ⊆ ball d (radius x) := by
  intro z hz
  obtain ⟨y,hy,rfl⟩:=Finset.mem_image.mp hz
  refine (mem_ball _ _).mpr ?_
  have h := radius_sub_le x y
  rw [(mem_shell _ _).mp hy,max_self] at h
  exact h

theorem equishell_sum_bound (x : Fin d→A) (f : ℕ→ℝ) (hf : ∀ i,0≤f i) :
    (∑ y∈shell d (radius x),f (radius (x-y))) ≤ radialSum (ball (A:=A) d (radius x)) f := by
  calc
    _ = ∑ z∈(shell d (radius x)).image (fun y=>x-y),f (radius z) := by
      rw [Finset.sum_image]
      intro a _ b _ he
      exact sub_translation_injective x he
    _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (equishell_translate_subset x) (fun i _ _=>hf _)

theorem radial_convolution_split (f g : ℕ→ℝ) (x : Fin d→A) :
    convolution f g x =
      f (radius x)*radialSum (univ.filter (fun y:Fin d→A=>radius y < radius x)) g+
      g (radius x)*(∑ y∈shell d (radius x),f (radius (x-y)))+
      radialSum (univ.filter (fun y:Fin d→A=>radius x < radius y)) (fun k=>f k*g k) := by
  unfold convolution radialSum shell
  rw [Finset.mul_sum,Finset.mul_sum,Finset.sum_filter,Finset.sum_filter,Finset.sum_filter,
    ←Finset.sum_add_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro y _
  rcases lt_trichotomy (radius y) (radius x) with h|h|h
  · rw [radius_sub_eq_left x y h]
    simp [h,h.ne,h.not_gt]
  · rw [h]
    simp [mul_comm]
  · rw [radius_sub_eq_right x y h]
    simp [h,h.ne.symm,h.not_gt]

theorem radial_convolution_bound (f g : ℕ→ℝ) (hf : ∀ i,0≤f i) (hg : ∀ i,0≤g i)
    (x : Fin d→A) :
    convolution f g x ≤
      f (radius x)*radialSum (univ.filter (fun y:Fin d→A=>radius y < radius x)) g+
      g (radius x)*radialSum (ball (A:=A) d (radius x)) f+
      radialSum (univ.filter (fun y:Fin d→A=>radius x < radius y)) (fun k=>f k*g k) := by
  rw [radial_convolution_split]
  have hh:=mul_le_mul_of_nonneg_left (equishell_sum_bound x f hf) (hg (radius x))
  linarith

theorem radial_power_green_bound (g : ℕ→ℝ) (p : ℝ) (hg : ∀ i,0≤g i)
    (x : Fin d→A) :
    convolution g (fun i=>g i^p) x ≤
      g (radius x)*radialSum (univ.filter (fun y:Fin d→A=>radius y < radius x)) (fun i=>g i^p)+
      g (radius x)^p*radialSum (ball (A:=A) d (radius x)) g+
      radialSum (univ.filter (fun y:Fin d→A=>radius x < radius y)) (fun k=>g k*g k^p) :=
  radial_convolution_bound g _ hg (fun i=>Real.rpow_nonneg (hg i) _) x

theorem radialSum_shell (f : ℕ→ℝ) (k : ℕ) :
    radialSum (shell (A:=A) d k) f=((shell (A:=A) d k).card:ℝ)*f k := by
  unfold radialSum
  calc
    _ = ∑ y∈shell (A:=A) d k,f k := by
      apply Finset.sum_congr rfl
      intro y hy
      rw [(mem_shell k y).mp hy]
    _ = _ := by simp [nsmul_eq_mul]

theorem radialSum_ball_zero (f : ℕ→ℝ) :
    radialSum (ball (A:=A) d 0) f=f 0 := by
  unfold radialSum
  calc
    _ = ∑ y∈ball (A:=A) d 0,f 0 := by
      apply Finset.sum_congr rfl
      intro y hy
      have hh : radius y=0 := Nat.eq_zero_of_le_zero ((mem_ball 0 y).mp hy)
      rw [hh]
    _ = _ := by simp [card_ball (A:=A) (d:=d) (Nat.zero_le d)]

theorem ball_succ_union (k : ℕ) :
    ball (A:=A) d (k+1)=ball d k∪shell d (k+1) := by
  ext x
  simp [ball,shell]
  omega

theorem ball_shell_disjoint (k : ℕ) :
    Disjoint (ball (A:=A) d k) (shell d (k+1)) := by
  apply Finset.disjoint_left.mpr
  intro x hx hy
  have h1 := (mem_ball k x).mp hx
  have h2 := (mem_shell (k+1) x).mp hy
  omega

theorem radialSum_ball (f : ℕ→ℝ) (k : ℕ) (hk:k ≤ d) :
    radialSum (ball (A:=A) d k) f =
      f 0+∑ j∈range k,((Fintype.card A^(j+1)-Fintype.card A^j:ℕ):ℝ)*f (j+1) := by
  induction k with
  | zero => simp [radialSum_ball_zero]
  | succ k ih =>
    rw [ball_succ_union,radialSum,Finset.sum_union (ball_shell_disjoint k)]
    change radialSum (ball (A:=A) d k) f+radialSum (shell (A:=A) d (k+1)) f=_
    rw [ih (by omega),radialSum_shell,card_shell (by omega) hk,Finset.sum_range_succ]
    simp
    ring

theorem card_ball_cyclic (M k : ℕ) [NeZero M] (hk:k ≤ d) :
    (ball (A:=ZMod M) d k).card=M^k := by rw [card_ball hk,ZMod.card]

theorem card_shell_cyclic (M k : ℕ) [NeZero M] (hk:0 < k) (hkd:k ≤ d) :
    (shell (A:=ZMod M) d k).card=M^k-M^(k-1) := by rw [card_shell hk hkd,ZMod.card]

theorem radialSum_high (f : ℕ→ℝ) (k : ℕ) (hk:k ≤ d) :
    radialSum (univ.filter (fun y:Fin d→A=>k < radius y)) f =
      ∑ j∈Ico k d,((Fintype.card A^(j+1)-Fintype.card A^j:ℕ):ℝ)*f (j+1) := by
  have hfull : ball (A:=A) d d=univ := by
    ext x
    simp [ball,radius_le_dim x]
  have hpart : radialSum (ball (A:=A) d k) f+
      radialSum (univ.filter (fun y:Fin d→A=>k < radius y)) f =
        radialSum (ball (A:=A) d d) f := by
    unfold radialSum ball
    have h := Finset.sum_filter_add_sum_filter_not (univ : Finset (Fin d→A))
      (fun y=>radius y≤k) (fun y=>f (radius y))
    simpa only [not_le,Finset.filter_true_of_mem (fun x _=>radius_le_dim x)] using h
  rw [radialSum_ball f k hk,radialSum_ball f d le_rfl] at hpart
  have hsum := Finset.sum_range_add_sum_Ico (fun j=>((Fintype.card A^(j+1)-Fintype.card A^j:ℕ):ℝ)*f (j+1)) hk
  linarith

theorem radialSum_low (f : ℕ→ℝ) (k : ℕ) (hk:0 < k) :
    radialSum (univ.filter (fun y:Fin d→A=>radius y < k)) f =
      radialSum (ball (A:=A) d (k-1)) f := by
  congr 1
  ext x
  simp [ball]
  omega

-- Explicit finite shell formula for the critical Green-power bound, with
-- q=card A. Specializing A to ZMod M yields q=M.
theorem shell_green_power_bound (g : ℕ→ℝ) (p : ℝ) (hg : ∀ i,0≤g i)
    (x : Fin d→A) (hk : 0 < radius x) :
    convolution g (fun i=>g i^p) x ≤
      g (radius x)*(g 0^p+∑ j∈range (radius x-1),
         ((Fintype.card A^(j+1)-Fintype.card A^j:ℕ):ℝ)*g (j+1)^p)+
      g (radius x)^p*(g 0+∑ j∈range (radius x),
         ((Fintype.card A^(j+1)-Fintype.card A^j:ℕ):ℝ)*g (j+1))+
      ∑ j∈Ico (radius x) d,((Fintype.card A^(j+1)-Fintype.card A^j:ℕ):ℝ)*
          (g (j+1)*g (j+1)^p) := by
  have hd := radius_le_dim x
  have h := radial_power_green_bound g p hg x
  rw [radialSum_low _ _ hk,radialSum_ball _ _ (by omega : radius x-1 ≤ d),
      radialSum_ball _ _ hd,radialSum_high _ _ hd] at h
  exact h

end Counts
#print axioms radius_le_iff
#print axioms radius_le_dim
#print axioms radius_zero
#print axioms radius_neg
#print axioms radius_sub_le
#print axioms radius_sub_eq_left
#print axioms radius_sub_eq_right
#print axioms radius_eq_zero_iff
#print axioms mem_ball
#print axioms mem_shell
#print axioms card_ball
#print axioms shell_eq_sdiff
#print axioms card_shell
#print axioms sub_translation_injective
#print axioms equishell_translate_subset
#print axioms equishell_sum_bound
#print axioms radial_convolution_split
#print axioms radial_convolution_bound
#print axioms radial_power_green_bound
#print axioms radialSum_shell
#print axioms radialSum_ball_zero
#print axioms ball_succ_union
#print axioms ball_shell_disjoint
#print axioms radialSum_ball
#print axioms card_ball_cyclic
#print axioms card_shell_cyclic
#print axioms radialSum_high
#print axioms radialSum_low
#print axioms shell_green_power_bound

end
end HierarchicalShell