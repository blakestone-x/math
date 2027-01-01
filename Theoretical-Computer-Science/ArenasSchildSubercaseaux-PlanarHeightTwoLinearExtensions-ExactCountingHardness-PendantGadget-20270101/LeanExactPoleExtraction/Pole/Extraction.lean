import Pole.Value
import Pole.Counting
namespace Pole
noncomputable section
open Classical Finset Filter Topology
variable {U : Type*} [Fintype U] {n h : ℕ}
def continuation (S : Fin n→Finset U) (t : ℝ) : ℝ :=
  ∑ σ : Equiv.Perm (Fin n), ∑ J : Finset U,term S σ J t

def regularSum (S : Fin n→Finset U) (h : ℕ) (t : ℝ) : ℝ :=
  ∑ σ : Equiv.Perm (Fin n), ∑ J : Finset U,regularTerm S σ J h t

theorem finite_sum_cont {ι : Type*} (A : Finset ι) (f : ι→ℝ→ℝ)
    (hf : ∀ a∈A,ContinuousAt (f a) t0) : ContinuousAt (fun t=>∑ a∈A,f a t) t0 := by
  induction A using Finset.induction_on with
  | empty=>simpa using (continuousAt_const : ContinuousAt (fun _ : ℝ=>(0:ℝ)) t0)
  | insert a A ha ih=>
    simp_rw [Finset.sum_insert ha]
    exact (hf a (Finset.mem_insert_self _ _)).add (ih (fun b hb=>hf b (Finset.mem_insert_of_mem hb)))
theorem regularSum_cont (S : Fin n→Finset U) (h : ℕ) : ContinuousAt (regularSum S h) t0 := by
  unfold regularSum
  exact finite_sum_cont _ _ (fun σ _=>finite_sum_cont _ _ (fun J _=>regularTerm_cont S σ J h))

theorem regularSum_eq_scaled (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3) (hm : Fintype.card U=3*h)
    (t : ℝ) (ht : 1+3*t≠0) : (1+3*t)^h*continuation S t=regularSum S h t := by
  unfold continuation regularSum
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro σ _
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl (fun J _=>scaled_eq_regular S hS σ J h (vanIndices_card_le S hS hm σ J) t ht)

theorem regularSum_value (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3) (hm : Fintype.card U=3*h)
    (hpos : 0<h) (hn : h≤n) : regularSum S h t0=(3:ℝ)^(Fintype.card U)*(Fintype.card (covers S h):ℝ) := by
  let a : ℝ := (3:ℝ)^(Fintype.card U)/((h.factorial:ℝ)*(n-h).factorial)
  have he : ∀ σ : Equiv.Perm (Fin n),∀ J : Finset U,regularTerm S σ J h t0=
      if J=Finset.univ∧exactCover S (pref σ h) h then a else 0 := by
    intro σ J
    split_ifs with hb
    · rcases hb with ⟨rfl,hc⟩
      exact regular_top_value S hS hm hpos hn σ hc
    · exact regular_zero_if_not_top S hS hm hpos hn σ J hb
  unfold regularSum
  simp_rw [he]
  have hs : ∀ σ : Equiv.Perm (Fin n),(∑ J : Finset U,if J=Finset.univ∧exactCover S (pref σ h) h then a else 0)=
      if exactCover S (pref σ h) h then a else 0 := by
    intro σ
    by_cases hh : exactCover S (pref σ h) h <;> simp [hh]
  simp_rw [hs,Finset.sum_ite,Finset.sum_const_zero,add_zero,Finset.sum_const,nsmul_eq_mul]
  have hcard : ((Finset.univ.filter fun σ : Equiv.Perm (Fin n)=>exactCover S (pref σ h) h).card)=Fintype.card (goodPerms S h) := by
    exact (@Fintype.card_subtype (Equiv.Perm (Fin n)) _ (fun σ=>exactCover S (pref σ h) h) (instFintypeGoodPerms S h) _).symm
  rw [hcard,good_perm_count S hn]
  dsimp [a]
  push_cast
  have h1 : (h.factorial:ℝ)≠0 := by positivity
  have h2 : ((n-h).factorial:ℝ)≠0 := by positivity
  field_simp
/-- Equation (10), actual finite rational continuation, punctured real limit. -/
theorem exact_extraction_limit (S : Fin n→Finset U) (hS : ∀ i,(S i).card=3) (hm : Fintype.card U=3*h)
    (hpos : 0<h) (hn : h≤n) :
    Tendsto (fun t=>(1+3*t)^h*continuation S t) (𝓝[≠] t0)
      (𝓝 ((3:ℝ)^(Fintype.card U)*(Fintype.card (covers S h):ℝ))) := by
  rw [←regularSum_value S hS hm hpos hn]
  have hh : Tendsto (regularSum S h) (𝓝[≠] t0) (𝓝 (regularSum S h t0)) :=
    (regularSum_cont S h).tendsto.mono_left nhdsWithin_le_nhds
  apply hh.congr'
  filter_upwards [self_mem_nhdsWithin] with t ht
  have ht' : t≠t0 := ht
  have hne : 1+3*t≠0 := by intro he; apply ht'; unfold t0; linarith
  exact (regularSum_eq_scaled S hS hm t hne).symm
end
end Pole

#print axioms Pole.continuation
#print axioms Pole.regularSum
#print axioms Pole.finite_sum_cont
#print axioms Pole.regularSum_cont
#print axioms Pole.regularSum_eq_scaled
#print axioms Pole.regularSum_value
#print axioms Pole.exact_extraction_limit
