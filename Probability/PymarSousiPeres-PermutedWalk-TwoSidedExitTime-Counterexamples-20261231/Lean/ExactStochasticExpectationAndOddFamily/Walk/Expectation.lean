import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic
open scoped BigOperators Topology
open Filter
namespace Walk
noncomputable section
variable {S : Type*}

structure Model (S : Type*) where
  alive : S→Bool
  step : S→Bool→S

def next (W : Model S) (s : S) (b : Bool) : S := if W.alive s then W.step s b else s

def run (W : Model S) : S→List Bool→S
| s, [] => s
| s, b::bs => run W (next W s b) bs

def coinWords : ℕ→List (List Bool)
| 0 => [[]]
| t+1 => (coinWords t).map (false::·) ++ (coinWords t).map (true::·)

theorem coinWords_length (t : ℕ) : (coinWords t).length=2^t := by
  induction t with
  | zero => decide
  | succ t ih => simp [coinWords,ih,pow_succ];omega

theorem coinWords_nodup (t : ℕ) : (coinWords t).Nodup := by
  induction t with
  | zero => simp [coinWords]
  | succ t ih =>
    unfold coinWords
    apply List.nodup_append.mpr
    refine ⟨ih.map (by intro a b h;exact (List.cons.inj h).2),ih.map (by intro a b h;exact (List.cons.inj h).2),?_⟩
    intro x hx y hy hxy
    obtain ⟨a,_,ha⟩ := List.mem_map.mp hx
    obtain ⟨b,_,hb⟩ := List.mem_map.mp hy
    rw [←ha,←hb] at hxy
    cases hxy

theorem coinWords_all (t : ℕ) (bs : List Bool) : bs∈coinWords t↔bs.length=t := by
  induction t generalizing bs with
  | zero => simp [coinWords]
  | succ t ih =>
    cases bs with
    | nil => simp [coinWords]
    | cons b bs =>
      cases b <;> simp [coinWords,ih]

theorem run_absorb (W : Model S) {s : S} (h : W.alive s=false) (bs : List Bool) :
    run W s bs=s := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simpa [run,next,h] using ih

def aliveValue (W : Model S) (s : S) : ℝ := if W.alive s then 1 else 0

def averaging (W : Model S) (f : S→ℝ) (s : S) : ℝ :=
  if W.alive s then (f (W.step s false)+f (W.step s true))/2 else 0

def survival (W : Model S) : ℕ→S→ℝ
| 0 => aliveValue W
| t+1 => averaging W (survival W t)

def countAlive (W : Model S) (t : ℕ) (s : S) : ℕ :=
  (coinWords t).countP (fun bs=>W.alive (run W s bs))

theorem countAlive_absorb (W : Model S) (t : ℕ) {s : S} (h : W.alive s=false) :
    countAlive W t s=0 := by
  unfold countAlive
  apply List.countP_eq_zero.mpr
  intro bs _
  simp [run_absorb W h,h]

theorem countAlive_succ (W : Model S) (t : ℕ) (s : S) (h : W.alive s=true) :
    countAlive W (t+1) s=countAlive W t (W.step s false)+countAlive W t (W.step s true) := by
  simp [countAlive,coinWords,List.countP_append,List.countP_map,run,next,h,Function.comp_def]

theorem survival_exact (W : Model S) (t : ℕ) (s : S) :
    survival W t s=(countAlive W t s:ℝ)/2^t := by
  induction t generalizing s with
  | zero => cases h : W.alive s <;> simp [survival,aliveValue,countAlive,coinWords,run,h]
  | succ t ih =>
    cases h : W.alive s
    · simp [survival,averaging,h,countAlive_absorb W _ h]
    · rw [survival,averaging,if_pos (by simp [h]),countAlive_succ W t s h,ih,ih,Nat.cast_add,pow_succ]
      ring

theorem survival_nonnegative (W : Model S) (t : ℕ) (s : S) : 0≤survival W t s := by rw [survival_exact];positivity

def residual (W : Model S) (H : S→ℝ) : ℕ→S→ℝ
| 0 => H
| t+1 => averaging W (residual W H t)

def Dirichlet (W : Model S) (H : S→ℝ) : Prop :=
  ∀ s,H s=aliveValue W s+averaging W H s

theorem residual_nonnegative (W : Model S) (H : S→ℝ) (hH : ∀ s,0≤H s) (t : ℕ) (s : S) :
    0≤residual W H t s := by
  induction t generalizing s with
  | zero => exact hH s
  | succ t ih =>
    unfold residual averaging
    split
    · exact div_nonneg (add_nonneg (ih _) (ih _)) (by norm_num)
    · exact le_rfl

