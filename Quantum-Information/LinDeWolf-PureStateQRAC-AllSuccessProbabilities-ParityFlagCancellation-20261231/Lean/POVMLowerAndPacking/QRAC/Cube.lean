import Mathlib.Tactic
namespace QRAC
open Finset

abbrev Word (ι:Type*) := ι→Bool

def eps {ι:Type*} (y:Word ι) (i:ι) : ℝ := if y i then 1 else -1

theorem eps_sq {ι:Type*} (y:Word ι) (i:ι) : eps y i*eps y i=1 := by
  unfold eps; split <;> norm_num

def flip {ι:Type*} [DecidableEq ι] (i:ι) (y:Word ι) : Word ι :=
  Function.update y i (!y i)

theorem flip_involution {ι:Type*} [DecidableEq ι] (i:ι) : Function.Involutive (flip i) := by
  intro y; funext j
  by_cases h:j=i
  · subst j; simp [flip]
  · simp [flip,Function.update_of_ne h]

def flipEquiv {ι:Type*} [DecidableEq ι] (i:ι) : Word ι ≃ Word ι :=
  (flip_involution i).toPerm

theorem eps_flip_self {ι:Type*} [DecidableEq ι] (y:Word ι) (i:ι) :
    eps (flip i y) i = -eps y i := by
  unfold eps flip; simp; cases y i <;> norm_num

theorem eps_flip_other {ι:Type*} [DecidableEq ι] (y:Word ι) (i j:ι) (h:j≠i) :
    eps (flip i y) j=eps y j := by simp [eps,flip,Function.update_of_ne h]

theorem sum_flip_neg {ι:Type*} [Fintype ι] [DecidableEq ι] (i:ι)
    (f:Word ι→ℝ) (h:∀ y,f (flip i y)= -f y) : ∑ y,f y=0 := by
  have he := (flipEquiv i).sum_comp f
  change (∑ y,f (flip i y))=∑ y,f y at he
  simp only [h,Finset.sum_neg_distrib] at he
  linarith

theorem sum_eps {ι:Type*} [Fintype ι] [DecidableEq ι] (i:ι) : ∑ y:Word ι,eps y i=0 :=
  sum_flip_neg i _ (fun y=>eps_flip_self y i)

theorem sum_eps_two {ι:Type*} [Fintype ι] [DecidableEq ι] (i j:ι) :
    ∑ y:Word ι,eps y i*eps y j =
      if i=j then (Fintype.card (Word ι):ℝ) else 0 := by
  by_cases h:i=j
  · subst j; simp [eps_sq]
  · rw [if_neg h]
    apply sum_flip_neg i
    intro y; rw [eps_flip_self,eps_flip_other _ _ _ (Ne.symm h),neg_mul]

theorem sum_eps_three {ι:Type*} [Fintype ι] [DecidableEq ι] (i j k:ι) :
    ∑ y:Word ι,eps y i*eps y j*eps y k=0 := by
  by_cases hij:i=j
  · subst j; simp [eps_sq,sum_eps]
  · by_cases hik:i=k
    · subst k; have hs:∀ y:Word ι,eps y i*eps y j*eps y i=eps y j := by
        intro y; calc
          eps y i*eps y j*eps y i = (eps y i*eps y i)*eps y j := by ring
          _ = eps y j := by rw [eps_sq,one_mul]
      simp [hs,sum_eps]
    · apply sum_flip_neg i
      intro y
      rw [eps_flip_self,eps_flip_other _ _ _ (Ne.symm hij),
        eps_flip_other _ _ _ (Ne.symm hik),neg_mul,neg_mul]

theorem card_words {ι:Type*} [Fintype ι] [DecidableEq ι] :
    Fintype.card (Word ι)=2^Fintype.card ι := by simp [Word]

end QRAC

#print axioms QRAC.eps_sq
#print axioms QRAC.flip_involution
#print axioms QRAC.eps_flip_self
#print axioms QRAC.eps_flip_other
#print axioms QRAC.sum_flip_neg
#print axioms QRAC.sum_eps
#print axioms QRAC.sum_eps_two
#print axioms QRAC.sum_eps_three
#print axioms QRAC.card_words
