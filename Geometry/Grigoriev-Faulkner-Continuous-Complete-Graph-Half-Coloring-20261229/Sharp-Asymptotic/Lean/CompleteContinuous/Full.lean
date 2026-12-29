import Mathlib.Tactic
open Finset
namespace CompleteContinuous
noncomputable def e (u k : ℝ) := u*(u-1)/2+u*k
noncomputable def density (u k : ℝ) := e u k/(u+k-1)
theorem density_add_V (u k : ℝ) (hu : 0≤u) (hk : 0≤k) (hs : 2≤u+k) :
    density u k ≤ density (u+1) k := by
  unfold density e
  apply (div_le_div_iff₀ (by linarith : 0<u+k-1) (by linarith : 0<u+1+k-1)).2
  nlinarith [sq_nonneg k]
theorem density_add_C (u k : ℝ) (hu : 0≤u) (_hk : 0≤k) (hs : 2≤u+k)
    (h : u=0 ∨ 1≤u) :
    density u k ≤ density u (k+1) := by
  unfold density e
  apply (div_le_div_iff₀ (by linarith : 0<u+k-1) (by linarith : 0<u+(k+1)-1)).2
  rcases h with h|h
  · simp [h]
  · nlinarith [mul_nonneg hu (sub_nonneg.mpr h)]
theorem density_monotone_nat (u k U K : ℕ) (hu : u≤U) (hk : k≤K) (hs : 2≤u+k) :
    density u k≤density U K := by
  have hV : ∀ v : ℕ, u≤v → density u k≤density v k := by
    intro v hv
    induction v,hv using Nat.le_induction with
    | base => exact le_rfl
    | succ v hv ih =>
      apply le_trans ih
      push_cast
      apply density_add_V <;> try positivity
      exact_mod_cast (show 2≤v+k by omega)
  have hC : ∀ l : ℕ, k≤l → density U k≤density U l := by
    intro l hl
    induction l,hl using Nat.le_induction with
    | base => exact le_rfl
    | succ l hl ih =>
      apply le_trans ih
      push_cast
      apply density_add_C <;> try positivity
      · exact_mod_cast (show 2≤U+l by omega)
      · rcases Nat.eq_zero_or_pos U with h|h
        · exact Or.inl (by exact_mod_cast h)
        · exact Or.inr (by exact_mod_cast h)
  exact le_trans (hV U hu) (hC K hk)
theorem component_edge_bound (u k U K : ℕ) (hu : u≤U) (hk : k≤K) (hs : 2≤u+k) :
    e u k≤density U K*(u+k-1:ℝ) := by
  have h := density_monotone_nat u k U K hu hk hs
  unfold density at h
  have hpos : (2:ℝ)≤(u:ℝ)+k := by exact_mod_cast hs
  exact (div_le_iff₀ (by linarith : 0<(u:ℝ)+k-1)).mp h
theorem component_sum_bound {I : Type*} (S : Finset I) (u k : I → ℕ) (U K : ℕ)
    (hu : ∀ i∈S, u i≤U) (hk : ∀ i∈S, k i≤K) (hs : ∀ i∈S, 2≤u i+k i)
    (counts : I → ℕ) (hc : ∀ i∈S, (counts i:ℝ)≤e (u i) (k i)) :
    (∑ i∈S,(counts i:ℝ)) ≤ density U K*∑ i∈S,((u i:ℝ)+k i-1) := by
  rw [mul_sum]
  exact sum_le_sum (fun i hi => le_trans (hc i hi) (component_edge_bound _ _ _ _ (hu i hi) (hk i hi) (hs i hi)))
theorem eligible_colors_per_edge {V : Type*} {c : ℕ} (del : V → Fin c) (u v : V) :
    c-2 ≤ (univ.filter (fun i : Fin c => del u≠i ∧ del v≠i)).card := by
  have h : ∀ i : Fin c, (1:ℕ)≤
      (if del u≠i ∧ del v≠i then 1 else 0)+(if del u=i then 1 else 0)+(if del v=i then 1 else 0) := by
    intro i
    by_cases hu : del u=i <;> by_cases hv : del v=i <;> simp [hu,hv]
  have hs := sum_le_sum (fun i (_ : i∈(univ : Finset (Fin c))) => h i)
  rw [sum_add_distrib,sum_add_distrib,← card_filter] at hs
  simp at hs
  simp only [ne_eq]
  omega
theorem eligible_incidence {V : Type*} {c : ℕ} (del : V → Fin c) (T : Finset (V×V)) :
    (c-2)*T.card ≤ ∑ i : Fin c, (T.filter (fun e => del e.1≠i ∧ del e.2≠i)).card := by
  have h := sum_le_sum (fun e (_ : e∈T) => eligible_colors_per_edge del e.1 e.2)
  simp only [sum_const,nsmul_eq_mul] at h
  rw [mul_comm] at h
  simp_rw [card_filter] at h ⊢
  rw [sum_comm] at h
  exact h
theorem rank_union_condition {V : Type*} {c : ℕ} (del : V → Fin c) (T : Finset (V×V))
    (r : Fin c → ℕ) (M : ℕ)
    (hr : ∀ i, (T.filter (fun e => del e.1≠i ∧ del e.2≠i)).card≤r i)
    (hM : M≤(c-2)*T.card) :
    M≤∑ i,r i :=
  le_trans hM (le_trans (eligible_incidence del T) (sum_le_sum (fun i _ => hr i)))
