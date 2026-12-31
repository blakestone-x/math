import Mathlib.Tactic
namespace WeylSpan
variable {E G : Type*} [AddCommGroup E] [Module ℝ E] [Group G] [DecidableEq G]
open Submodule
noncomputable def bad (roots : Finset E) (value : E→G) : Finset E :=
  roots.filter (fun a => value a≠1)
noncomputable def badSpan (roots : Finset E) (value : E→G) : Submodule ℝ E :=
  Submodule.span ℝ (↑(bad roots value):Set E)
omit [AddCommGroup E] [Module ℝ E] in
theorem mem_bad (roots : Finset E) (value : E→G) (a : E) :
    a∈bad roots value ↔ a∈roots ∧ value a≠1 := by
  classical
  simp [bad]
theorem reflection_invariance (roots : Finset E) (value : E→G)
    (refl : E → E →ₗ[ℝ] E) (co : E→E→ℝ) (exp : E→E→ℤ)
    (hformula : ∀ b∈roots,∀ v, refl b v=v-co b v • b)
    (hroot : ∀ a∈roots,∀ b∈roots,refl b a∈roots)
    (hval : ∀ a∈roots,∀ b∈roots,value (refl b a)=value a*value b ^ exp b a) :
    ∀ b∈roots,∀ v∈badSpan roots value,refl b v∈badSpan roots value := by
  classical
  intro b hb v hv
  by_cases hbad : value b≠1
  · rw [hformula b hb]
    have hmem : b∈badSpan roots value := Submodule.subset_span ((mem_bad roots value b).mpr ⟨hb,hbad⟩)
    exact Submodule.sub_mem _ hv (Submodule.smul_mem _ _ hmem)
  · have hb1 : value b=1 := not_ne_iff.mp hbad
    unfold badSpan at hv ⊢
    induction hv using Submodule.span_induction with
    | mem a ha =>
      have ha' := (mem_bad roots value a).mp ha
      apply Submodule.subset_span
      exact (mem_bad roots value _).mpr ⟨hroot a ha'.1 b hb,by rw [hval a ha'.1 b hb,hb1,one_zpow,mul_one]; exact ha'.2⟩
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add x y hx hy ihx ihy => rw [map_add]; exact Submodule.add_mem _ ihx ihy
    | smul c x hx ih => rw [map_smul]; exact Submodule.smul_mem _ _ ih
theorem bad_span_nonzero (roots : Finset E) (value : E→G)
    (h0 : ∀ a∈roots,a≠0) (hne : ∃ a∈roots,value a≠1) :
    badSpan roots value≠⊥ := by
  classical
  obtain ⟨a,ha,hv⟩ := hne
  intro he
  have hh : a∈badSpan roots value := Submodule.subset_span ((mem_bad roots value a).mpr ⟨ha,hv⟩)
  rw [he,Submodule.mem_bot] at hh
  exact h0 a ha hh
theorem bad_span_top_of_irred (roots : Finset E) (value : E→G)
    (refl : E → E →ₗ[ℝ] E) (co : E→E→ℝ) (exp : E→E→ℤ)
    (hformula : ∀ b∈roots,∀ v,refl b v=v-co b v • b)
    (hroot : ∀ a∈roots,∀ b∈roots,refl b a∈roots)
    (hval : ∀ a∈roots,∀ b∈roots,value (refl b a)=value a*value b ^ exp b a)
    (h0 : ∀ a∈roots,a≠0) (hne : ∃ a∈roots,value a≠1)
    (hirred : ∀ W : Submodule ℝ E,(∀ b∈roots,∀ v∈W,refl b v∈W) → W=⊥ ∨ W=⊤) :
    badSpan roots value=⊤ :=
  (hirred _ (reflection_invariance roots value refl co exp hformula hroot hval)).resolve_left
    (bad_span_nonzero roots value h0 hne)
