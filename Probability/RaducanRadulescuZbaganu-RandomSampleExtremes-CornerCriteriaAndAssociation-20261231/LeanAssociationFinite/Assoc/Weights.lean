import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic
namespace Assoc
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

def coinWeight (p : ℝ) (b : Bool) : ℝ := if b then p else 1-p

def weight (p : Fin n→ℝ) (x : Fin n→Bool) : ℝ := ∏ i, coinWeight (p i) (x i)

def expect (p : Fin n→ℝ) (f : (Fin n→Bool)→ℝ) : ℝ := ∑ x, weight p x * f x

def probParams (p : Fin n→ℝ) : Prop := ∀ i, 0≤p i ∧ p i≤1

theorem weight_nonneg (p : Fin n→ℝ) (hp : probParams p) (x : Fin n→Bool) : 0≤weight p x := by
  apply Finset.prod_nonneg
  intro i _
  by_cases h : x i <;> simp [coinWeight,h,(hp i).1] <;> linarith [(hp i).2]

theorem expect_mono (p : Fin n→ℝ) (hp : probParams p) (f g : (Fin n→Bool)→ℝ) (h : ∀ x,f x≤g x) :
    expect p f≤expect p g := Finset.sum_le_sum (fun x _ => mul_le_mul_of_nonneg_left (h x) (weight_nonneg p hp x))

theorem weight_cons (p : Fin (n+1)→ℝ) (b : Bool) (x : Fin n→Bool) :
    weight p (Fin.cons b x) = coinWeight (p 0) b * weight (fun i => p i.succ) x := by
  simp [weight,Fin.prod_univ_succ]

theorem expect_cons (p : Fin (n+1)→ℝ) (f : (Fin (n+1)→Bool)→ℝ) :
    expect p f = (1-p 0)*expect (fun i => p i.succ) (fun x => f (Fin.cons false x)) +
      p 0*expect (fun i => p i.succ) (fun x => f (Fin.cons true x)) := by
  unfold expect
  let E := Fin.consEquiv (fun _ : Fin (n+1) => Bool)
  rw [← Fintype.sum_equiv E _ _ (fun _ => rfl),Fintype.sum_prod_type]
  have hE (b : Bool) (x : Fin n→Bool) : E (b,x)=Fin.cons b x := rfl
  rw [show (Finset.univ : Finset Bool) = {false,true} by decide]
  simp [hE,weight_cons,coinWeight,Finset.mul_sum,mul_assoc]

theorem weights_total (p : Fin n→ℝ) : expect p (fun _ => 1)=1 := by
  induction n with
  | zero => simp [expect,weight]
  | succ n ih => rw [expect_cons,ih]; ring

-- For every site either one function is unaffected by flipping the site, or both decrease.
def compatible (f g : (Fin n→Bool)→ℝ) : Prop := ∀ i : Fin n,
  (∀ x, f (Function.update x i true)=f (Function.update x i false)) ∨
  (∀ x, g (Function.update x i true)=g (Function.update x i false)) ∨
  ((∀ x, f (Function.update x i true)≤f (Function.update x i false)) ∧
   (∀ x, g (Function.update x i true)≤g (Function.update x i false)))

theorem cons_update (b v : Bool) (x : Fin n→Bool) (i : Fin n) :
    Fin.cons b (Function.update x i v) = Function.update (Fin.cons (α:=fun _ : Fin (n+1) => Bool) b x) i.succ v := by
  funext k
  refine Fin.cases ?_ (fun j => ?_) k
  · simp [Function.update,Ne.symm (Fin.succ_ne_zero i)]
  · by_cases h : j=i <;> simp [Function.update,h]

theorem compatible_cons (f g : (Fin (n+1)→Bool)→ℝ) (h : compatible f g) (b : Bool) :
    compatible (fun x => f (Fin.cons b x)) (fun x => g (Fin.cons b x)) := by
  intro i
  rcases h i.succ with hf|hg|⟨hf,hg⟩
  · exact Or.inl (fun x => by simp only [cons_update]; exact hf _)
  · exact Or.inr (Or.inl (fun x => by simp only [cons_update]; exact hg _))
  · exact Or.inr (Or.inr ⟨fun x => by simp only [cons_update]; exact hf _,fun x => by simp only [cons_update]; exact hg _⟩)

