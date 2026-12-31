import Zhu.Pushforward
namespace Zhu
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

def rareSet (b : Fin n→Bool) : Finset (Fin n) := Finset.univ.filter (fun i => b i=true)

def rareCount (b : Fin n→Bool) : ℕ := (rareSet b).card

theorem rare_zero (b : Fin n→Bool) (h : rareCount b=0) : b=fun _=>false := by
  funext i
  have h' := Finset.card_eq_zero.mp h
  by_cases hi : b i=true
  · have H : i∈rareSet b := by simp [rareSet,hi]
    rw [h'] at H; simp at H
  · cases e : b i <;> simp_all

theorem rare_one (b : Fin n→Bool) : rareCount b=1 ↔ ∃ i, b=sole i := by
  classical
  constructor
  · intro h
    obtain ⟨i,hi⟩ := Finset.card_eq_one.mp h
    refine ⟨i,?_⟩
    funext j
    have H : b j=true ↔ j=i := by
      have hh : j∈rareSet b ↔ b j=true := by simp [rareSet]
      rw [hi,Finset.mem_singleton] at hh
      exact hh.symm
    by_cases hj : j=i
    · rw [H.mpr hj]; simp [sole,hj]
    · have hn : b j≠true := fun h => hj (H.mp h)
      cases e : b j <;> simp_all [sole]
  · rintro ⟨i,rfl⟩
    have H : rareSet (sole i)={i} := by ext j; simp [rareSet,sole]
    simp [rareCount,H]

theorem sole_injective (n : ℕ) : Function.Injective (sole (n:=n)) := by
  intro i j h
  have H := congrFun h i
  simpa [sole] using H.symm

theorem flag_nonneg (e : ℚ) (he : 0≤e) (he1 : e≤1) (b : Fin n→Bool) : 0≤flagWeight e b := by
  apply weights_nonneg
  intro x; cases x <;> simp [flagProb,he,he1]

theorem sole_weight (e : ℚ) (i : Fin n) : flagWeight e (sole i)=e*(1-e)^(n-1) := by
  unfold flagWeight weight
  rw [←Finset.mul_prod_erase _ _ (Finset.mem_univ i)]
  simp only [sole,decide_true,flagProb,if_true]
  congr 1
  calc
    _ = ∏ _j ∈ (Finset.univ : Finset (Fin n)).erase i, (1-e) := by
      apply Finset.prod_congr rfl
      intro j hj; simp [sole,flagProb,Finset.ne_of_mem_erase hj]
    _ = _ := by simp [Finset.card_erase_of_mem]

theorem rare_one_mass (e : ℚ) (n : ℕ) : ∑ b : Fin n→Bool, (if rareCount b=1 then flagWeight e b else 0) = (n:ℚ)*e*(1-e)^(n-1) := by
  classical
  rw [←Finset.sum_filter]
  have H : (Finset.univ.filter (fun b : Fin n→Bool => rareCount b=1)) = Finset.univ.image sole := by
    ext b
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_image]
    rw [rare_one]
    exact ⟨fun ⟨i,h⟩ => ⟨i,h.symm⟩,fun ⟨i,h⟩ => ⟨i,h.symm⟩⟩
  rw [H,Finset.sum_image (sole_injective n).injOn]
  simp [sole_weight,nsmul_eq_mul,mul_assoc]

