import Amer.Regimes

namespace Amer
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] [DecidableEq V]

noncomputable def event (m : ℕ) (P : Finset V → Prop) : ℝ := by
  classical
  exact ∑ D, if P D then U m D else 0

def permSet (e : Equiv.Perm V) : Equiv.Perm (Finset V) where
  toFun D := D.map e.toEmbedding
  invFun D := D.map e.symm.toEmbedding
  left_inv := by intro D; ext v; simp
  right_inv := by intro D; ext v; simp

theorem event_perm (m : ℕ) (P Q : Finset V → Prop) (e : Equiv.Perm V)
    (h : ∀ D,P D ↔ Q (permSet e D)) : event m P = event m Q := by
  classical
  unfold event
  apply Fintype.sum_equiv (permSet e)
  intro D
  rw [h]
  have he : U m (permSet e D) = U m D := by simp [U,permSet]
  rw [he]

theorem member_prob_equal (m : ℕ) (v w : V) :
    event m (fun D => v ∈ D) = event m (fun D => w ∈ D) := by
  apply event_perm m _ _ (Equiv.swap v w)
  intro D
  simp [permSet]

theorem expect_card (m : ℕ) (hm : m ≤ Fintype.card V) :
    ∑ D : Finset V,U m D * D.card = m := by
  calc
    _ = ∑ D : Finset V,U m D * m := by
      apply Finset.sum_congr rfl
      intro D _
      by_cases h : D.card=m
      · rw [h]
      · simp [U_off m D h]
    _ = _ := by rw [← Finset.sum_mul,U_total m hm,one_mul]

theorem sum_member_prob (m : ℕ) (S : Finset V) :
    ∑ v ∈ S,event m (fun D => v ∈ D) =
      ∑ D : Finset V,U m D*(D∩S).card := by
  classical
  unfold event
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro D _
  have he : S.filter (fun v => v∈D) = D∩S := by ext v; simp [and_comm]
  calc
    _ = ∑ x ∈ S.filter (fun v => v ∈ D), U m D := by
      rw [Finset.sum_filter]
      apply Finset.sum_congr rfl
      intro v _
      by_cases hv : v ∈ D <;> simp [hv]
    _ = _ := by rw [he]; simp [mul_comm]

theorem member_prob (m : ℕ) (hm : m ≤ Fintype.card V) (v : V) :
    event m (fun D => v ∈ D) = (m:ℝ)/Fintype.card V := by
  have h := sum_member_prob m (Finset.univ : Finset V)
  simp only [Finset.inter_univ] at h
  rw [expect_card m hm] at h
  have hh : ∑ w : V,event m (fun D => w ∈ D) =
      ∑ _w : V,event m (fun D => v ∈ D) := by
    apply Finset.sum_congr rfl
    intro w _
    exact member_prob_equal m w v
  rw [hh,Finset.sum_const,nsmul_eq_mul,Finset.card_univ] at h
  have hn : (Fintype.card V:ℝ) ≠ 0 := by
    haveI : Nonempty V := ⟨v⟩
    exact_mod_cast Fintype.card_ne_zero
  apply (eq_div_iff hn).mpr
  linarith

theorem source_first_moment (m : ℕ) (hm : m ≤ Fintype.card V) (S : Finset V) :
    ∑ D : Finset V,U m D * (D∩S).card = (S.card:ℝ)*m/Fintype.card V := by
  rw [← sum_member_prob]
  simp [member_prob m hm,mul_div_assoc]


noncomputable def pairProb (m : ℕ) (v w : V) : ℝ :=
  event m (fun D => v ∈ D ∧ w ∈ D)

theorem pair_prob_equal (m : ℕ) (v w u : V) (hw : w≠v) (hu : u≠v) :
    pairProb m v w = pairProb m v u := by
  apply event_perm m _ _ (Equiv.swap w u)
  intro D
  simp [permSet,Equiv.swap_apply_of_ne_of_ne (Ne.symm hw) (Ne.symm hu)]