theorem invariant_spanning_root_set (roots : Finset E)
    (refl : E → E →ₗ[ℝ] E) (co : E→E→ℝ)
    (W : Submodule ℝ E)
    (hformula : ∀ b∈roots,∀ v,refl b v=v-co b v • b)
    (hspan : Submodule.span ℝ (↑roots:Set E)=⊤)
    (hW : ∀ b∈roots,∀ v∈W,refl b v∈W)
    (hne : ∃ a∈roots,a∈W)
    (hconnected : ∀ U : Finset E,U⊆roots → U.Nonempty → U≠roots →
      ∃ a∈U,∃ b∈roots, b∉U ∧ co b a≠0) :
    W=⊤ := by
  classical
  let U := roots.filter (fun a => a∈W)
  have hsub : U⊆roots := Finset.filter_subset _ _
  have hUn : U.Nonempty := by obtain ⟨a,ha,hwa⟩ := hne; exact ⟨a,Finset.mem_filter.mpr ⟨ha,hwa⟩⟩
  have hEq : U=roots := by
    by_contra hbad
    obtain ⟨a,ha,b,hb,hbU,hco⟩ := hconnected U hsub hUn hbad
    have haW := (Finset.mem_filter.mp ha).2
    have hr := hW b hb a haW
    rw [hformula b hb] at hr
    have hcoW : co b a • b∈W := by
      have hh := Submodule.sub_mem W haW hr
      rwa [sub_sub_cancel] at hh
    have hbW : b∈W := by
      have h := Submodule.smul_mem W (co b a)⁻¹ hcoW
      rwa [smul_smul,inv_mul_cancel₀ hco,one_smul] at h
    exact hbU (Finset.mem_filter.mpr ⟨hb,hbW⟩)
  have hle : Submodule.span ℝ (↑roots:Set E)≤W := by
    apply Submodule.span_le.mpr
    intro a ha
    have hmem : a∈U := hEq.symm ▸ ha
    exact (Finset.mem_filter.mp hmem).2
  rw [hspan] at hle
  exact le_antisymm le_top hle
theorem bad_span_top_of_connected (roots : Finset E) (value : E→G)
    (refl : E → E →ₗ[ℝ] E) (co : E→E→ℝ) (exp : E→E→ℤ)
    (hformula : ∀ b∈roots,∀ v,refl b v=v-co b v • b)
    (hroot : ∀ a∈roots,∀ b∈roots,refl b a∈roots)
    (hval : ∀ a∈roots,∀ b∈roots,value (refl b a)=value a*value b ^ exp b a)
    (hspan : Submodule.span ℝ (↑roots:Set E)=⊤)
    (hne : ∃ a∈roots,value a≠1)
    (hconnected : ∀ U : Finset E,U⊆roots → U.Nonempty → U≠roots →
      ∃ a∈U,∃ b∈roots, b∉U ∧ co b a≠0) :
    badSpan roots value=⊤ := by
  classical
  apply invariant_spanning_root_set roots refl co _ hformula hspan
    (reflection_invariance roots value refl co exp hformula hroot hval) _ hconnected
  obtain ⟨a,ha,hv⟩ := hne
  exact ⟨a,ha,Submodule.subset_span ((mem_bad roots value a).mpr ⟨ha,hv⟩)⟩
noncomputable def positiveBad (pos : Finset E) (value : E→G) : Finset E :=
  pos.filter (fun a => value a≠1)