theorem specified_mass (e : ℚ) (T : Finset (Fin n)) :
    (∑ b : Fin n→Bool, if (∀ i∈T, b i=true) then flagWeight e b else 0)=e^T.card := by
  classical
  have he (b : Fin n→Bool) : (if (∀ i∈T, b i=true) then flagWeight e b else 0)=
      ∏ i, (if i∈T → b i=true then flagProb e (b i) else 0) := by
    by_cases h : ∀ i∈T,b i=true
    · rw [if_pos h,flagWeight,weight]
      exact Finset.prod_congr rfl (fun i _ => (if_pos (h i)).symm)
    · push Not at h
      obtain ⟨i,hi,hb⟩ := h
      rw [if_neg (fun H => hb (H i hi))]
      exact (Finset.prod_eq_zero (Finset.mem_univ i) (if_neg (fun H => hb (H hi)))).symm
  simp_rw [he]
  rw [←Fintype.prod_sum (fun i (b : Bool) => if i∈T → b=true then flagProb e b else 0)]
  have hi (i : Fin n) : ∑ b : Bool, (if i∈T → b=true then flagProb e b else 0)=if i∈T then e else 1 := by
    rw [show (Finset.univ : Finset Bool)={false,true} by decide]
    by_cases h : i∈T <;> simp [flagProb,h]
  simp_rw [hi]
  rw [←Finset.prod_filter]
  simp

theorem rare_two_mass_bound (e : ℚ) (he : 0≤e) (he1 : e≤1) (n : ℕ) :
    (∑ b : Fin n→Bool, if 2≤rareCount b then flagWeight e b else 0) ≤ (n:ℚ)^2*e^2 := by
  classical
  have H (b : Fin n→Bool) : (if 2≤rareCount b then flagWeight e b else 0) ≤
      ∑ i : Fin n, ∑ j : Fin n, if i≠j ∧ b i=true ∧ b j=true then flagWeight e b else 0 := by
    have hn (i j : Fin n) : 0≤(if i≠j ∧ b i=true ∧ b j=true then flagWeight e b else 0) := by split <;> first | exact flag_nonneg e he he1 b | norm_num
    by_cases h : 2≤rareCount b
    · rw [if_pos h]
      have hcard : 1<(rareSet b).card := h
      obtain ⟨i,hi,j,hj,hij⟩ := Finset.one_lt_card.mp hcard
      have H₁ : (∑ j : Fin n, if i≠j ∧ b i=true ∧ b j=true then flagWeight e b else 0) ≤ ∑ k : Fin n, ∑ l : Fin n, if k≠l ∧ b k=true ∧ b l=true then flagWeight e b else 0 := Finset.single_le_sum (fun k (_ : k∈Finset.univ) => Finset.sum_nonneg (fun l _ => hn k l)) (Finset.mem_univ i)
      have H₂ : (if i≠j ∧ b i=true ∧ b j=true then flagWeight e b else 0) ≤ ∑ l : Fin n, if i≠l ∧ b i=true ∧ b l=true then flagWeight e b else 0 := Finset.single_le_sum (fun l (_ : l∈Finset.univ) => hn i l) (Finset.mem_univ j)
      rw [if_pos ⟨hij,(Finset.mem_filter.mp hi).2,(Finset.mem_filter.mp hj).2⟩] at H₂
      exact le_trans H₂ H₁
    · rw [if_neg h]
      exact Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => hn i j))
  refine le_trans (Finset.sum_le_sum (fun b _ => H b)) ?_
  rw [Finset.sum_comm]
  have heq : (∑ i : Fin n, ∑ b : Fin n→Bool, ∑ j : Fin n, if i≠j ∧ b i=true ∧ b j=true then flagWeight e b else 0) =
    ∑ i : Fin n, ∑ j : Fin n, ∑ b : Fin n→Bool, if i≠j ∧ b i=true ∧ b j=true then flagWeight e b else 0 := by
    apply Finset.sum_congr rfl
    intro i _; rw [Finset.sum_comm]
  rw [heq]
  calc
    _ ≤ ∑ _i : Fin n, ∑ _j : Fin n, e^2 := by
      apply Finset.sum_le_sum; intro i _
      apply Finset.sum_le_sum; intro j _
      by_cases hij : i=j
      · subst j; simp; positivity
      · have hT (b : Fin n→Bool) : (i≠j ∧ b i=true ∧ b j=true) ↔ ∀ k∈({i,j}:Finset (Fin n)), b k=true := by simp [hij,Finset.forall_mem_insert]
        simp_rw [hT]
        rw [specified_mass]
        simp [hij]
    _ = _ := by simp [nsmul_eq_mul,pow_two,mul_assoc]