theorem residual_difference (W : Model S) {H : S→ℝ} (hD : Dirichlet W H) (t : ℕ) (s : S) :
    residual W H t s=survival W t s+residual W H (t+1) s := by
  induction t generalizing s with
  | zero => exact hD s
  | succ t ih =>
    change averaging W (residual W H t) s=averaging W (survival W t) s+averaging W (residual W H (t+1)) s
    unfold averaging
    split
    · rw [ih (W.step s false),ih (W.step s true)]
      ring
    · ring

theorem partial_sum_residual (W : Model S) {H : S→ℝ} (hD : Dirichlet W H) (t : ℕ) (s : S) :
    (∑ i∈Finset.range t,survival W i s)+residual W H t s=H s := by
  induction t with
  | zero => simp [residual]
  | succ t ih =>
    rw [Finset.sum_range_succ]
    linarith [residual_difference W hD t s]

theorem residual_bound (W : Model S) {H : S→ℝ} (hD : Dirichlet W H) {M : ℝ}
    (hM : ∀ s,H s≤M) (t : ℕ) (s : S) : residual W H t s≤M*survival W t s := by
  induction t generalizing s with
  | zero =>
    unfold residual survival aliveValue
    cases h : W.alive s
    · have he := hD s
      simp [aliveValue,averaging,h] at he
      simp [he]
    · simpa [h] using hM s
  | succ t ih =>
    unfold residual survival averaging
    split
    · linarith [ih (W.step s false),ih (W.step s true)]
    · simp

def expectation (W : Model S) (s : S) : ℝ := ∑' t,survival W t s

theorem expectation_certificate (W : Model S) {H : S→ℝ} (hD : Dirichlet W H)
    (hH : ∀ s,0≤H s) (hM : ∃ M : ℝ,∀ s,H s≤M) (s : S) :
    Summable (fun t=>survival W t s) ∧ expectation W s=H s := by
  obtain ⟨M,hM⟩ := hM
  have hsum : Summable (fun t=>survival W t s) :=
    summable_of_sum_range_le (fun t=>survival_nonnegative W t s) (fun t=>by linarith [partial_sum_residual W hD t s,residual_nonnegative W H hH t s])
  have ht0 : Tendsto (fun t=>M*survival W t s) atTop (𝓝 0) := by
    simpa using tendsto_const_nhds.mul hsum.tendsto_atTop_zero
  have hr0 : Tendsto (fun t=>residual W H t s) atTop (𝓝 0) :=
    squeeze_zero (fun t=>residual_nonnegative W H hH t s) (fun t=>residual_bound W hD hM t s) ht0
  have he := hsum.hasSum.tendsto_sum_nat.add hr0
  have he' : Tendsto (fun t=>(∑ i∈Finset.range t,survival W i s)+residual W H t s) atTop (𝓝 (H s)) := by
    simp_rw [partial_sum_residual W hD]
    exact tendsto_const_nhds
  exact ⟨hsum,by simpa [expectation] using tendsto_nhds_unique he he'⟩

theorem finite_expectation_certificate [Fintype S] (W : Model S) {H : S→ℝ}
    (hD : Dirichlet W H) (hH : ∀ s,0≤H s) (s : S) :
    Summable (fun t=>survival W t s) ∧ expectation W s=H s := by
  classical
  apply expectation_certificate W hD hH _ s
  refine ⟨∑ s : S,H s,?_⟩
  intro x
  exact Finset.single_le_sum (fun i _=>hH i) (Finset.mem_univ x)

theorem expectation_unique_nonnegative [Fintype S] (W : Model S) {H G : S→ℝ}
    (hH : Dirichlet W H) (hG : Dirichlet W G) (hHp : ∀ s,0≤H s) (hGp : ∀ s,0≤G s) :
    H=G := by
  funext s
  exact ((finite_expectation_certificate W hH hHp s).2).symm.trans (finite_expectation_certificate W hG hGp s).2

end
end Walk

#print axioms Walk.Model
#print axioms Walk.next
#print axioms Walk.run
#print axioms Walk.coinWords
#print axioms Walk.coinWords_length
#print axioms Walk.coinWords_nodup
#print axioms Walk.coinWords_all
#print axioms Walk.run_absorb
#print axioms Walk.aliveValue
#print axioms Walk.averaging
#print axioms Walk.survival
#print axioms Walk.countAlive
#print axioms Walk.countAlive_absorb
#print axioms Walk.countAlive_succ
#print axioms Walk.survival_exact
#print axioms Walk.survival_nonnegative
#print axioms Walk.residual
#print axioms Walk.Dirichlet
#print axioms Walk.residual_nonnegative
#print axioms Walk.residual_difference
#print axioms Walk.partial_sum_residual
#print axioms Walk.residual_bound
#print axioms Walk.expectation
#print axioms Walk.expectation_certificate
#print axioms Walk.finite_expectation_certificate
#print axioms Walk.expectation_unique_nonnegative
