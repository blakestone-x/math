import Continuant
import Factors
namespace Jain
open Matrix

theorem K_det : ∀ (n:ℕ) (w:Fin n→ℤ),(tri w).det=K n w
| 0,w=>by simp [K]
| 1,w=>by rw [det_fin_one]; simp [K,tri]
| n+2,w=>by
  rw [tri_det_recurrence,K,K_det (n+1) (tail w),K_det n (tail (tail w))]

theorem K_strict : ∀ (n:ℕ) (w:Fin (n+1)→ℤ), (∀ i,2≤w i) →
    0<K n (tail w) ∧ K n (tail w)<K (n+1) w
| 0,w,h=>by simp [K]; exact lt_of_lt_of_le (by decide : (1:ℤ)<2) (h 0)
| n+1,w,h=>by
  obtain ⟨h0,h1⟩:=K_strict n (tail w) (fun i=>h i.succ)
  have hp:0<K (n+1) (tail w):=h0.trans h1
  have hm:=mul_nonneg (show 0≤w 0-2 by linarith [h 0]) hp.le
  refine ⟨hp,?_⟩
  rw [K]
  nlinarith

theorem K_interval (n:ℕ) (w:Fin (n+2)→ℤ) (h:∀ i,2≤w i) :
    (w 0-1)*K (n+1) (tail w)<K (n+2) w ∧ K (n+2) w<w 0*K (n+1) (tail w) := by
  obtain ⟨h0,h1⟩:=K_strict n (tail w) (fun i=>h i.succ)
  rw [K]
  constructor <;> linarith

theorem K_word_recovery : ∀ (n:ℕ) (w v:Fin (n+1)→ℤ),
    (∀ i,2≤w i)→(∀ i,2≤v i)→
    K (n+1) w=K (n+1) v→K n (tail w)=K n (tail v)→w=v
| 0,w,v,hw,hv,h1,h2=>by
  simp [K] at h1
  funext i
  have hi:i=0:=by apply Fin.ext; omega
  simpa [hi] using h1
| n+1,w,v,hw,hv,h1,h2=>by
  have hp:0<K (n+1) (tail w):=(K_strict (n+1) w hw).1
  obtain ⟨wlo,whi⟩:=K_interval n w hw
  obtain ⟨vlo,vhi⟩:=K_interval n v hv
  rw [←h2,←h1] at vlo vhi
  have hhead:w 0=v 0 := by
    by_contra hn
    rcases lt_or_gt_of_ne hn with hh|hh
    · have hm:=mul_le_mul_of_nonneg_right (show w 0≤v 0-1 by omega) hp.le
      linarith
    · have hm:=mul_le_mul_of_nonneg_right (show v 0≤w 0-1 by omega) hp.le
      linarith
  have h3:K n (tail (tail w))=K n (tail (tail v)) := by
    rw [K,K,hhead,h2] at h1
    linarith
  have ht:=K_word_recovery n (tail w) (tail v) (fun i=>hw i.succ) (fun i=>hv i.succ) h2 h3
  funext i
  refine Fin.cases ?_ (fun j=>?_) i
  · exact hhead
  · exact congrFun ht j

def headE (n:ℕ) : Matrix (Fin (n+1)) (Fin (n+1)) ℤ :=
  fun i j=>if i=0 ∧ j=0 then 1 else 0

def bump {n:ℕ} (w:Fin (n+1)→ℤ):Fin (n+1)→ℤ:=fun i=>if i=0 then w i+2 else w i

theorem bump_tail {n:ℕ} (w:Fin (n+1)→ℤ) : tail (bump w)=tail w := by
  funext i
  simp [tail,bump]

theorem tri_bump {n:ℕ} (w:Fin (n+1)→ℤ) : tri (bump w)=tri w+headE n+headE n := by
  ext i j
  simp only [tri,bump,headE,add_apply]
  by_cases h:i=j
  · subst j; by_cases h:i=0 <;> simp [h]; ring
  · have hh:¬(i=0 ∧ j=0):=by rintro ⟨rfl,rfl⟩; exact h rfl
    simp [h,hh]

theorem K_bump (n:ℕ) (w:Fin (n+1)→ℤ) : K (n+1) (bump w)=K (n+1) w+2*K n (tail w) := by
  cases n with
  | zero => simp [K,bump]
  | succ n => rw [K,K,bump_tail]; simp [bump]; ring

theorem two_factors (n:ℕ) (w:Fin (n+1)→ℤ) :
    (tri w+headE n+headE n).det=K (n+1) w+2*K n (tail w) := by
  rw [←tri_bump,K_det,K_bump]

variable {A:Type*} [Fintype A] [DecidableEq A]
theorem continuant_divisor (n:ℕ) (w:Fin (n+1)→ℤ)
    (B:Matrix (Fin (n+1)) A ℤ) (C:Matrix A (Fin (n+1)) ℤ) (D:Matrix A A ℤ) :
    ((K (n+1) w+2*K n (tail w))*K (n+1) w) ∣
      (intCofactor (tri w) (headE n) B C D).det := by
  rw [int_three_copy_factorization,two_factors,K_det]
  exact dvd_mul_right _ _

theorem factor_pair_recovers (n:ℕ) (w v:Fin (n+1)→ℤ)
    (hw:∀ i,2≤w i) (hv:∀ i,2≤v i)
    (h1:K (n+1) w=K (n+1) v)
    (h2:K (n+1) w+2*K n (tail w)=K (n+1) v+2*K n (tail v)) : w=v :=
  K_word_recovery n w v hw hv h1 (by omega)

end Jain

#print axioms Jain.K_det
#print axioms Jain.K_strict
#print axioms Jain.K_interval
#print axioms Jain.K_word_recovery
#print axioms Jain.headE
#print axioms Jain.bump
#print axioms Jain.bump_tail
#print axioms Jain.tri_bump
#print axioms Jain.K_bump
#print axioms Jain.two_factors
#print axioms Jain.continuant_divisor
#print axioms Jain.factor_pair_recovers
