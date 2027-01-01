import RoundedLog
namespace PerfectOrder
open Finset
variable {V:Type*} [Fintype V] [DecidableEq V]
def roundedRounds (n L:ℕ) : ℕ := 128*n^3*L
def replicationSize (n:ℕ) : ℕ:=8*n^3
theorem rounded_process_coverage (G:SimpleGraph V) (α L:ℕ) (hn:0<Fintype.card V) (ha:0<α)
    (han:α≤Fintype.card V) (hL:0<L) (hbin:Fintype.card V+1≤2^L)
    (color:V→Fin α) (hc:∀ j,clique G (fiber α color j)) (C:ℕ→Finset V)
    (hmax:∀ t S,clique G S→∑ v∈S,roundedWeight (replicationSize (Fintype.card V))
      (∑ v,integerWeight C (8*Fintype.card V) t v) (integerWeight C (8*Fintype.card V) t) v≤
      ∑ v∈C t,roundedWeight (replicationSize (Fintype.card V))
      (∑ v,integerWeight C (8*Fintype.card V) t v) (integerWeight C (8*Fintype.card V) t) v)
    (v:V) :
    0<hits C (roundedRounds (Fintype.card V) L) v ∧
    roundedRounds (Fintype.card V) L<(α+1)*hits C (roundedRounds (Fintype.card V) L) v := by
  let n:=Fintype.card V
  let b:=8*n
  let M:=replicationSize n
  let T:=roundedRounds n L
  let d:ℝ:=1/(b:ℝ)
  let a:ℝ:=1/(α:ℝ)-(n:ℝ)/M
  have hn' : 1≤(n:ℝ):=by exact_mod_cast hn
  have ha' : 1≤(α:ℝ):=by exact_mod_cast ha
  have hba : 2≤b:=by dsimp [b,n]; omega
  have hM : 0<M:=by dsimp [M,replicationSize]; positivity
  have hb' : 2≤(b:ℝ):=by exact_mod_cast hba
  have hd:0<d:=by dsimp [d]; positivity
  have hd1:d<1:=by dsimp [d]; rw [div_lt_one (by positivity)]; linarith
  have ha1:a≤1 := by
    have hh : (1/(α:ℝ))≤1:=by rw [div_le_one (by positivity)]; linarith
    have hnon : 0≤(n:ℝ)/M := by positivity
    dsimp [a]; linarith
  have hRate : 0<1-d*a := by
    have hh':d*a≤d:=by nlinarith
    linarith
  have hmass := rounded_process_mass G α ha color hc C b M hba hM hn hmax
  have hP := potential_bound C d a hd.le hRate.le hmass T
  have hq := (normalized_le_potential C d hd1.le T v).trans hP
  have hB := coverage_from_potential (n:ℝ) d a T (hits C T v) hn' hd hd1 hRate hq
  have hlog:=log_le_binary_bound n L hn hbin
  have haeq : a=1/(α:ℝ)-1/(8*(n:ℝ)^2) := by
    dsimp [a,M,replicationSize]
    push_cast
    field_simp
  rw [haeq] at hB
  have hB' : (hits C T v:ℝ)*(1/(8*(n:ℝ)))≥
      (128*(n:ℝ)^3*L)*(1/(8*(n:ℝ)))*(1/(α:ℝ)-1/(8*(n:ℝ)^2))*(1-1/(8*(n:ℝ)))-Real.log n := by
    simpa [T,roundedRounds,d,b,Nat.cast_mul,Nat.cast_pow] using hB
  have hr := rounded_log_coverage (n:ℝ) (α:ℝ) (L:ℝ) (hits C T v) hn' ha'
    (by exact_mod_cast han) (by positivity) hlog hB'
  have hr' : (T:ℝ)*(1-5/(16*(n:ℝ)))≤(hits C T v:ℝ)*α := by
    simpa [T,roundedRounds,Nat.cast_mul,Nat.cast_pow] using hr
  exact rounded_coverage_round n α T _ hn han (by dsimp [T,roundedRounds]; positivity) hr'
theorem rounded_algorithm_value (G:SimpleGraph V) (α L:ℕ) (hn:0<Fintype.card V) (ha:0<α)
    (han:α≤Fintype.card V) (hL:0<L) (hbin:Fintype.card V+1≤2^L)
    (color:V→Fin α) (hc:∀ j,clique G (fiber α color j)) (C:ℕ→Finset V)
    (hC:∀ t,clique G (C t))
    (hmax:∀ t S,clique G S→∑ v∈S,roundedWeight (replicationSize (Fintype.card V))
      (∑ v,integerWeight C (8*Fintype.card V) t v) (integerWeight C (8*Fintype.card V) t) v≤
      ∑ v∈C t,roundedWeight (replicationSize (Fintype.card V))
      (∑ v,integerWeight C (8*Fintype.card V) t v) (integerWeight C (8*Fintype.card V) t) v)
    (S:Finset V) (hs:stable G S) (hsα:S.card=α) :
    ∃ h:ℕ,0<h ∧ (∀ v,h≤hits C (roundedRounds (Fintype.card V) L) v) ∧
      (∃ v,h=hits C (roundedRounds (Fintype.card V) L) v) ∧
      roundedRounds (Fintype.card V) L/h=α ∧
      ∀ A:Finset V,stable G A→A.card≤α := by
  let T:=roundedRounds (Fintype.card V) L
  classical
  letI : Nonempty V:=Fintype.card_pos_iff.mp hn
  obtain ⟨v,hv,hmin⟩:=Finset.exists_min_image univ (hits C T) univ_nonempty
  have hcov:=rounded_process_coverage G α L hn ha han hL hbin color hc C hmax v
  have hh:∀ x,hits C T v≤hits C T x:=fun x=>hmin x (mem_univ x)
  have ho:=certificate_optimal G C T (hits C T v) (fun t _=>hC t) hh hcov.1 S hs (by rw [hsα]; exact hcov.2)
  exact ⟨hits C T v,hcov.1,hh,⟨v,rfl⟩,ho.2.trans hsα,fun A hA=>(ho.1 A hA).trans_eq hsα⟩
end PerfectOrder

#print axioms PerfectOrder.roundedRounds
#print axioms PerfectOrder.replicationSize
#print axioms PerfectOrder.rounded_process_coverage
#print axioms PerfectOrder.rounded_algorithm_value