theorem bad_span_positive (roots pos : Finset E) (value : E→G)
    (hsub : pos⊆roots) (hpair : ∀ a∈roots,a∈pos ∨ -a∈pos)
    (hneg : ∀ a∈roots,value (-a)=(value a)⁻¹) :
    badSpan roots value=Submodule.span ℝ (↑(positiveBad pos value):Set E) := by
  classical
  unfold badSpan
  apply le_antisymm
  · apply Submodule.span_le.mpr
    intro a ha
    have ha' := (mem_bad roots value a).mp ha
    rcases hpair a ha'.1 with h|h
    · exact Submodule.subset_span (Finset.mem_filter.mpr ⟨h,ha'.2⟩)
    · have h' : value (-a)≠1 := by rw [hneg a ha'.1]; simpa using ha'.2
      have hh : -a∈Submodule.span ℝ (↑(positiveBad pos value):Set E) :=
        Submodule.subset_span (Finset.mem_filter.mpr ⟨h,h'⟩)
      have := Submodule.neg_mem _ hh
      simpa using this
  · apply Submodule.span_le.mpr
    intro a ha
    have ha' := Finset.mem_filter.mp ha
    exact Submodule.subset_span ((mem_bad roots value a).mpr ⟨hsub ha'.1,ha'.2⟩)
theorem positive_loss_rank (roots pos : Finset E) (value : E→G)
    (hsub : pos⊆roots) (hpair : ∀ a∈roots,a∈pos ∨ -a∈pos)
    (hneg : ∀ a∈roots,value (-a)=(value a)⁻¹) (htop : badSpan roots value=⊤) :
    Module.finrank ℝ E≤(positiveBad pos value).card := by
  classical
  have h := finrank_span_finset_le_card (R:=ℝ) (positiveBad pos value)
  have hs := bad_span_positive roots pos value hsub hpair hneg
  rw [htop] at hs
  change Module.finrank ℝ ↥(Submodule.span ℝ (↑(positiveBad pos value):Set E))≤_ at h
  rw [← hs] at h
  simpa using h
theorem root_loss_count (roots pos : Finset E) (value : E→G)
    (hsub : pos⊆roots) (hpair : ∀ a∈roots,a∈pos ∨ -a∈pos)
    (hneg : ∀ a∈roots,value (-a)=(value a)⁻¹) (htop : badSpan roots value=⊤) :
    ((pos.filter (fun a => value a=1)).card)+Module.finrank ℝ E≤pos.card := by
  classical
  have h := positive_loss_rank roots pos value hsub hpair hneg htop
  have hsum := Finset.card_filter_add_card_filter_not (s:=pos) (fun a => value a=1)
  change (pos.filter (fun a => value a=1)).card+(positiveBad pos value).card=pos.card at hsum
  omega
theorem root_loss_connected (roots pos : Finset E) (value : E→G)
    (refl : E → E →ₗ[ℝ] E) (co : E→E→ℝ) (exp : E→E→ℤ)
    (hformula : ∀ b∈roots,∀ v,refl b v=v-co b v • b)
    (hroot : ∀ a∈roots,∀ b∈roots,refl b a∈roots)
    (hval : ∀ a∈roots,∀ b∈roots,value (refl b a)=value a*value b ^ exp b a)
    (hspan : Submodule.span ℝ (↑roots:Set E)=⊤)
    (hne : ∃ a∈roots,value a≠1)
    (hconnected : ∀ U : Finset E,U⊆roots → U.Nonempty → U≠roots →
      ∃ a∈U,∃ b∈roots, b∉U ∧ co b a≠0)
    (hsub : pos⊆roots) (hpair : ∀ a∈roots,a∈pos ∨ -a∈pos)
    (hneg : ∀ a∈roots,value (-a)=(value a)⁻¹) :
    (pos.filter (fun a => value a=1)).card+Module.finrank ℝ E≤pos.card :=
  root_loss_count roots pos value hsub hpair hneg
    (bad_span_top_of_connected roots value refl co exp hformula hroot hval hspan hne hconnected)
theorem q_power_bound (q : ℝ) (h : 1≤q) (N r s : ℕ) (hs : s+r≤N) :
    q^s≤q^(N-r) := pow_le_pow_right₀ h (by omega)
theorem central_dominance {C : Type*} (q r N : ℕ) (hq : 1≤q) (hr : r≤N)
    (S : Finset C) (w : C→ℝ) (central : ℝ)
    (hc : S.card≤q^r-1) (hv : ∀ c∈S, |w c|≤(q:ℝ)^(N-r))
    (hcentral : (q:ℝ)^N≤central) :
    (q:ℝ)^(N-r)≤central+∑ c∈S,w c := by
  have hq0 : (0:ℝ)≤q := by positivity
  have hcount : (S.card:ℝ)≤(q:ℝ)^r-1 := by
    have hpow : 1≤q^r := one_le_pow₀ hq
    exact_mod_cast (show S.card≤q^r-1 by exact hc)
  have hsum : -(S.card:ℝ)*(q:ℝ)^(N-r)≤∑ c∈S,w c := by
    calc
      _ = ∑ _c∈S,-(q:ℝ)^(N-r) := by simp
      _ ≤ _ := Finset.sum_le_sum (fun c hc' => (abs_le.mp (hv c hc')).1)
  have hmul := mul_le_mul_of_nonneg_right hcount (show 0≤(q:ℝ)^(N-r) by positivity)
  have hsplit : (q:ℝ)^N=(q:ℝ)^r*(q:ℝ)^(N-r) := by rw [← pow_add,Nat.add_sub_of_le hr]
  rw [hsplit] at hcentral
  nlinarith
theorem central_strict {C : Type*} (q r N : ℕ) (hq : 1≤q) (hr : r≤N)
    (S : Finset C) (w : C→ℝ) (central : ℝ)
    (hc : S.card≤q^r-1) (hv : ∀ c∈S, |w c|≤(q:ℝ)^(N-r))
    (hcentral : (q:ℝ)^N≤central) :
    0<central+∑ c∈S,w c := by
  have hq0 : (0:ℝ)<q := by exact_mod_cast (show 0<q by omega)
  exact (show 0<(q:ℝ)^(N-r) by positivity).trans_le
    (central_dominance q r N hq hr S w central hc hv hcentral)