theorem sum_pair_fixed (m : ℕ) (v : V) (S : Finset V) :
    ∑ w ∈ S.erase v,pairProb m v w =
      ∑ D : Finset V, if v∈D then U m D*((D∩S).erase v).card else 0 := by
  classical
  unfold pairProb event
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro D _
  have he : (S.erase v).filter (fun w => v∈D ∧ w∈D) =
      if v∈D then (D∩S).erase v else ∅ := by
    ext w
    by_cases hv : v∈D <;> simp [hv,and_assoc,and_comm]
  calc
    _ = ∑ w ∈ (S.erase v).filter (fun w => v∈D ∧ w∈D),U m D := by
      rw [Finset.sum_filter]
      apply Finset.sum_congr rfl
      intro w _
      by_cases hv : v∈D ∧ w∈D <;> simp [hv]
    _ = _ := by
      rw [he]
      split <;> simp [mul_comm]

theorem pair_prob (m : ℕ) (hm : m ≤ Fintype.card V)
    (v w : V) (hv : w ≠ v) :
    pairProb m v w = ((m:ℝ)*(m-1))/(Fintype.card V*(Fintype.card V-1)) := by
  classical
  have hn : 2 ≤ Fintype.card V := by
    have h := Finset.card_le_card (show {v,w} ⊆ (Finset.univ : Finset V) from Finset.subset_univ _)
    simpa [Ne.symm hv] using h
  have hh := sum_pair_fixed m v (Finset.univ : Finset V)
  have hL : ∑ u ∈ (Finset.univ : Finset V).erase v,pairProb m v u =
      ∑ _u ∈ (Finset.univ : Finset V).erase v,pairProb m v w := by
    apply Finset.sum_congr rfl
    intro u hu
    exact pair_prob_equal m v u w (Finset.mem_erase.mp hu).1 hv
  rw [hL,Finset.sum_const,nsmul_eq_mul,Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ] at hh
  have he : (∑ D : Finset V, if v∈D then U m D*((D∩Finset.univ).erase v).card else 0) =
      (event m (fun D => v∈D)) * (m-1:ℕ) := by
    unfold event
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro D _
    by_cases h : v∈D
    · by_cases hd : D.card=m
      · simp [h,Finset.inter_univ,Finset.card_erase_of_mem h,hd]
      · simp [U_off m D hd,h]
    · simp [h]
  rw [he,member_prob m hm] at hh
  by_cases h0 : m=0
  · subst m
    norm_num at hh ⊢
    exact hh.resolve_left (by omega)
  · have hm' : 1 ≤ m := by omega
    have hn' : 1 ≤ Fintype.card V := by omega
    push_cast [Nat.cast_sub hm',Nat.cast_sub hn'] at hh
    have hnn : (Fintype.card V:ℝ) ≠ 0 := by exact_mod_cast (show Fintype.card V ≠ 0 by omega)
    have hnn' : (Fintype.card V:ℝ)-1 ≠ 0 := by exact_mod_cast (show (Fintype.card V:ℤ)-1 ≠ 0 by omega)
    field_simp [hnn,hnn'] at hh ⊢
    nlinarith

theorem sum_pair_prob (m : ℕ) (S : Finset V) :
    ∑ v ∈ S,∑ w ∈ S.erase v,pairProb m v w =
      ∑ D : Finset V,U m D * ((D∩S).card:ℝ)*((D∩S).card-1:ℕ) := by
  classical
  simp_rw [sum_pair_fixed]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro D _
  have he : S.filter (fun v => v∈D) = D∩S := by ext v; simp [and_comm]
  calc
    _ = ∑ v ∈ S.filter (fun v => v∈D),U m D*((D∩S).erase v).card := by
      rw [Finset.sum_filter]
    _ = _ := by
      rw [he]
      have hsum : ∑ v ∈ D∩S,U m D*((D∩S).erase v).card =
          ∑ _v ∈ D∩S,U m D*((D∩S).card-1:ℕ) := by
        apply Finset.sum_congr rfl
        intro v hv
        rw [Finset.card_erase_of_mem hv]
      rw [hsum]
      simp [mul_assoc,mul_left_comm]

theorem source_second_moment (m : ℕ) (hm : m ≤ Fintype.card V)
    (S : Finset V) :
    ∑ D : Finset V,U m D * ((D∩S).card:ℝ)*((D∩S).card-1:ℕ) =
      (S.card:ℝ)*(S.card-1:ℕ)*((m:ℝ)*(m-1))/(Fintype.card V*(Fintype.card V-1)) := by
  rw [← sum_pair_prob]
  have h : ∑ v ∈ S,∑ w ∈ S.erase v,pairProb m v w =
      ∑ v ∈ S,∑ _w ∈ S.erase v,((m:ℝ)*(m-1))/(Fintype.card V*(Fintype.card V-1)) := by
    apply Finset.sum_congr rfl
    intro v _
    apply Finset.sum_congr rfl
    intro w hw
    exact pair_prob m hm v w (Finset.mem_erase.mp hw).1
  rw [h]
  have h' : ∑ v ∈ S,∑ _w ∈ S.erase v,((m:ℝ)*(m-1))/(Fintype.card V*(Fintype.card V-1)) =
      ∑ _v ∈ S,((S.card-1:ℕ):ℝ)*(((m:ℝ)*(m-1))/(Fintype.card V*(Fintype.card V-1))) := by
    apply Finset.sum_congr rfl
    intro v hv
    simp [Finset.card_erase_of_mem hv]
  rw [h']
  simp [mul_div_assoc,mul_assoc]


theorem source_zero_event (m : ℕ) (hm : m ≤ Fintype.card V) (S : Finset V) :
    1 - (S.card:ℝ)*m/Fintype.card V ≤ event m (fun D => (D∩S).card=0) := by
  rw [← source_first_moment m hm S,← U_total (V := V) m hm,← Finset.sum_sub_distrib]
  unfold event
  apply Finset.sum_le_sum
  intro D _
  by_cases h : (D∩S).card=0
  · simp [h]
  · have hh : (1:ℝ) ≤ (D∩S).card := by exact_mod_cast (show 1 ≤ (D∩S).card by omega)
    have hU := U_nonneg m D
    simp [h]
    nlinarith [mul_nonneg hU (sub_nonneg.mpr hh)]

theorem source_one_event (m : ℕ) (hm : m ≤ Fintype.card V) (S : Finset V) :
    (S.card:ℝ)*m/Fintype.card V -
      (S.card:ℝ)*(S.card-1:ℕ)*((m:ℝ)*(m-1))/(Fintype.card V*(Fintype.card V-1)) ≤
      event m (fun D => (D∩S).card=1) := by
  rw [← source_first_moment m hm S,← source_second_moment m hm S,← Finset.sum_sub_distrib]
  unfold event
  apply Finset.sum_le_sum
  intro D _
  by_cases h : (D∩S).card=1
  · simp [h]
  · by_cases h0 : (D∩S).card=0
    · simp [h0]
    · have hh : (1:ℝ) ≤ (((D∩S).card-1:ℕ):ℝ) := by
        exact_mod_cast (show 1 ≤ (D∩S).card-1 by omega)
      have hU := U_nonneg m D
      have hA : 0 ≤ U m D*((D∩S).card:ℝ) := by positivity
      simp [h]
      nlinarith [mul_nonneg hA (sub_nonneg.mpr hh)]

theorem factorial_moment_bound (n k m : ℕ) (hn : 2 ≤ n) :
    (k:ℝ)*(k-1:ℕ)*((m:ℝ)*(m-1))/((n:ℝ)*(n-1)) ≤
      (((k:ℝ)*m/n)^2) * n/(n-1) := by
  have hn' : 0 < (n:ℝ) := by positivity
  have hn'' : 0 < (n:ℝ)-1 := by
    have hh : (1:ℝ)<n := by exact_mod_cast (show 1<n by omega)
    linarith
  by_cases h0 : m=0
  · simp [h0]
  by_cases hk0 : k=0
  · simp [hk0]
  have hk' : (((k-1:ℕ):ℝ)) ≤ k := by exact_mod_cast Nat.sub_le k 1
  have h1 : 0 ≤ (m:ℝ)-1 := by
    have hh : (1:ℝ)≤m := by exact_mod_cast (show 1≤m by omega)
    linarith
  have h2 : 0 ≤ (((k-1:ℕ):ℝ)) := by positivity
  have h3 : (((k-1:ℕ):ℝ))*((m:ℝ)-1) ≤ (k:ℝ)*m :=
    mul_le_mul hk' (by linarith) h1 (by positivity)
  have h4 := mul_le_mul_of_nonneg_left h3 (show 0 ≤ (k:ℝ)*m by positivity)
  field_simp [hn'.ne',hn''.ne']
  nlinarith [mul_nonneg (sub_nonneg.mpr h4) (show 0 ≤ (n:ℝ) by positivity)]

theorem one_event_bound (m : ℕ) (hm : m ≤ Fintype.card V) (S : Finset V)
    (hn : 4 ≤ Fintype.card V) :
    let mu := (S.card:ℝ)*m/Fintype.card V
    mu - (4/3)*mu^2 ≤ event m (fun D => (D∩S).card=1) := by
  dsimp
  have h := source_one_event m hm S
  have hb := factorial_moment_bound (Fintype.card V) S.card m (by omega)
  have hn' : 0 < (Fintype.card V:ℝ)-1 := by
    have hh : (1:ℝ)<Fintype.card V := by exact_mod_cast (show 1<Fintype.card V by omega)
    linarith
  have hratio : (Fintype.card V:ℝ)/((Fintype.card V:ℝ)-1) ≤ 4/3 := by
    apply (div_le_iff₀ hn').mpr
    have hh : (4:ℝ) ≤ Fintype.card V := by exact_mod_cast hn
    linarith
  have hmul := mul_le_mul_of_nonneg_left hratio
    (show 0 ≤ ((S.card:ℝ)*m/Fintype.card V)^2 by positivity)
  rw [← mul_div_assoc] at hmul
  linarith

theorem small_X_probability (m : ℕ) (hm : m ≤ Fintype.card V) (S : Finset V)
    (hn : 4 ≤ Fintype.card V) (hk : 1 ≤ S.card)
    (hmu : (S.card:ℝ)*m/Fintype.card V ≤ 1/4) :
    (m:ℝ)/Fintype.card V ≤ event m (fun D => (D∩S).card=1) := by
  by_cases h : S.card=1
  · obtain ⟨v,rfl⟩ := Finset.card_eq_one.mp h
    have he : event m (fun D => (D∩{v}).card=1) = event m (fun D => v∈D) := by
      classical
      unfold event
      apply Finset.sum_congr rfl
      intro D _
      by_cases hv : v∈D
      · simp [hv]
      · simp [hv]
    rw [he,member_prob m hm v]
  · have h2 : (2:ℝ) ≤ S.card := by exact_mod_cast (show 2 ≤ S.card by omega)
    have h1 := one_event_bound m hm S hn
    let mu := (S.card:ℝ)*m/Fintype.card V
    have hm0 : 0 ≤ mu := by dsimp [mu]; positivity
    have hmu' : mu ≤ 1/4 := hmu
    have hmul : (2/3:ℝ)*mu ≤ mu-(4/3)*mu^2 := by nlinarith [mul_nonneg hm0 (sub_nonneg.mpr hmu')]
    have hmu2 : 2*((m:ℝ)/Fintype.card V) ≤ mu := by
      dsimp [mu]
      rw [mul_div_assoc]
      exact mul_le_mul_of_nonneg_right h2 (by positivity)
    change mu - (4/3)*mu^2 ≤ _ at h1
    linarith

theorem small_Z_probability (m : ℕ) (hm : m ≤ Fintype.card V) (S : Finset V)
    (hn : 4 ≤ Fintype.card V)
    (hmu1 : 1/8 ≤ (S.card:ℝ)*m/Fintype.card V)
    (hmu2 : (S.card:ℝ)*m/Fintype.card V ≤ 1/2) :
    (1/24:ℝ) ≤ event m (fun D => (D∩S).card=1) := by
  have h := one_event_bound m hm S hn
  let mu := (S.card:ℝ)*m/Fintype.card V
  have ha : 1/8 ≤ mu := hmu1
  have hb : mu ≤ 1/2 := hmu2
  have hc : mu/3 ≤ mu-(4/3)*mu^2 := by nlinarith [mul_nonneg (show 0 ≤ mu by linarith) (sub_nonneg.mpr hb)]
  change mu-(4/3)*mu^2 ≤ _ at h
  linarith

end Amer
#print axioms Amer.event_perm
#print axioms Amer.member_prob_equal
#print axioms Amer.expect_card
#print axioms Amer.sum_member_prob
#print axioms Amer.member_prob
#print axioms Amer.source_first_moment
#print axioms Amer.pair_prob_equal
#print axioms Amer.sum_pair_fixed
#print axioms Amer.pair_prob
#print axioms Amer.sum_pair_prob
#print axioms Amer.source_second_moment
#print axioms Amer.source_zero_event
#print axioms Amer.source_one_event
#print axioms Amer.factorial_moment_bound
#print axioms Amer.one_event_bound
#print axioms Amer.small_X_probability
#print axioms Amer.small_Z_probability
