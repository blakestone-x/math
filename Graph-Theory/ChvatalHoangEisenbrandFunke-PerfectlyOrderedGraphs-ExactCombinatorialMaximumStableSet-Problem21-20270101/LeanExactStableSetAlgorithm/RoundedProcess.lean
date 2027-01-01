import Rounding
namespace PerfectOrder
open Finset
variable {V:Type*} [Fintype V] [DecidableEq V]
theorem normalized_potential_pos (C:ℕ→Finset V) (d:ℝ) (hd:d<1) (t:ℕ) (hn:0<Fintype.card V) :
    0<potential C d t := by
  letI : Nonempty V:=Fintype.card_pos_iff.mp hn
  obtain ⟨v⟩ := ‹Nonempty V›
  exact (show 0<normalized C d t v from pow_pos (by linarith) _).trans_le (normalized_le_potential C d hd.le t v)
theorem relative_normalized (C:ℕ→Finset V) (b:ℕ) (hb:2≤b) (t:ℕ) (S:Finset V)
    (hn:0<Fintype.card V) :
    relativeMass (∑ v,integerWeight C b t v) (integerWeight C b t) S =
      mass (normalized C (1/(b:ℝ)) t) S / potential C (1/(b:ℝ)) t := by
  have hQ : 0<potential C (1/(b:ℝ)) t := normalized_potential_pos C _ (by
    rw [div_lt_one (by positivity)]
    exact_mod_cast (show 1<b by omega)) t hn
  have hb':(b:ℝ)≠0:=by positivity
  unfold relativeMass potential mass
  rw [←sum_div]
  push_cast
  simp_rw [integerWeight_normalization C b hb,←mul_sum]
  field_simp [hb',ne_of_gt hQ]
theorem rounded_process_mass (G:SimpleGraph V) (α:ℕ) (ha:0<α) (color:V→Fin α)
    (hc:∀ j,clique G (fiber α color j)) (C:ℕ→Finset V) (b M:ℕ)
    (hb:2≤b) (hM:0<M) (hn:0<Fintype.card V)
    (hmax:∀ t S,clique G S→∑ v∈S,roundedWeight M (∑ v,integerWeight C b t v) (integerWeight C b t) v≤
      ∑ v∈C t,roundedWeight M (∑ v,integerWeight C b t v) (integerWeight C b t) v) :
    ∀ t,(1/(α:ℝ)-(Fintype.card V:ℝ)/M)*potential C (1/(b:ℝ)) t≤mass (normalized C (1/(b:ℝ)) t) (C t) := by
  intro t
  let Q:=potential C (1/(b:ℝ)) t
  let w:=normalized C (1/(b:ℝ)) t
  have hQ:0<Q := normalized_potential_pos C _ (by
    rw [div_lt_one (by positivity)]
    exact_mod_cast (show 1<b by omega)) t hn
  let U:=∑ v,integerWeight C b t v
  have hU:0<U := by
    letI : Nonempty V:=Fintype.card_pos_iff.mp hn
    obtain ⟨v⟩ := ‹Nonempty V›
    exact (integerWeight_pos C b hb t v).trans_le (single_le_sum (fun _ _=>Nat.zero_le _) (mem_univ v))
  have hD : ∀ j,mass w (fiber α color j)/Q-(Fintype.card V:ℝ)/M≤mass w (C t)/Q := by
    intro j
    have hh:=rounded_max_loss G M U hM hU (integerWeight C b t) (C t) (fiber α color j) (hc j) (hmax t)
    rw [relative_normalized C b hb t _ hn,relative_normalized C b hb t _ hn] at hh
    exact hh
  have hh:∀ j,mass w (fiber α color j)≤mass w (C t)+(Fintype.card V:ℝ)/M*Q := by
    intro j
    have hq:=hD j
    have hq':mass w (fiber α color j)/Q≤(mass w (C t)+(Fintype.card V:ℝ)/M*Q)/Q := by
      rw [add_div,mul_div_cancel_right₀ _ hQ.ne']
      linarith
    exact (div_le_div_iff_of_pos_right hQ).mp hq'
  have hs:∑ j,mass w (fiber α color j)≤∑ _:Fin α,(mass w (C t)+(Fintype.card V:ℝ)/M*Q) :=
    sum_le_sum (fun j _=>hh j)
  rw [fiber_mass_sum] at hs
  simp only [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul] at hs
  change Q≤(α:ℝ)*(mass w (C t)+(Fintype.card V:ℝ)/M*Q) at hs
  change (1/(α:ℝ)-(Fintype.card V:ℝ)/M)*Q≤mass w (C t)
  have ha':0<(α:ℝ):=by positivity
  have hdiv:Q/(α:ℝ)≤mass w (C t)+(Fintype.card V:ℝ)/M*Q:=(div_le_iff₀ ha').mpr (by simpa [mul_comm] using hs)
  rw [sub_mul,one_div,mul_comm (α:ℝ)⁻¹,←div_eq_mul_inv]
  linarith
end PerfectOrder

#print axioms PerfectOrder.normalized_potential_pos
#print axioms PerfectOrder.relative_normalized
#print axioms PerfectOrder.rounded_process_mass
