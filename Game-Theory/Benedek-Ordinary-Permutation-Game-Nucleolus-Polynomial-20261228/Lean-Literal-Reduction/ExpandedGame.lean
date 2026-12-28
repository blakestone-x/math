import Nucleolus

open scoped BigOperators
namespace X3CGraph
variable {m : ℕ} (elem : Occ m → Fin (3*m))
variable (K : ℚ) (len : Owner m → ℕ)

theorem base_weight_scalar (σ : Equiv.Perm (V m)) :
    CloneChain.baseUtility (fun _ _ => 4*K) σ = 4*K*(CloneChain.baseUtility (fun _ _ => 1) σ) := by
  unfold CloneChain.baseUtility
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro v _
  by_cases h : σ v=v <;> simp [h]

noncomputable def expandedValue (T : Finset (CloneChain.CloneOwner len)) : ℚ :=
  4*K*(originalValue elem (CloneChain.completeOwners len T):ℚ)

theorem expandedValue_true_max (hK : 0≤K) (hE : ∀ a, ¬Arc elem a a)
    (T : Finset (CloneChain.CloneOwner len)) :
    IsGreatest (CloneChain.expandedValues (fun _ _ => 4*K) (Arc elem)
      (CloneChain.coalitionPresent len owner T)) (expandedValue elem K len T) := by
  rw [CloneChain.complete_owner_values len owner _ _ hE T]
  constructor
  · obtain ⟨σ,hσ,hv⟩ := originalValue_witness elem (CloneChain.completeOwners len T)
    exact ⟨σ,hσ,by rw [base_weight_scalar,actual_moved_count,hv]; rfl⟩
  · intro v hv
    obtain ⟨σ,hσ,hv⟩ := hv
    rw [← hv,base_weight_scalar,actual_moved_count]
    have hm : (movedCount σ : ℚ) ≤ originalValue elem (CloneChain.completeOwners len T) := by
      exact_mod_cast originalValue_ge elem _ σ hσ
    exact mul_le_mul_of_nonneg_left hm (by positivity)

theorem complete_univ : CloneChain.completeOwners len (Finset.univ : Finset (CloneChain.CloneOwner len)) = Finset.univ := by
  ext i
  simp [CloneChain.mem_complete]

theorem expanded_grand (hm : 1≤m) (hsurj : Function.Surjective elem) :
    expandedValue elem K len Finset.univ = 4*K*(36*(m:ℚ)) := by
  simp [expandedValue,complete_univ,originalValue_grand elem hm hsurj]

theorem expanded_singleton (hlen : ∀ i, 1≤len i) (c : CloneChain.CloneOwner len) :
    expandedValue elem K len {c} = 0 := by
  simp [expandedValue,CloneChain.singleton_no_complete len c hlen,originalValue_empty]

def corePay (c : CloneChain.CloneOwner len) : ℚ := 8*K/((len c.1+1 : ℕ):ℚ)

theorem corePay_nonneg (hK : 0≤K) (c : CloneChain.CloneOwner len) : 0 ≤ corePay K len c := by
  unfold corePay
  exact div_nonneg (by linarith) (by positivity)

theorem sum_complete_corePay (S : Finset (Owner m)) :
    (∑ c ∈ S.sigma (fun i => (Finset.univ : Finset (Fin (len i+1)))),corePay K len c) =
      8*K*(S.card:ℚ) := by
  rw [Finset.sum_sigma]
  simp only [corePay,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
  have hh (i : Owner m) : (((len i+1 : ℕ):ℚ) * (8*K / ((len i+1 : ℕ):ℚ))) = 8*K := by
    have hn : (((len i+1 : ℕ):ℚ)) ≠ 0 := by positivity
    field_simp [hn]
  simp_rw [hh]
  simp
  ring

theorem corePay_ge_value (hK : 0≤K) (T : Finset (CloneChain.CloneOwner len)) :
    expandedValue elem K len T ≤ ∑ c ∈ T,corePay K len c := by
  let S := CloneChain.completeOwners len T
  have hbound : (originalValue elem S : ℚ) ≤ 2*(S.card:ℚ) := by
    exact_mod_cast originalValue_owner_upper elem S
  have hsub : T.filter (fun c => c.1∈S) ⊆ T := Finset.filter_subset _ _
  have hsum := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun c _ _ => corePay_nonneg K len hK c)
  change (∑ c ∈ T.filter (fun c => c.1∈CloneChain.completeOwners len T),corePay K len c) ≤ _ at hsum
  rw [CloneChain.complete_filter len T,sum_complete_corePay K len] at hsum
  have hmul := mul_le_mul_of_nonneg_left hbound (show 0≤4*K by positivity)
  unfold expandedValue
  dsimp [S] at *
  linarith

