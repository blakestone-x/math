import Mathlib.Data.Real.Basic
import Mathlib.Tactic
namespace WalkFiber

noncomputable def invariant (t a b:ℝ):ℝ:=a^2+b^2-2*t*a*b

theorem recurrence_invariant (t a b:ℝ):invariant t (2*t*a-b) a=invariant t a b:=by
  unfold invariant
  ring

theorem recurrence_invariant_prefix (t:ℝ) (x:ℕ→ℝ) (k:ℕ)
    (h:∀ i<k,x (i+2)=2*t*x (i+1)-x i):
    invariant t (x (k+1)) (x k)=invariant t (x 1) (x 0):=by
  induction k with
  | zero=>rfl
  | succ k ih=>
    have he:=h k (by omega)
    rw [show k+1+1=k+2 by omega,he,recurrence_invariant]
    exact ih (fun i hi=>h i (by omega))

theorem eigenvalue_forced (c lam:ℝ) (x:ℕ→ℝ) (k:ℕ)
    (hlam:lam≠0) (hc:lam-c≠0) (hx:x 0≠0)
    (hrec:∀ i<k,x (i+2)=2*(1-1/(lam*(lam-c)))*x (i+1)-x i)
    (hfirst:x 1=(1+2/lam)*x 0) (hlast:x k= -x 0) (hlast':x (k+1)= -x 0):
    lam=c-1:=by
  have h:=recurrence_invariant_prefix (1-1/(lam*(lam-c))) x k hrec
  rw [hfirst,hlast,hlast'] at h
  unfold invariant at h
  have hh:4*(lam-c+1)=0:=by
    field_simp [hlam,hc] at h
    linear_combination -h
  linarith

-- Exact sequences from the two possible remaining characteristic equations.
def six (n:ℕ):ℝ:=
  if n%6=0 then 1 else if n%6=1 then 0 else if n%6=2 then -1
  else if n%6=3 then -1 else if n%6=4 then 0 else 1
def four (n:ℕ):ℝ:=
  if n%4=0 then 1 else if n%4=1 then -1 else if n%4=2 then -1 else 1

theorem six_recurrence (n:ℕ):six (n+2)=six (n+1)-six n:=by
  have h:n%6=0∨n%6=1∨n%6=2∨n%6=3∨n%6=4∨n%6=5:=by omega
  rcases h with h|h|h|h|h|h
  all_goals
    have h1:(n+1)%6=(n%6+1)%6:=by omega
    have h2:(n+2)%6=(n%6+2)%6:=by omega
    simp [six,h,h1,h2]

theorem four_recurrence (n:ℕ):four (n+2)= -four n:=by
  have h:n%4=0∨n%4=1∨n%4=2∨n%4=3:=by omega
  rcases h with h|h|h|h
  all_goals
    have h2:(n+2)%4=(n%4+2)%4:=by omega
    simp [four,h,h2]

theorem recurrence_unique_prefix (t:ℝ) (x z:ℕ→ℝ) (k:ℕ)
    (h0:x 0=z 0) (h1:x 1=z 1)
    (hx:∀ i<k,x (i+2)=2*t*x (i+1)-x i)
    (hz:∀ i<k,z (i+2)=2*t*z (i+1)-z i):
    ∀ j≤k+1,x j=z j:=by
  intro j hj
  induction j using Nat.strong_induction_on with
  | h n ih=>
    by_cases he:n=0
    · subst n; exact h0
    · by_cases he':n=1
      · subst n; exact h1
      · have hn:∃ i,n=i+2:=⟨n-2,by omega⟩
        obtain ⟨i,hi⟩:=hn
        subst n
        rw [hx i (by omega),hz i (by omega),ih (i+1) (by omega) (by omega),ih i (by omega) (by omega)]

theorem six_boundary_impossible (x:ℕ→ℝ) (k:ℕ) (hk:k%2=1) (hx:x 0≠0)
    (h1:x 1=0) (hrec:∀ i<k,x (i+2)=x (i+1)-x i)
    (hlast:x k= -x 0) (hlast':x (k+1)= -x 0):False:=by
  let z (i:ℕ):ℝ:=six i*x 0
  have hz:∀ i<k,z (i+2)=2*(1/2:ℝ)*z (i+1)-z i:=by
    intro i hi
    unfold z
    rw [six_recurrence]
    ring
  have h:=recurrence_unique_prefix (1/2:ℝ) x z k (by simp [z,six]) (by simp [z,six,h1])
    (fun i hi=>by rw [hrec i hi]; ring) hz
  have hK:=h k (by omega)
  have hK':=h (k+1) (by omega)
  rw [hlast] at hK
  rw [hlast'] at hK'
  have he:k%6=1∨k%6=3∨k%6=5:=by omega
  rcases he with he|he|he
  · simp [z,six,he] at hK
    exact hx (by linarith)
  · have he':(k+1)%6=4:=by omega
    simp [z,six,he'] at hK'
    exact hx (by linarith)
  · simp [z,six,he] at hK
    exact hx (by linarith)

theorem four_boundary_impossible (x:ℕ→ℝ) (k:ℕ) (hk:k%2=0) (hx:x 0≠0)
    (h1:x 1= -x 0) (hrec:∀ i<k,x (i+2)= -x i)
    (hlast:x k= -x 0) (hlast':x (k+1)= -x 0):False:=by
  let z (i:ℕ):ℝ:=four i*x 0
  have hz:∀ i<k,z (i+2)=2*(0:ℝ)*z (i+1)-z i:=by
    intro i hi
    unfold z
    rw [four_recurrence]
    ring
  have h:=recurrence_unique_prefix 0 x z k (by simp [z,four]) (by simp [z,four,h1])
    (fun i hi=>by rw [hrec i hi]; ring) hz
  have hK:=h k (by omega)
  have hK':=h (k+1) (by omega)
  rw [hlast] at hK
  rw [hlast'] at hK'
  have he:k%4=0∨k%4=2:=by omega
  rcases he with he|he
  · simp [z,four,he] at hK
    exact hx (by linarith)
  · have he':(k+1)%4=3:=by omega
    simp [z,four,he'] at hK'
    exact hx (by linarith)

theorem chosen_parity_no_boundary (k:ℕ) (c lam:ℝ) (x:ℕ→ℝ)
    (hc:(k%2=1 ∧ c= -1)∨(k%2=0∧c=0))
    (hlam:lam≠0) (hlamc:lam-c≠0) (hx:x 0≠0)
    (hrec:∀ i<k,x (i+2)=2*(1-1/(lam*(lam-c)))*x (i+1)-x i)
    (hfirst:x 1=(1+2/lam)*x 0) (hlast:x k= -x 0) (hlast':x (k+1)= -x 0):False:=by
  have hforce:=eigenvalue_forced c lam x k hlam hlamc hx hrec hfirst hlast hlast'
  rcases hc with ⟨hk,hc⟩|⟨hk,hc⟩
  · subst c
    have he:lam=(-2:ℝ):=by linarith
    subst lam
    apply six_boundary_impossible x k hk hx
    · rw [hfirst]; norm_num
    · intro i hi
      rw [hrec i hi]; norm_num
    · exact hlast
    · exact hlast'
  · subst c
    have he:lam=(-1:ℝ):=by linarith
    subst lam
    apply four_boundary_impossible x k hk hx
    · rw [hfirst]; norm_num
    · intro i hi
      rw [hrec i hi]; norm_num
    · exact hlast
    · exact hlast'

end WalkFiber

#print axioms WalkFiber.recurrence_invariant
#print axioms WalkFiber.recurrence_invariant_prefix
#print axioms WalkFiber.eigenvalue_forced
#print axioms WalkFiber.six_recurrence
#print axioms WalkFiber.four_recurrence
#print axioms WalkFiber.recurrence_unique_prefix
#print axioms WalkFiber.six_boundary_impossible
#print axioms WalkFiber.four_boundary_impossible
#print axioms WalkFiber.chosen_parity_no_boundary