theorem cons_update_zero (b v : Bool) (x : Fin n→Bool) : Function.update (Fin.cons (α:=fun _ : Fin (n+1) => Bool) b x) 0 v = Fin.cons v x := by
  funext k; refine Fin.cases ?_ (fun j => ?_) k <;> simp [Function.update]

theorem branch_covariance (p : Fin (n+1)→ℝ) (hp : probParams p) (f g : (Fin (n+1)→Bool)→ℝ) (h : compatible f g) :
    (expect (fun i => p i.succ) (fun x => f (Fin.cons false x)) - expect (fun i => p i.succ) (fun x => f (Fin.cons true x))) *
    (expect (fun i => p i.succ) (fun x => g (Fin.cons false x)) - expect (fun i => p i.succ) (fun x => g (Fin.cons true x))) ≥ 0 := by
  let p' : Fin n→ℝ := fun i => p i.succ
  have hp' : probParams p' := fun i => hp i.succ
  rcases h 0 with hf|hg|⟨hf,hg⟩
  · have he : (fun x => f (Fin.cons false x)) = fun x => f (Fin.cons true x) := by
      funext x
      simpa [cons_update_zero] using (hf (Fin.cons false x)).symm
    rw [he,sub_self,zero_mul]
  · have he : (fun x => g (Fin.cons false x)) = fun x => g (Fin.cons true x) := by
      funext x
      simpa [cons_update_zero] using (hg (Fin.cons false x)).symm
    rw [he,sub_self,mul_zero]
  · apply mul_nonneg <;> apply sub_nonneg.mpr <;> apply expect_mono p' hp'
    · intro x; simpa [cons_update_zero] using hf (Fin.cons false x)
    · intro x; simpa [cons_update_zero] using hg (Fin.cons false x)

theorem product_association (p : Fin n→ℝ) (hp : probParams p) (f g : (Fin n→Bool)→ℝ)
    (h : compatible f g) : expect p f*expect p g≤expect p (fun x => f x*g x) := by
  induction n with
  | zero => simp [expect,weight]
  | succ n ih =>
    let p' : Fin n→ℝ := fun i => p i.succ
    have hp' : probParams p' := fun i => hp i.succ
    have h₀ := ih p' hp' (fun x => f (Fin.cons false x)) (fun x => g (Fin.cons false x)) (compatible_cons f g h false)
    have h₁ := ih p' hp' (fun x => f (Fin.cons true x)) (fun x => g (Fin.cons true x)) (compatible_cons f g h true)
    have hr := (hp 0).1
    have hr' : 0≤1-p 0 := by linarith [(hp 0).2]
    have hc := branch_covariance p hp f g h
    rw [expect_cons p f,expect_cons p g,expect_cons]
    change ((1-p 0)*expect p' (fun x => f (Fin.cons false x))+p 0*expect p' (fun x => f (Fin.cons true x))) *
      ((1-p 0)*expect p' (fun x => g (Fin.cons false x))+p 0*expect p' (fun x => g (Fin.cons true x))) ≤ _
    have hcov := mul_nonneg (mul_nonneg hr hr') hc
    calc
      _ ≤ (1-p 0)*(expect p' (fun x => f (Fin.cons false x))*expect p' (fun x => g (Fin.cons false x)))+
         p 0*(expect p' (fun x => f (Fin.cons true x))*expect p' (fun x => g (Fin.cons true x))) := by nlinarith [hcov]
      _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_left h₀ hr') (mul_le_mul_of_nonneg_left h₁ hr)

end Assoc

#print axioms Assoc.coinWeight
#print axioms Assoc.weight
#print axioms Assoc.expect
#print axioms Assoc.probParams
#print axioms Assoc.weight_nonneg
#print axioms Assoc.expect_mono
#print axioms Assoc.weight_cons
#print axioms Assoc.expect_cons
#print axioms Assoc.weights_total
#print axioms Assoc.compatible
#print axioms Assoc.cons_update
#print axioms Assoc.compatible_cons
#print axioms Assoc.cons_update_zero
#print axioms Assoc.branch_covariance
#print axioms Assoc.product_association