theorem rare_two_mass_sharp (e : ℚ) (he : 0≤e) (he1 : e≤1) (n : ℕ) :
    (∑ b : Fin n→Bool, if 2≤rareCount b then flagWeight e b else 0) ≤ ((n:ℚ)*((n:ℚ)-1)/2)*e^2 := by
  classical
  let T := (Finset.univ : Finset (Fin n)).offDiag
  let f (b : Fin n→Bool) (q : Fin n×Fin n) : ℚ := if b q.1=true ∧ b q.2=true then flagWeight e b else 0
  have H (b : Fin n→Bool) : 2*(if 2≤rareCount b then flagWeight e b else 0) ≤ ∑ q∈T,f b q := by
    have hnon (q : Fin n×Fin n) : 0≤f b q := by unfold f; split <;> first | exact flag_nonneg e he he1 b | norm_num
    by_cases h : 2≤rareCount b
    · rw [if_pos h]
      have hc : 1<(rareSet b).card := h
      obtain ⟨i,hi,j,hj,hij⟩ := Finset.one_lt_card.mp hc
      have hq : (i,j)∈T := by simp [T,Finset.mem_offDiag,hij]
      have hq' : (j,i)∈T.erase (i,j) := by simp [T,Finset.mem_offDiag,Ne.symm hij,hij]
      have hbi : b i=true := (Finset.mem_filter.mp hi).2
      have hbj : b j=true := (Finset.mem_filter.mp hj).2
      rw [←Finset.sum_erase_add _ _ hq]
      have H₂ : f b (j,i) ≤ ∑ q∈T.erase (i,j),f b q := Finset.single_le_sum (fun q _ => hnon q) hq'
      simp [f,hbi,hbj] at H₂ ⊢
      linarith
    · rw [if_neg h,mul_zero]
      exact Finset.sum_nonneg (fun q _ => hnon q)
  have Htot : 2*(∑ b : Fin n→Bool, if 2≤rareCount b then flagWeight e b else 0) ≤ ∑ b : Fin n→Bool, ∑ q∈T,f b q := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun b _ => H b)
  rw [Finset.sum_comm] at Htot
  have hmass : ∑ q∈T, ∑ b : Fin n→Bool, f b q = (T.card:ℚ)*e^2 := by
    calc
      _ = ∑ _q ∈ T,e^2 := by
        apply Finset.sum_congr rfl
        intro q hq
        have hne : q.1≠q.2 := (Finset.mem_offDiag.mp hq).2.2
        have hT (b : Fin n→Bool) : (b q.1=true ∧ b q.2=true) ↔ ∀ k∈({q.1,q.2}:Finset (Fin n)),b k=true := by simp [Finset.forall_mem_insert]
        unfold f; simp_rw [hT]
        rw [specified_mass]; simp [hne]
      _ = _ := by simp [nsmul_eq_mul]
  rw [hmass] at Htot
  by_cases hn : n=0
  · subst n; simp [rareCount,rareSet]
  · have hcard : (T.card:ℚ)=(n:ℚ)*((n:ℚ)-1) := by
      have hh : T.card=n*(n-1) := by simp [T,Finset.offDiag_card,Nat.mul_sub_left_distrib]
      rw [hh,Nat.cast_mul,Nat.cast_sub (Nat.pos_of_ne_zero hn),Nat.cast_one]
    rw [hcard] at Htot
    linarith

end Zhu

#print axioms Zhu.rareSet
#print axioms Zhu.rareCount
#print axioms Zhu.rare_zero
#print axioms Zhu.rare_one
#print axioms Zhu.sole_injective
#print axioms Zhu.flag_nonneg
#print axioms Zhu.sole_weight
#print axioms Zhu.rare_one_mass
#print axioms Zhu.specified_mass
#print axioms Zhu.rare_two_mass_bound
#print axioms Zhu.rare_two_mass_sharp