noncomputable def alpha := Real.sqrt 2-1
theorem alpha_props : 0<alpha ∧ alpha<1 ∧ 2*alpha+alpha^2=1 := by
  have hs := Real.sq_sqrt (by norm_num : (0:ℝ)≤2)
  have hn := Real.sqrt_nonneg 2
  unfold alpha
  constructor
  · nlinarith
  constructor <;> nlinarith
noncomputable def Uexpr (n c : ℝ) := 2*(c-2)*(n-1)-n*(n-1)+c*(c-1)
theorem upper_candidate_identity (n : ℝ) :
    Uexpr n (alpha*n+4)=(5+5*alpha)*n+8 := by
  unfold Uexpr
  nlinarith [congrArg (fun x : ℝ => x*n^2) alpha_props.2.2]
theorem upper_candidate (n c : ℝ) (hn : 1≤n) (hc : alpha*n+4≤c) :
    0≤Uexpr n c := by
  have hα := alpha_props.1
  have hn0 : 0≤n := by linarith
  have hcn : 4≤alpha*n+4 := by nlinarith [mul_nonneg hα.le hn0]
  have hdiff : Uexpr n c-Uexpr n (alpha*n+4) =
      (c-(alpha*n+4))*(2*(n-1)+c+(alpha*n+4)-1) := by unfold Uexpr; ring
  have hnon := mul_nonneg (sub_nonneg.mpr hc)
    (show 0≤2*(n-1)+c+(alpha*n+4)-1 by linarith)
  have hbase : 0≤(5+5*alpha)*n+8 := by positivity
  rw [upper_candidate_identity] at hdiff
  linarith
theorem lower_candidate (n c : ℝ) (hn : 1≤n) (hc : 0≤c)
    (h : n*(n-1)≤2*c*n+c^2) :
    alpha*n-1≤c := by
  have hs := Real.sq_sqrt (by norm_num : (0:ℝ)≤2)
  have hsn := Real.sqrt_nonneg 2
  have hs1 : 1≤Real.sqrt 2 := by nlinarith
  have h1 : (Real.sqrt 2*n-1)^2≤2*n^2-n := by
    nlinarith [congrArg (fun x : ℝ => x*n^2) hs,
      mul_nonneg (show 0≤Real.sqrt 2-1 by linarith) (show 0≤n by linarith)]
  have h2 : 2*n^2-n≤(c+n)^2 := by nlinarith
  have hn' : 0≤Real.sqrt 2*n-1 := by nlinarith [mul_nonneg (show 0≤Real.sqrt 2-1 by linarith) (show 0≤n-1 by linarith)]
  have h3 := (sq_le_sq₀ hn' (show 0≤c+n by linarith)).mp (le_trans h1 h2)
  unfold alpha
  linarith
theorem ceiling_upper (n : ℕ) (hn : 10≤n) :
    let c := ⌈alpha*(n:ℝ)+4⌉₊
    2≤c ∧ c≤n ∧ 0≤Uexpr n c ∧ (c:ℝ)<alpha*n+5 := by
  dsimp
  have hα := alpha_props.1
  have hα' : alpha<1/2 := by
    nlinarith [alpha_props.2.2]
  have hn' : (10:ℝ)≤n := by exact_mod_cast hn
  have ht : 0≤alpha*(n:ℝ)+4 := by positivity
  have hceil := Nat.le_ceil (alpha*(n:ℝ)+4)
  have hceil' := Nat.ceil_lt_add_one ht
  have h2 : (2:ℝ)≤(⌈alpha*(n:ℝ)+4⌉₊:ℕ) := by
    nlinarith [mul_nonneg hα.le (show (0:ℝ)≤n by positivity)]
  have hn2 : (⌈alpha*(n:ℝ)+4⌉₊:ℝ)≤n := by
    nlinarith [mul_nonneg (show 0≤1/2-alpha by linarith) (show (0:ℝ)≤n by positivity)]
  exact ⟨by exact_mod_cast h2,by exact_mod_cast hn2,upper_candidate n _ (by linarith) hceil,by linarith⟩
theorem lower_from_count (n c k : ℝ) (hn : 1≤n) (hc : 0≤c) (hk : 0≤k) (hkc : k≤c)
    (h : n*(n-1)+2*k≤2*c*(n-1)+k*(k-1)) :
    alpha*n-1≤c := by
  apply lower_candidate n c hn hc
  nlinarith [mul_nonneg hk (sub_nonneg.mpr hkc),mul_nonneg hc (sub_nonneg.mpr hkc)]
end CompleteContinuous

#print axioms CompleteContinuous.density_add_V
#print axioms CompleteContinuous.density_add_C
#print axioms CompleteContinuous.density_monotone_nat
#print axioms CompleteContinuous.component_edge_bound
#print axioms CompleteContinuous.component_sum_bound
#print axioms CompleteContinuous.eligible_colors_per_edge
#print axioms CompleteContinuous.eligible_incidence
#print axioms CompleteContinuous.rank_union_condition
#print axioms CompleteContinuous.alpha_props
#print axioms CompleteContinuous.upper_candidate_identity
#print axioms CompleteContinuous.upper_candidate
#print axioms CompleteContinuous.lower_candidate
#print axioms CompleteContinuous.ceiling_upper
#print axioms CompleteContinuous.lower_from_count
