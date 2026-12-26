import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Tactic
open MvPolynomial Function
open scoped BigOperators
set_option linter.unusedSimpArgs false
noncomputable section
namespace GaussianJets
abbrev P (ι κ : Type*) := MvPolynomial (ι ⊕ κ) ℚ
abbrev M (ι : Type*) := MvPolynomial ι ℚ
def lift {ι κ : Type*} : M ι →ₐ[ℚ] P ι κ := MvPolynomial.rename Sum.inl
def atZero {ι κ : Type*} : P ι κ →ₐ[ℚ] M ι :=
  MvPolynomial.aeval (Sum.elim X (fun _ => C (0:ℚ)))

theorem atZero_lift {ι κ : Type*} (p : M ι) :
    atZero (lift (κ:=κ) p) = p := by
  induction p using MvPolynomial.induction_on with
  | C a => simp [atZero,lift]
  | add p q hp hq => simp [hp,hq]
  | mul_X p n hp => simp [lift,atZero] at hp ⊢; rw [hp]

theorem atZero_meanDeriv {ι κ : Type*} (p : P ι κ) (i : ι) :
    atZero (pderiv (Sum.inl i) p) = pderiv i (atZero p) := by
  exact MvPolynomial.aeval_sumElim_pderiv_inl p (fun _ => (0:ℚ)) i

theorem covDeriv_lift {ι κ : Type*} (p : M ι) (k : κ) :
    pderiv (Sum.inr k) (lift p) = 0 := by
  classical
  induction p using MvPolynomial.induction_on with
  | C a => simp [lift,pderiv_C]
  | add p q hp hq => simp [hp,hq]
  | mul_X p i hp =>
    simp [lift,pderiv_mul,pderiv_X_of_ne (show Sum.inl i ≠ Sum.inr k by simp)] at hp ⊢
    simp [hp]

theorem partial_comm {σ : Type*} (i j : σ) (p : MvPolynomial σ ℚ) :
    pderiv i (pderiv j p) = pderiv j (pderiv i p) := by
  classical
  induction p using MvPolynomial.induction_on with
  | C a => simp [pderiv_C]
  | add p q hp hq => simp [hp,hq]
  | mul_X p k hp =>
    by_cases hi : k=i <;> by_cases hj : k=j
    · subst k
      subst j
      rfl
    · subst k
      simp [pderiv_mul,pderiv_X_of_ne hj,pderiv_one,hp]
      ring
    · subst k
      simp [pderiv_mul,pderiv_X_of_ne hi,pderiv_one,hp]
      ring
    · simp [pderiv_mul,pderiv_X_of_ne hi,pderiv_X_of_ne hj,hp]

def meanD {ι κ : Type*} (i : ι) (p : P ι κ) := pderiv (Sum.inl i) p
def covD {ι κ : Type*} (k : κ) (p : P ι κ) := pderiv (Sum.inr k) p
def pairD {ι κ : Type*} (l r : κ → ι) (w : κ → ℚ) (k : κ) (p : P ι κ) :=
  C (w k) * meanD (l k) (meanD (r k) p)
def heatD {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ) (p : P ι κ) :=
  ∑ k, X (Sum.inr k) * pairD l r w k p

theorem atZero_heatD {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ) (p : P ι κ) :
    atZero (heatD l r w p) = 0 := by
  simp [heatD,atZero]