theorem grand_corePay_sum :
    (∑ c : CloneChain.CloneOwner len,corePay K len c) = 8*K*(18*(m:ℚ)) := by
  have h := sum_complete_corePay K len (Finset.univ : Finset (Owner m))
  have he : (Finset.univ : Finset (Owner m)).sigma (fun i => (Finset.univ : Finset (Fin (len i+1)))) = Finset.univ := by
    ext c
    simp
  rw [he] at h
  rw [h]
  simp only [Finset.card_univ,Fintype.card_sum,Fintype.card_prod,Fintype.card_fin,Nat.cast_add,Nat.cast_mul]
  ring

theorem corePay_efficient (hm : 1≤m) (hsurj : Function.Surjective elem) :
    FiniteGame.efficient (expandedValue elem K len) (corePay K len) := by
  unfold FiniteGame.efficient
  rw [grand_corePay_sum,expanded_grand elem K len hm hsurj]
  ring

def equalPay (_ : CloneChain.CloneOwner len) : ℚ := 4

theorem equal_nucleolus_of_proper_gap
    (hI : 2≤Fintype.card (CloneChain.CloneOwner len))
    (hlen : ∀ i, 1≤len i)
    (he : FiniteGame.efficient (expandedValue elem K len) (equalPay len))
    (hg : ∀ T ∈ FiniteGame.proper,
      4 ≤ FiniteGame.slack (expandedValue elem K len) (equalPay len) T) :
    FiniteGame.IsNucleolus (expandedValue elem K len) (equalPay len) ∧
    ∀ z, FiniteGame.IsNucleolus (expandedValue elem K len) z → z=equalPay len := by
  apply FiniteGame.unique_first_level_nucleolus _ hI _ he
  intro z hz hn
  have hmin := FiniteGame.minSlack_lower _ hI (equalPay len) 4 hg
  by_contra hh
  have h4 : 4 ≤ FiniteGame.minSlack (expandedValue elem K len) hI z := by linarith
  have hs : ∀ c, 4≤ z c := by
    intro c
    have h := FiniteGame.minSlack_le (expandedValue elem K len) hI z {c}
      (FiniteGame.singleton_proper hI c)
    simp [FiniteGame.slack,expanded_singleton elem K len hlen c] at h
    linarith
  have heff : (∑ c,z c) = 4*(Fintype.card (CloneChain.CloneOwner len):ℚ) := by
    unfold FiniteGame.efficient at he hz
    rw [hz,← he]
    simp [equalPay]
    ring
  exact hn (funext (CloneChain.efficient_equal_forced len z heff hs))

theorem negative_slack_not_nucleolus
    (hm : 1≤m) (hsurj : Function.Surjective elem) (hK : 0≤K)
    (hI : 2≤Fintype.card (CloneChain.CloneOwner len)) (y : CloneChain.CloneOwner len → ℚ)
    (T : Finset (CloneChain.CloneOwner len)) (hT : T ∈ FiniteGame.proper)
    (hneg : FiniteGame.slack (expandedValue elem K len) y T < 0) :
    ¬FiniteGame.IsNucleolus (expandedValue elem K len) y := by
  intro hn
  have hmin := FiniteGame.minSlack_le (expandedValue elem K len) hI y T hT
  have hcore : 0 ≤ FiniteGame.minSlack (expandedValue elem K len) hI (corePay K len) := by
    apply FiniteGame.minSlack_lower
    intro S _
    unfold FiniteGame.slack
    linarith [corePay_ge_value elem K len hK S]
  have hz := corePay_efficient elem K len hm hsurj
  exact hn.2 _ hz (FiniteGame.min_strict_lex _ hI y _ (by linarith))


end X3CGraph

#print axioms X3CGraph.base_weight_scalar
#print axioms X3CGraph.expandedValue
#print axioms X3CGraph.expandedValue_true_max
#print axioms X3CGraph.complete_univ
#print axioms X3CGraph.expanded_grand
#print axioms X3CGraph.expanded_singleton
#print axioms X3CGraph.corePay
#print axioms X3CGraph.corePay_nonneg
#print axioms X3CGraph.sum_complete_corePay
#print axioms X3CGraph.corePay_ge_value
#print axioms X3CGraph.grand_corePay_sum
#print axioms X3CGraph.corePay_efficient
#print axioms X3CGraph.equalPay
#print axioms X3CGraph.equal_nucleolus_of_proper_gap
#print axioms X3CGraph.negative_slack_not_nucleolus
