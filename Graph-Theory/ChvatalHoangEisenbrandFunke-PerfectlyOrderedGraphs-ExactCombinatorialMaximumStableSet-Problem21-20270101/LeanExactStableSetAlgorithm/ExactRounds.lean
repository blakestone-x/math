import LogBounds
namespace PerfectOrder
open Finset
theorem log_le_binary_bound (n L:ℕ) (hn:0<n) (hL:n+1≤2^L) : Real.log n≤L := by
  have hn' : 0<(n:ℝ):=by positivity
  have h : (n:ℝ)≤(2:ℝ)^L := by
    exact_mod_cast (show n≤2^L by omega)
  have hh:=Real.log_le_log hn' h
  rw [Real.log_pow] at hh
  have h2 : Real.log 2≤1 := by
    have hf:=Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)
    linarith
  exact hh.trans (by simpa using mul_le_mul_of_nonneg_left h2 (Nat.cast_nonneg L))
theorem exact_coverage_round (n α T h:ℕ) (hn:0<n) (han:α≤n) (hT:0<T)
    (hb:(T:ℝ)*(1-1/(4*(n:ℝ)))≤(h:ℝ)*α) :
    0<h ∧ T<(α+1)*h := by
  have hn' : 1≤(n:ℝ):=by exact_mod_cast hn
  have hna : (α:ℝ)≤n:=by exact_mod_cast han
  have hT' : 0<(T:ℝ):=by positivity
  have hk : 0<1-1/(4*(n:ℝ)) := by
    apply sub_pos.mpr
    rw [div_lt_one (by positivity)]
    linarith
  have hp : 0<h := by
    by_contra! hz
    have hz':h=0:=by omega
    rw [hz',Nat.cast_zero,zero_mul] at hb
    exact (not_le.mpr (mul_pos hT' hk)) hb
  refine ⟨hp,?_⟩
  by_contra! hbad
  have hbad' : ((α:ℝ)+1)*h≤T := by exact_mod_cast hbad
  have hmul:=mul_le_mul_of_nonneg_right hbad' hk.le
  have hgap : (α:ℝ)<((α:ℝ)+1)*(1-1/(4*(n:ℝ))) := by
    field_simp
    nlinarith
  have hm:=mul_lt_mul_of_pos_right hgap (show 0<(h:ℝ) by positivity)
  nlinarith
variable {V:Type*} [Fintype V] [DecidableEq V]
def rounds (n L:ℕ) : ℕ := 64*n^3*L
theorem exact_process_coverage (G:SimpleGraph V) (α L:ℕ) (hn:0<Fintype.card V) (ha:0<α)
    (han:α≤Fintype.card V) (hL:0<L) (hbin:Fintype.card V+1≤2^L)
    (color:V→Fin α) (hc:∀ j,clique G (fiber α color j)) (C:ℕ→Finset V)
    (hmax:∀ t S,clique G S→∑ v∈S,integerWeight C (8*Fintype.card V) t v≤∑ v∈C t,integerWeight C (8*Fintype.card V) t v)
    (v:V) :
    0<hits C (rounds (Fintype.card V) L) v ∧
    rounds (Fintype.card V) L<(α+1)*hits C (rounds (Fintype.card V) L) v := by
  let n:=Fintype.card V
  let b:=8*n
  let T:=rounds n L
  let d:ℝ:=1/(b:ℝ)
  have hn' : 1≤(n:ℝ):=by exact_mod_cast hn
  have ha' : 1≤(α:ℝ):=by exact_mod_cast ha
  have hba : 2≤b:=by dsimp [b,n]; omega
  have hb' : 2≤(b:ℝ):=by exact_mod_cast hba
  have hd:0<d:=by dsimp [d]; positivity
  have hd1:d<1:=by dsimp [d]; rw [div_lt_one (by positivity)]; linarith
  have hRate : 0<1-d*(1/(α:ℝ)) := by
    have hh : (1/(α:ℝ))≤1:=by rw [div_le_one (by positivity)]; linarith
    have hh':d*(1/(α:ℝ))≤d:=by nlinarith
    linarith
  have hmass := max_clique_mass_process G α ha color hc C b hba hmax
  have hP := potential_bound C d (1/(α:ℝ)) hd.le hRate.le hmass T
  have hq := (normalized_le_potential C d hd1.le T v).trans hP
  have hB := coverage_from_potential (n:ℝ) d (1/(α:ℝ)) T (hits C T v) hn' hd hd1 hRate hq
  have hlog:=log_le_binary_bound n L hn hbin
  have hB' : (hits C T v:ℝ)*(1/(8*(n:ℝ)))≥
      (64*(n:ℝ)^3*L)*(1/(8*(n:ℝ)))*(1/(α:ℝ))*(1-1/(8*(n:ℝ)))-Real.log n := by
    simpa [T,rounds,d,b,Nat.cast_mul,Nat.cast_pow] using hB
  have hr := exact_log_coverage (n:ℝ) (α:ℝ) (L:ℝ) (hits C T v) hn' ha'
    (by exact_mod_cast han) (by positivity) hlog hB'
  have hr' : (T:ℝ)*(1-1/(4*(n:ℝ)))≤(hits C T v:ℝ)*α := by
    simpa [T,rounds,Nat.cast_mul,Nat.cast_pow] using hr
  exact exact_coverage_round n α T _ hn han (by dsimp [T,rounds]; positivity) hr'
end PerfectOrder

#print axioms PerfectOrder.log_le_binary_bound
#print axioms PerfectOrder.exact_coverage_round
#print axioms PerfectOrder.rounds
#print axioms PerfectOrder.exact_process_coverage