theorem covD_heatD {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ) (k : κ) (p : P ι κ) :
    covD k (heatD l r w p) = pairD l r w k p + heatD l r w (covD k p) := by
  classical
  unfold covD heatD
  rw [map_sum]
  simp only [pderiv_mul]
  rw [Finset.sum_add_distrib]
  congr 1
  · simp [pderiv_X,Pi.single_apply,Finset.sum_ite_eq',mul_comm]
  · apply Finset.sum_congr rfl
    intro a _
    congr 1
    unfold pairD meanD
    rw [pderiv_C_mul,partial_comm (Sum.inr k) (Sum.inl (l a)),
      partial_comm (Sum.inr k) (Sum.inl (r a))]

theorem atZero_covD_heatD {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ) (k : κ) (p : P ι κ) :
    atZero (covD k (heatD l r w p)) =
      C (w k) * pderiv (l k) (pderiv (r k) (atZero p)) := by
  rw [covD_heatD,map_add,atZero_heatD,add_zero]
  unfold pairD meanD
  rw [map_mul,atZero_meanDeriv,atZero_meanDeriv]
  simp [atZero]

theorem atZero_meanD {ι κ : Type*} (i : ι) (p : P ι κ) :
    atZero (meanD i p) = pderiv i (atZero p) := atZero_meanDeriv p i

def heatTransform {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (N : ℕ) (p : M ι) : P ι κ :=
  ∑ k ∈ Finset.range (N+1), C (1/(k.factorial:ℚ)) * ((heatD l r w)^[k]) (lift p)

theorem atZero_transform {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (N : ℕ) (p : M ι) : atZero (heatTransform l r w N p) = p := by
  classical
  unfold heatTransform
  rw [map_sum,Finset.sum_eq_single 0]
  · simp [atZero_lift]
  · intro k hk hn
    obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
    rw [map_mul,Function.iterate_succ_apply',atZero_heatD,mul_zero]
  · simp

theorem atZero_mean_transform {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (N : ℕ) (p : M ι) (i : ι) :
    atZero (meanD i (heatTransform l r w N p)) = pderiv i p := by
  rw [atZero_meanD,atZero_transform]

theorem atZero_cov_transform {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (N : ℕ) (hN : 1 ≤ N) (p : M ι) (a : κ) :
    atZero (covD a (heatTransform l r w N p)) =
      C (w a) * pderiv (l a) (pderiv (r a) p) := by
  classical
  unfold heatTransform covD
  rw [map_sum,map_sum,Finset.sum_eq_single 1]
  · simp only [Function.iterate_one, Nat.factorial_one, Nat.cast_one, div_one,
      pderiv_C_mul,map_mul,map_one,one_mul]
    change atZero (covD a (heatD l r w (lift p))) = _
    rw [atZero_covD_heatD,atZero_lift]
  · intro k hk hne
    rcases k with _ | k
    · simp [pderiv_C_mul,covDeriv_lift]
    rcases k with _ | k
    · exact False.elim (hne rfl)
    · rw [pderiv_C_mul,map_mul,Function.iterate_succ_apply']
      change _ * atZero (covD a (heatD l r w (((heatD l r w)^[k+1]) (lift p)))) = 0
      rw [atZero_covD_heatD,Function.iterate_succ_apply',atZero_heatD]
      simp
  · intro hn
    simp at hn
    omega

theorem heatD_C_mul {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (v : ℚ) (p : P ι κ) : heatD l r w (C v*p) = C v * heatD l r w p := by
  unfold heatD
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  unfold pairD meanD
  simp only [pderiv_C_mul]
  ring

theorem meanD_heatD {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (i : ι) (p : P ι κ) :
    meanD i (heatD l r w p) = heatD l r w (meanD i p) := by
  unfold meanD heatD
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro k _
  unfold pairD meanD
  rw [pderiv_mul,pderiv_X_of_ne (by simp : Sum.inr k ≠ Sum.inl i),zero_mul,zero_add,
    pderiv_C_mul,partial_comm (Sum.inl i) (Sum.inl (l k)),
    partial_comm (Sum.inl i) (Sum.inl (r k))]

theorem pairD_heatD {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (a : κ) (p : P ι κ) :
    pairD l r w a (heatD l r w p) = heatD l r w (pairD l r w a p) := by
  unfold pairD
  rw [meanD_heatD,meanD_heatD,heatD_C_mul]

theorem meanD_iterate {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (i : ι) (n : ℕ) (p : P ι κ) :
    meanD i (((heatD l r w)^[n]) p) = ((heatD l r w)^[n]) (meanD i p) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [Function.iterate_succ_apply',meanD_heatD,ih]

theorem pairD_iterate {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (a : κ) (n : ℕ) (p : P ι κ) :
    pairD l r w a (((heatD l r w)^[n]) p) = ((heatD l r w)^[n]) (pairD l r w a p) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [Function.iterate_succ_apply',pairD_heatD,ih]

theorem iterate_C_mul {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (v : ℚ) (n : ℕ) (p : P ι κ) :
    ((heatD l r w)^[n]) (C v*p) = C v * ((heatD l r w)^[n]) p := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [Function.iterate_succ_apply',ih,heatD_C_mul]

theorem covD_iterate_lift {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (a : κ) (n : ℕ) (p : M ι) :
    covD a (((heatD l r w)^[n+1]) (lift p)) =
      C ((n+1:ℕ):ℚ) * ((heatD l r w)^[n]) (pairD l r w a (lift p)) := by
  induction n with
  | zero =>
    rw [Function.iterate_succ_apply',Function.iterate_zero_apply,covD_heatD,
      show covD a (lift p) = 0 from covDeriv_lift p a]
    simp [heatD,pairD,meanD]
  | succ n ih =>
    rw [Function.iterate_succ_apply',covD_heatD,ih,pairD_iterate,heatD_C_mul,
      ← Function.iterate_succ_apply' (heatD l r w) n (pairD l r w a (lift p))]
    push_cast
    rw [map_add]
    simp
    ring

theorem mean_transform {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (N : ℕ) (p : M ι) (i : ι) :
    meanD i (heatTransform l r w N p) = heatTransform l r w N (pderiv i p) := by
  unfold heatTransform meanD
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro k _
  rw [pderiv_C_mul]
  change C _ * meanD i (((heatD l r w)^[k]) (lift p)) = _
  rw [meanD_iterate]
  unfold meanD lift
  rw [pderiv_rename Sum.inl_injective]

theorem cov_transform_succ {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (N : ℕ) (p : M ι) (a : κ) :
    covD a (heatTransform l r w (N+1) p) =
      C (w a) * heatTransform l r w N (pderiv (l a) (pderiv (r a) p)) := by
  classical
  unfold heatTransform covD
  rw [map_sum,Finset.sum_range_succ']
  have hz : pderiv (Sum.inr a) (C (1/((0:ℕ).factorial:ℚ)) * ((heatD l r w)^[0]) (lift p)) = 0 := by
    simp [covDeriv_lift]
  rw [hz,add_zero,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro n _
  rw [pderiv_C_mul]
  change C _ * covD a (((heatD l r w)^[n+1]) (lift p)) = _
  rw [covD_iterate_lift]
  unfold pairD meanD lift
  rw [pderiv_rename Sum.inl_injective,pderiv_rename Sum.inl_injective,iterate_C_mul]
  rw [← mul_assoc,← map_mul]
  have h : (1/((n+1).factorial:ℚ)) * (↑(n+1):ℚ) = 1/(n.factorial:ℚ) := by
    rw [Nat.factorial_succ]
    push_cast
    have hs : (n:ℚ)+1 ≠ 0 := by positivity
    have hf : (n.factorial:ℚ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero n
    field_simp
  rw [h]
  ring

theorem heatD_add {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (p q : P ι κ) : heatD l r w (p+q) = heatD l r w p + heatD l r w q := by
  simp [heatD,pairD,meanD,mul_add,Finset.sum_add_distrib]

theorem heatD_cov_mul {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (a : κ) (p : P ι κ) : heatD l r w (X (Sum.inr a)*p) = X (Sum.inr a) * heatD l r w p := by
  unfold heatD
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  unfold pairD meanD
  simp only [pderiv_mul,pderiv_X_of_ne (show Sum.inr a ≠ Sum.inl (r k) by simp),
    pderiv_X_of_ne (show Sum.inr a ≠ Sum.inl (l k) by simp),zero_mul,zero_add]
  ring

theorem heatD_sum {ι κ τ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (s : Finset τ) (p : τ → P ι κ) :
    heatD l r w (∑ a ∈ s,p a) = ∑ a ∈ s, heatD l r w (p a) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [heatD,pairD,meanD]
  | insert a s ha ih => simp [Finset.sum_insert ha,heatD_add,ih]

def crossD {ι κ : Type*} [Fintype κ] [DecidableEq ι] (l r : κ → ι) (w : κ → ℚ)
    (i : ι) (p : P ι κ) :=
  ∑ k, X (Sum.inr k) * (C (w k) * ((if l k=i then meanD (r k) p else 0) +
    (if r k=i then meanD (l k) p else 0)))

theorem crossD_heatD {ι κ : Type*} [Fintype κ] [DecidableEq ι] (l r : κ → ι) (w : κ → ℚ)
    (i : ι) (p : P ι κ) :
    crossD l r w i (heatD l r w p) = heatD l r w (crossD l r w i p) := by
  unfold crossD
  rw [heatD_sum]
  apply Finset.sum_congr rfl
  intro k _
  rw [heatD_cov_mul,heatD_C_mul,heatD_add]
  simp only [meanD_heatD]
  split_ifs <;> simp [heatD,pairD,meanD]

theorem heatD_mean_mul {ι κ : Type*} [Fintype κ] [DecidableEq ι] (l r : κ → ι) (w : κ → ℚ)
    (i : ι) (p : P ι κ) :
    heatD l r w (X (Sum.inl i)*p) = X (Sum.inl i)*heatD l r w p + crossD l r w i p := by
  classical
  unfold heatD crossD
  rw [Finset.mul_sum,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro k _
  unfold pairD meanD
  have hx (j : ι) : pderiv (Sum.inl j) (X (Sum.inl i) : P ι κ) = if j=i then 1 else 0 := by
    by_cases he : j=i
    · subst j
      simp
    · rw [pderiv_X_of_ne (show Sum.inl i ≠ Sum.inl j from fun h => he (Sum.inl.inj h).symm), if_neg he]
  simp only [pderiv_mul,hx,map_add]
  by_cases hL : l k=i <;> by_cases hR : r k=i <;>
    simp only [hL,hR,if_pos,if_neg,if_false,map_zero,pderiv_one,zero_mul,one_mul,mul_zero,mul_one,zero_add,add_zero] <;> ring

theorem iterate_mean_mul {ι κ : Type*} [Fintype κ] [DecidableEq ι] (l r : κ → ι) (w : κ → ℚ)
    (i : ι) (n : ℕ) (p : P ι κ) :
    ((heatD l r w)^[n+1]) (X (Sum.inl i)*p) =
      X (Sum.inl i)*((heatD l r w)^[n+1]) p +
        C ((n+1:ℕ):ℚ)*crossD l r w i (((heatD l r w)^[n]) p) := by
  induction n with
  | zero =>
    simp only [Function.iterate_one,Function.iterate_zero_apply,Nat.zero_add,Nat.cast_one,map_one,one_mul]
    exact heatD_mean_mul _ _ _ _ _
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih,heatD_add,heatD_mean_mul,heatD_C_mul,← crossD_heatD,
      ← Function.iterate_succ_apply' (heatD l r w) (n+1) p,
      ← Function.iterate_succ_apply' (heatD l r w) n p]
    push_cast
    rw [map_add]
    simp
    ring

theorem heatD_zero {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ) :
    heatD l r w (0 : P ι κ) = 0 := by simp [heatD,pairD,meanD]
theorem crossD_zero {ι κ : Type*} [Fintype κ] [DecidableEq ι] (l r : κ → ι) (w : κ → ℚ) (i : ι) :
    crossD l r w i (0 : P ι κ) = 0 := by simp [crossD,meanD]

def monList {ι : Type*} (xs : List ι) : M ι := (xs.map X).prod

theorem iterate_monomial_zero {ι κ : Type*} [Fintype κ] [DecidableEq ι] (l r : κ → ι) (w : κ → ℚ)
    (xs : List ι) (n : ℕ) (hn : xs.length < n) :
    ((heatD l r w)^[n]) (lift (monList xs)) = 0 := by
  induction xs generalizing n with
  | nil =>
    cases n with
    | zero => simp at hn
    | succ n =>
      induction n with
      | zero => simp [monList,heatD,pairD,meanD]
      | succ n ih =>
        rw [Function.iterate_succ_apply',ih (by simp),heatD_zero]
  | cons i xs ih =>
    cases n with
    | zero => simp at hn
    | succ n =>
      have hn1 : xs.length < n := by simp at hn; omega
      have hn2 : xs.length < n+1 := by omega
      rw [show lift (κ:=κ) (monList (i::xs)) = X (Sum.inl i) * lift (monList xs) by simp [monList,lift]]
      rw [iterate_mean_mul,ih (n+1) hn2,ih n hn1,crossD_zero,mul_zero,mul_zero,add_zero]

theorem transform_stable_monomial {ι κ : Type*} [Fintype κ] [DecidableEq ι]
    (l r : κ → ι) (w : κ → ℚ) (xs : List ι) (N : ℕ) (hN : xs.length ≤ N) :
    heatTransform l r w (N+1) (monList xs) = heatTransform l r w N (monList xs) := by
  unfold heatTransform
  rw [Finset.sum_range_succ,iterate_monomial_zero l r w xs (N+1) (by omega),mul_zero,add_zero]

theorem crossD_iterate {ι κ : Type*} [Fintype κ] [DecidableEq ι] (l r : κ → ι) (w : κ → ℚ)
    (i : ι) (n : ℕ) (p : P ι κ) :
    crossD l r w i (((heatD l r w)^[n]) p) = ((heatD l r w)^[n]) (crossD l r w i p) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [Function.iterate_succ_apply',crossD_heatD,ih]

theorem crossD_C_mul {ι κ : Type*} [Fintype κ] [DecidableEq ι] (l r : κ → ι) (w : κ → ℚ)
    (i : ι) (v : ℚ) (p : P ι κ) :
    crossD l r w i (C v*p) = C v * crossD l r w i p := by
  unfold crossD meanD
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  simp only [pderiv_C_mul]
  split_ifs <;> (try simp) <;> ring

theorem crossD_add {ι κ : Type*} [Fintype κ] [DecidableEq ι] (l r : κ → ι) (w : κ → ℚ)
    (i : ι) (p q : P ι κ) :
    crossD l r w i (p+q) = crossD l r w i p + crossD l r w i q := by
  unfold crossD meanD
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro k _
  simp only [map_add]
  split_ifs <;> (try simp) <;> ring

theorem crossD_sum {ι κ τ : Type*} [Fintype κ] [DecidableEq ι] (l r : κ → ι) (w : κ → ℚ)
    (i : ι) (s : Finset τ) (p : τ → P ι κ) :
    crossD l r w i (∑ a ∈ s,p a) = ∑ a ∈ s, crossD l r w i (p a) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [crossD_zero]
  | insert a s ha ih => simp [Finset.sum_insert ha,crossD_add,ih]

theorem transform_mean_mul {ι κ : Type*} [Fintype κ] [DecidableEq ι] (l r : κ → ι) (w : κ → ℚ)
    (i : ι) (N : ℕ) (p : M ι) :
    heatTransform l r w (N+1) (X i*p) =
      X (Sum.inl i)*heatTransform l r w (N+1) p +
         crossD l r w i (heatTransform l r w N p) := by
  let f (n : ℕ) := C (1/(n.factorial:ℚ)) * ((heatD l r w)^[n]) (lift (X i*p))
  let g (n : ℕ) := X (Sum.inl i)*(C (1/(n.factorial:ℚ)) * ((heatD l r w)^[n]) (lift p))
  let h (n : ℕ) := crossD l r w i (C (1/(n.factorial:ℚ)) * ((heatD l r w)^[n]) (lift p))
  have h0 : f 0 = g 0 := by simp [f,g,lift]
  have hs : ∀ n, f (n+1) = g (n+1) + h n := by
    intro n
    change C (1/((n+1).factorial:ℚ))*((heatD l r w)^[n+1]) (lift (X i*p)) =
      X (Sum.inl i)*(C (1/((n+1).factorial:ℚ))*((heatD l r w)^[n+1]) (lift p)) +
      crossD l r w i (C (1/(n.factorial:ℚ))*((heatD l r w)^[n]) (lift p))
    rw [show lift (κ:=κ) (X i*p) = X (Sum.inl i)*lift p by simp [lift],
      iterate_mean_mul,mul_add,crossD_C_mul]
    have hh : (1/((n+1).factorial:ℚ)) * (↑(n+1):ℚ) = 1/(n.factorial:ℚ) := by
      rw [Nat.factorial_succ]
      push_cast
      have hs : (n:ℚ)+1 ≠ 0 := by positivity
      have hf : (n.factorial:ℚ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero n
      field_simp
    rw [← mul_assoc (C (1/((n+1).factorial:ℚ))) (C ((n+1:ℕ):ℚ)),← map_mul,hh]
    ring
  unfold heatTransform
  rw [Finset.mul_sum,crossD_sum]
  change (∑ n ∈ Finset.range (N+1+1), f n) =
      (∑ n ∈ Finset.range (N+1+1), g n) + (∑ n ∈ Finset.range (N+1), h n)
  rw [Finset.sum_range_succ' f (N+1), Finset.sum_range_succ' g (N+1)]
  simp_rw [hs,Finset.sum_add_distrib,h0]
  abel

theorem monList_erase_mul {ι : Type*} [DecidableEq ι] (xs : List ι) (i : ι)
    (hi : i ∈ xs) : monList xs = X i * monList (xs.erase i) := by
  have hp := (List.perm_cons_erase hi).map (fun i : ι => (X i : M ι))
  simpa [monList] using hp.prod_eq

theorem pderiv_monList {ι : Type*} [DecidableEq ι] (i : ι) (xs : List ι) :
    pderiv i (monList xs) = C (xs.count i : ℚ) * monList (xs.erase i) := by
  induction xs with
  | nil => simp [monList]
  | cons a xs ih =>
    rw [show monList (a::xs) = X a * monList xs by simp [monList],pderiv_mul,ih]
    by_cases h : a=i
    · subst a
      simp only [pderiv_X_self,one_mul,List.count_cons,beq_self_eq_true,ite_true,
        List.erase_cons_head,Nat.cast_add,Nat.cast_one,map_add,map_one]
      by_cases hm : i ∈ xs
      · have he := monList_erase_mul xs i hm
        rw [show X i * (C (xs.count i:ℚ) * monList (xs.erase i)) =
            C (xs.count i:ℚ)*monList xs by rw [he]; ring]
        ring
      · rw [List.count_eq_zero_of_not_mem hm]
        simp
    · rw [pderiv_X_of_ne h]
      simp [List.count_cons,List.erase_cons,h,monList]
      ring

theorem transform_C_mul {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ)
    (N : ℕ) (v : ℚ) (p : M ι) :
    heatTransform l r w N (C v*p) = C v * heatTransform l r w N p := by
  unfold heatTransform
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro n _
  rw [map_mul,show lift (κ:=κ) (C v) = C v by simp [lift],iterate_C_mul]
  ring

def momentList {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ) (xs : List ι) :=
    heatTransform l r w xs.length (monList xs)

theorem transform_eq_momentList {ι κ : Type*} [Fintype κ] [DecidableEq ι]
    (l r : κ → ι) (w : κ → ℚ) (xs : List ι) (N : ℕ) (hN : xs.length ≤ N) :
    heatTransform l r w N (monList xs) = momentList l r w xs := by
  induction N, hN using Nat.le_induction with
  | base => rfl
  | succ N hN ih => rw [transform_stable_monomial _ _ _ _ _ hN,ih]

theorem mean_momentList {ι κ : Type*} [Fintype κ] [DecidableEq ι]
    (l r : κ → ι) (w : κ → ℚ) (xs : List ι) (i : ι) :
    meanD i (momentList l r w xs) = C (xs.count i:ℚ) * momentList l r w (xs.erase i) := by
  unfold momentList
  rw [mean_transform,pderiv_monList,transform_C_mul]
  exact congrArg (fun p => C (xs.count i:ℚ)*p)
    (transform_eq_momentList l r w (xs.erase i) xs.length List.length_erase_le)

theorem momentList_nil {ι κ : Type*} [Fintype κ] (l r : κ → ι) (w : κ → ℚ) :
    momentList l r w [] = 1 := by simp [momentList,monList,heatTransform]

theorem momentList_cons {ι κ : Type*} [Fintype κ] [DecidableEq ι]
    (l r : κ → ι) (w : κ → ℚ) (xs : List ι) (i : ι) :
    momentList l r w (i::xs) = X (Sum.inl i)*momentList l r w xs +
        crossD l r w i (momentList l r w xs) := by
  rw [show momentList l r w (i::xs) =
    heatTransform l r w (xs.length+1) (X i*monList xs) by simp [momentList,monList]]
  rw [transform_mean_mul,transform_stable_monomial _ _ _ _ _ (le_refl _)]
  rfl

def SymPair (ι : Type*) [LE ι] := {p : ι×ι // p.1 ≤ p.2}
instance {ι : Type*} [Fintype ι] [LinearOrder ι] : Fintype (SymPair ι) :=
  inferInstanceAs (Fintype {p : ι×ι // p.1 ≤ p.2})
def leftCoord {ι : Type*} [LE ι] (p : SymPair ι) : ι := p.val.1
def rightCoord {ι : Type*} [LE ι] (p : SymPair ι) : ι := p.val.2
def symWeight {ι : Type*} [LinearOrder ι] (p : SymPair ι) : ℚ :=
  if leftCoord p = rightCoord p then 1/2 else 1

def gaussianMoment {ι : Type*} [Fintype ι] [LinearOrder ι] (xs : List ι) : P ι (SymPair ι) :=
    momentList leftCoord rightCoord symWeight xs

theorem gaussian_mean_deriv {ι : Type*} [Fintype ι] [LinearOrder ι]
    (xs : List ι) (i : ι) :
    meanD i (gaussianMoment xs) = C (xs.count i:ℚ) * gaussianMoment (xs.erase i) :=
  mean_momentList _ _ _ _ _

theorem gaussian_recurrence {ι : Type*} [Fintype ι] [LinearOrder ι]
    (xs : List ι) (i : ι) :
    gaussianMoment (i::xs) = X (Sum.inl i)*gaussianMoment xs +
      ∑ k : SymPair ι, X (Sum.inr k) * (C (symWeight k) *
        ((if leftCoord k=i then C (xs.count (rightCoord k):ℚ)*gaussianMoment (xs.erase (rightCoord k)) else 0) +
         (if rightCoord k=i then C (xs.count (leftCoord k):ℚ)*gaussianMoment (xs.erase (leftCoord k)) else 0))) := by
  rw [show gaussianMoment (i::xs) = X (Sum.inl i)*gaussianMoment xs +
    crossD leftCoord rightCoord symWeight i (gaussianMoment xs) from momentList_cons _ _ _ _ _]
  simp only [crossD,gaussian_mean_deriv]

theorem gaussian_zero_value {ι : Type*} [Fintype ι] [LinearOrder ι] (xs : List ι) :
    atZero (gaussianMoment xs) = monList xs := atZero_transform _ _ _ _ _

theorem gaussian_zero_mean {ι : Type*} [Fintype ι] [LinearOrder ι] (xs : List ι) (i : ι) :
    atZero (meanD i (gaussianMoment xs)) = pderiv i (monList xs) := atZero_mean_transform _ _ _ _ _ _

theorem gaussian_zero_cov {ι : Type*} [Fintype ι] [LinearOrder ι] (xs : List ι) (k : SymPair ι) :
    atZero (covD k (gaussianMoment xs)) =
      C (symWeight k) * pderiv (leftCoord k) (pderiv (rightCoord k) (monList xs)) := by
  cases xs with
  | nil => simp [gaussianMoment,momentList_nil,covD,monList,pderiv_one]
  | cons i xs =>
    exact atZero_cov_transform _ _ _ _ (by simp) _ _

theorem gaussian_nil {ι : Type*} [Fintype ι] [LinearOrder ι] :
    gaussianMoment ([] : List ι) = 1 := momentList_nil _ _ _

theorem gaussian_cov_deriv {ι : Type*} [Fintype ι] [LinearOrder ι]
    (xs : List ι) (k : SymPair ι) :
    covD k (gaussianMoment xs) = C (symWeight k) *
      C (xs.count (rightCoord k):ℚ) * C ((xs.erase (rightCoord k)).count (leftCoord k):ℚ) *
      gaussianMoment ((xs.erase (rightCoord k)).erase (leftCoord k)) := by
  cases xs with
  | nil =>
    simp [gaussian_nil,covD,pderiv_one]
  | cons i xs =>
    let ys := i::xs
    change covD k (heatTransform leftCoord rightCoord symWeight (xs.length+1) (monList ys)) = _
    rw [cov_transform_succ,pderiv_monList,pderiv_C_mul,pderiv_monList,
      transform_C_mul,transform_C_mul]
    by_cases hz : rightCoord k ∈ ys
    · have hl : ((ys.erase (rightCoord k)).erase (leftCoord k)).length ≤ xs.length := by
        have h1 := List.length_erase_of_mem hz
        have h2 := List.length_erase_le (a:=leftCoord k) (l:=ys.erase (rightCoord k))
        have hylen : ys.length = xs.length+1 := rfl
        omega
      rw [transform_eq_momentList _ _ _ _ _ hl]
      change _ = C (symWeight k) * C (ys.count (rightCoord k):ℚ) *
        C ((ys.erase (rightCoord k)).count (leftCoord k):ℚ) *
        momentList leftCoord rightCoord symWeight ((ys.erase (rightCoord k)).erase (leftCoord k))
      ring
    · have hc := List.count_eq_zero_of_not_mem hz
      rw [hc]
      simp

def GaussianTransform {ι : Type*} [Fintype ι] [LinearOrder ι] (N : ℕ) (f : M ι) :
    P ι (SymPair ι) := heatTransform leftCoord rightCoord symWeight N f

theorem jet_kernel {ι : Type*} [Fintype ι] [LinearOrder ι] (N : ℕ) (hN : 1≤N)
    (f : M ι) (μ : ι→ℚ) :
    ((MvPolynomial.eval μ) (atZero (GaussianTransform N f)) = 0 ∧
     (∀ i, (MvPolynomial.eval μ) (atZero (meanD i (GaussianTransform N f))) = 0) ∧
     (∀ k : SymPair ι, (MvPolynomial.eval μ) (atZero (covD k (GaussianTransform N f))) = 0)) ↔
    ((MvPolynomial.eval μ) f = 0 ∧
      (∀ i, (MvPolynomial.eval μ) (pderiv i f) = 0) ∧
      (∀ i j, (MvPolynomial.eval μ) (pderiv i (pderiv j f)) = 0)) := by
  simp only [GaussianTransform,atZero_transform,atZero_mean_transform,atZero_cov_transform _ _ _ _ hN,
    map_mul,eval_C,mul_eq_zero]
  have hn (k : SymPair ι) : symWeight k ≠ 0 := by
    unfold symWeight
    split_ifs <;> norm_num
  constructor
  · rintro ⟨h0,h1,h2⟩
    refine ⟨h0,h1,?_⟩
    intro i j
    by_cases h : i ≤ j
    · exact (h2 ⟨(i,j),h⟩).resolve_left (hn _)
    · have hji : j ≤ i := le_of_lt (lt_of_not_ge h)
      rw [partial_comm i j]
      exact (h2 ⟨(j,i),hji⟩).resolve_left (hn _)
  · rintro ⟨h0,h1,h2⟩
    exact ⟨h0,h1,fun k => Or.inr (h2 (leftCoord k) (rightCoord k))⟩

theorem jet_kernel_basechange {ι K : Type*} [Fintype ι] [LinearOrder ι]
    [Field K] [CharZero K] [Algebra ℚ K] (N : ℕ) (hN : 1≤N)
    (f : M ι) (μ : ι→K) :
    ((MvPolynomial.eval₂Hom (algebraMap ℚ K) μ) (atZero (GaussianTransform N f)) = 0 ∧
     (∀ i, (MvPolynomial.eval₂Hom (algebraMap ℚ K) μ) (atZero (meanD i (GaussianTransform N f))) = 0) ∧
     (∀ k : SymPair ι, (MvPolynomial.eval₂Hom (algebraMap ℚ K) μ) (atZero (covD k (GaussianTransform N f))) = 0)) ↔
    ((MvPolynomial.eval₂Hom (algebraMap ℚ K) μ) f = 0 ∧
      (∀ i, (MvPolynomial.eval₂Hom (algebraMap ℚ K) μ) (pderiv i f) = 0) ∧
      (∀ i j, (MvPolynomial.eval₂Hom (algebraMap ℚ K) μ) (pderiv i (pderiv j f)) = 0)) := by
  simp only [GaussianTransform,atZero_transform,atZero_mean_transform,atZero_cov_transform _ _ _ _ hN,
    map_mul,eval₂Hom_C,mul_eq_zero]
  have hn (k : SymPair ι) : algebraMap ℚ K (symWeight k) ≠ 0 := by
    unfold symWeight
    split_ifs <;> norm_num
  constructor
  · rintro ⟨h0,h1,h2⟩
    refine ⟨h0,h1,?_⟩
    intro i j
    by_cases h : i ≤ j
    · exact (h2 ⟨(i,j),h⟩).resolve_left (hn _)
    · have hji : j ≤ i := le_of_lt (lt_of_not_ge h)
      rw [partial_comm i j]
      exact (h2 ⟨(j,i),hji⟩).resolve_left (hn _)
  · rintro ⟨h0,h1,h2⟩
    exact ⟨h0,h1,fun k => Or.inr (h2 (leftCoord k) (rightCoord k))⟩

end GaussianJets
#print axioms GaussianJets.atZero_lift
#print axioms GaussianJets.atZero_meanDeriv
#print axioms GaussianJets.covDeriv_lift
#print axioms GaussianJets.partial_comm
#print axioms GaussianJets.atZero_heatD
#print axioms GaussianJets.covD_heatD
#print axioms GaussianJets.atZero_covD_heatD
#print axioms GaussianJets.atZero_meanD
#print axioms GaussianJets.atZero_transform
#print axioms GaussianJets.atZero_mean_transform
#print axioms GaussianJets.atZero_cov_transform
#print axioms GaussianJets.heatD_C_mul
#print axioms GaussianJets.meanD_heatD
#print axioms GaussianJets.pairD_heatD
#print axioms GaussianJets.meanD_iterate
#print axioms GaussianJets.pairD_iterate
#print axioms GaussianJets.iterate_C_mul
#print axioms GaussianJets.covD_iterate_lift
#print axioms GaussianJets.mean_transform
#print axioms GaussianJets.cov_transform_succ
#print axioms GaussianJets.heatD_add
#print axioms GaussianJets.heatD_cov_mul
#print axioms GaussianJets.heatD_sum
#print axioms GaussianJets.crossD_heatD
#print axioms GaussianJets.heatD_mean_mul
#print axioms GaussianJets.iterate_mean_mul
#print axioms GaussianJets.heatD_zero
#print axioms GaussianJets.crossD_zero
#print axioms GaussianJets.iterate_monomial_zero
#print axioms GaussianJets.transform_stable_monomial
#print axioms GaussianJets.crossD_iterate
#print axioms GaussianJets.crossD_C_mul
#print axioms GaussianJets.crossD_add
#print axioms GaussianJets.crossD_sum
#print axioms GaussianJets.transform_mean_mul
#print axioms GaussianJets.monList_erase_mul
#print axioms GaussianJets.pderiv_monList
#print axioms GaussianJets.transform_C_mul
#print axioms GaussianJets.transform_eq_momentList
#print axioms GaussianJets.mean_momentList
#print axioms GaussianJets.momentList_nil
#print axioms GaussianJets.momentList_cons
#print axioms GaussianJets.gaussian_mean_deriv
#print axioms GaussianJets.gaussian_recurrence
#print axioms GaussianJets.gaussian_zero_value
#print axioms GaussianJets.gaussian_zero_mean
#print axioms GaussianJets.gaussian_zero_cov
#print axioms GaussianJets.gaussian_nil
#print axioms GaussianJets.gaussian_cov_deriv
#print axioms GaussianJets.jet_kernel
#print axioms GaussianJets.jet_kernel_basechange