theorem quotient_central_dominance {H C : Type*} (q r N : ℕ) (hq : 1≤q) (hr : r≤N)
    (U : Finset H) (S : Finset C) (lift : C→H) (w : C→ℝ) (v : H→ℝ) (central : ℝ)
    (hU : U.card≤q^r-1)
    (hlift : Set.MapsTo lift ↑S ↑U) (hinj : Set.InjOn lift ↑S)
    (hval : ∀ c∈S, w c=v (lift c))
    (hbound : ∀ c∈U, |v c|≤(q:ℝ)^(N-r)) (hcentral : (q:ℝ)^N≤central) :
    (q:ℝ)^(N-r)≤central+∑ c∈S,w c := by
  apply central_dominance q r N hq hr S w central
    ((Finset.card_le_card_of_injOn lift hlift hinj).trans hU) _ hcentral
  intro c hc
  rw [hval c hc]
  exact hbound _ (hlift hc)
theorem central_multiplication_cancellation {C K : Type*} [Fintype C] [Field K]
    (perm : Equiv.Perm C) (f : C→K) (lam : K) (hlam : lam≠1)
    (h : ∀ c,f (perm c)=lam*f c) : ∑ c,f c=0 := by
  have he := Equiv.sum_comp perm f
  simp_rw [h] at he
  rw [← Finset.mul_sum] at he
  have hh : (lam-1)*(∑ c,f c)=0 := by linear_combination he
  exact (mul_eq_zero.mp hh).resolve_left (sub_ne_zero.mpr hlam)
theorem root_parameter_row_bound {C : Type*} (roots pos : Finset E)
    (value : C→E→G) (refl : E → E →ₗ[ℝ] E) (co : E→E→ℝ) (exp : E→E→ℤ)
    (q : ℕ) (hq : 1≤q) (S : Finset C) (w : C→ℝ) (central : ℝ)
    (hformula : ∀ b∈roots,∀ v,refl b v=v-co b v • b)
    (hroot : ∀ a∈roots,∀ b∈roots,refl b a∈roots)
    (hval : ∀ c∈S,∀ a∈roots,∀ b∈roots,value c (refl b a)=value c a*value c b ^ exp b a)
    (hspan : Submodule.span ℝ (↑roots:Set E)=⊤)
    (hne : ∀ c∈S,∃ a∈roots,value c a≠1)
    (hconnected : ∀ U : Finset E,U⊆roots → U.Nonempty → U≠roots →
      ∃ a∈U,∃ b∈roots, b∉U ∧ co b a≠0)
    (hsub : pos⊆roots) (hpair : ∀ a∈roots,a∈pos ∨ -a∈pos)
    (hneg : ∀ c∈S,∀ a∈roots,value c (-a)=(value c a)⁻¹)
    (hr : Module.finrank ℝ E≤pos.card)
    (hc : S.card≤q^(Module.finrank ℝ E)-1)
    (hw : ∀ c∈S, |w c|≤(q:ℝ)^((pos.filter (fun a => value c a=1)).card))
    (hcentral : (q:ℝ)^pos.card≤central) :
    (q:ℝ)^(pos.card-Module.finrank ℝ E)≤central+∑ c∈S,w c := by
  apply central_dominance q (Module.finrank ℝ E) pos.card hq hr S w central hc _ hcentral
  intro c hc'
  have hloss := root_loss_connected roots pos (value c) refl co exp hformula hroot
    (hval c hc') hspan (hne c hc') hconnected hsub hpair (hneg c hc')
  exact (hw c hc').trans (q_power_bound q (by exact_mod_cast hq) _ _ _ hloss)
end WeylSpan

#print axioms WeylSpan.mem_bad
#print axioms WeylSpan.reflection_invariance
#print axioms WeylSpan.bad_span_nonzero
#print axioms WeylSpan.bad_span_top_of_irred
#print axioms WeylSpan.invariant_spanning_root_set
#print axioms WeylSpan.bad_span_top_of_connected
#print axioms WeylSpan.bad_span_positive
#print axioms WeylSpan.positive_loss_rank
#print axioms WeylSpan.root_loss_count
#print axioms WeylSpan.root_loss_connected
#print axioms WeylSpan.q_power_bound
#print axioms WeylSpan.central_dominance
#print axioms WeylSpan.central_strict
#print axioms WeylSpan.quotient_central_dominance
#print axioms WeylSpan.central_multiplication_cancellation
#print axioms WeylSpan.root_parameter_row_bound
