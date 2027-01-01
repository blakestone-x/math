import H77Composite
namespace CameronH77
open Finset Letter
variable {ι:Type*} [Fintype ι] [Nonempty ι]
variable (p q:ι→ℕ) [∀ i,Fact (p i).Prime]
variable (c:∀ i,(ZMod (p i))ˣ)
def L:ℕ:=∏ i,q i
omit [Nonempty ι] in
theorem prod_q_dvd (q:ι→ℕ) (hq:∀ i,(q i).Prime) (hi:Function.Injective q)
    {n:ℕ} (hd:∀ i,q i∣n):L q∣n := by
  classical
  unfold L
  generalize (univ:Finset ι)=s
  induction s using Finset.induction_on with
  | empty=>simp
  | @insert i s his ih=>
    rw [Finset.prod_insert his]
    have H:Nat.Coprime (q i) (∏ j∈s,q j):=
      Nat.Coprime.prod_right (fun j hj=>(Nat.coprime_primes (hq i) (hq j)).mpr
        (fun he=>his (hi he ▸ hj)))
    exact H.mul_dvd_of_dvd_of_dvd (hd i) ih
omit [Nonempty ι] in
theorem L_odd (hq:∀ i,Odd (q i)):Odd (L q) := by
  classical
  unfold L
  generalize (univ:Finset ι)=s
  induction s using Finset.induction_on with
  | empty=>simp
  | @insert i s his ih=>rw [Finset.prod_insert his];exact (hq i).mul ih
omit [Nonempty ι] in
theorem L_pos (hq:∀ i,(q i).Prime):0<L q := Finset.prod_pos (fun i _=>(hq i).pos)
omit [Nonempty ι] in
theorem q_dvd_L (i:ι):q i∣L q:=Finset.dvd_prod_of_mem q (mem_univ i)
theorem signed_length_lower (hq:∀ i,(q i).Prime) (hi:Function.Injective q)
    (hc:∀ i,orderOf (c i)=q i) (u v:ℕ) (w:List Letter)
    (hw:Derangement (permA p c u v) (permB p u v) w):L q+1≤w.length := by
  have hd:∀ i,q i∣(exponent w).natAbs:=by
    intro i
    have H:((q i:ℕ):ℤ)∣exponent w:=by
      rw [←hc i]
      exact orderOf_dvd_iff_zpow_eq_one.mpr (no_fixed_requires_multiplier_one (c i) w (derangement_line p c u v w hw i))
    exact Int.ofNat_dvd_left.mp H
  have H:=prod_q_dvd q hq hi hd
  have hpos:0<(exponent w).natAbs:=Int.natAbs_pos.mpr (derangement_exp_ne_zero p c u v w hw)
  have hl:=Nat.le_of_dvd hpos H
  have ha:=exponent_le_countA w
  have hb:=derangement_countB_pos p c u v w hw
  rw [length_counts]
  omega
omit [Nonempty ι] in
theorem positive_word_witness (hq:∀ i,Odd (q i)) (hc:∀ i,orderOf (c i)=q i) (u v:ℕ):
    ∃ w:List Letter,Positive w∧Derangement (permA p c u v) (permB p u v) w∧w.length=L q+1 := by
  let w:=List.replicate (L q) A++[B]
  have hp:∀ i,c i^L q=1:=fun i=>orderOf_dvd_iff_pow_eq_one.mp (hc i ▸ q_dvd_L q i)
  refine ⟨w,?_,composite_witness p c u v (L q) (L_odd q hq) hp,by simp [w]⟩
  intro l hl
  rcases List.mem_append.mp hl with h|h
  · exact Or.inl (List.eq_of_mem_replicate h)
  · exact Or.inr (by simpa using h)
theorem exact_minimum_both (hq:∀ i,(q i).Prime) (hodd:∀ i,Odd (q i))
    (hi:Function.Injective q) (hc:∀ i,orderOf (c i)=q i) (u v:ℕ) :
    (∀ w:List Letter,Derangement (permA p c u v) (permB p u v) w→L q+1≤w.length)∧
    ∃ w:List Letter,Positive w∧Derangement (permA p c u v) (permB p u v) w∧w.length=L q+1 :=
  ⟨fun w hw=>signed_length_lower p q c hq hi hc u v w hw,positive_word_witness p q c hodd hc u v⟩
omit [Fintype ι] [Nonempty ι] in
theorem exists_multipliers (hq:∀ i,(q i).Prime) (hd:∀ i,q i∣p i-1):
    ∃ c:∀ i,(ZMod (p i))ˣ,∀ i,orderOf (c i)=q i := by
  classical
  have H:∀ i,∃ ci:(ZMod (p i))ˣ,orderOf ci=q i:=by
    intro i
    letI:Fact (q i).Prime:=⟨hq i⟩
    apply exists_prime_orderOf_dvd_card
    rw [ZMod.card_units]
    exact hd i
  choose c hc using H
  exact ⟨c,hc⟩
omit [Nonempty ι] [∀ i,Fact (p i).Prime] in
theorem card_omega [∀ i,NeZero (p i)] (u v:ℕ):
    Fintype.card (Ω p u v)= (∑ i,p i)+2+2*u+3*v := by
  simp [Ω,Fintype.card_sigma,Fintype.card_sum,Fintype.card_prod,ZMod.card]
  omega
theorem padding_arithmetic (n:ℕ) (hn:2≤n):∃ u v:ℕ,n=2*u+3*v := by
  by_cases h:n%2=0
  · exact ⟨n/2,0,by omega⟩
  · exact ⟨(n-3)/2,1,by omega⟩
omit [Nonempty ι] [∀ i,Fact (p i).Prime] in
theorem exact_padded_degree [∀ i,NeZero (p i)] {n:ℕ}
    (hn:(∑ i,p i)+4≤n):
    ∃ u v,Fintype.card (Ω p u v)=n := by
  obtain ⟨u,v,h⟩:=padding_arithmetic (n-((∑ i,p i)+2)) (by omega)
  exact ⟨u,v,by rw [card_omega];omega⟩
theorem all_distinct_odd_prime_factors
    (hq:∀ i,(q i).Prime) (hodd:∀ i,2<q i)
    (hi:Function.Injective q) (hd:∀ i,q i∣p i-1) (u v:ℕ):
    ∃ a b:Equiv.Perm (Ω p u v),
      (∀ w,Derangement a b w→L q+1≤w.length)∧
      (∃ w,Positive w∧Derangement a b w∧w.length=L q+1)∧
      (∀ x,a x≠x∨b x≠x) := by
  obtain ⟨c,hc⟩:=exists_multipliers p q hq hd
  have ho:∀ i,Odd (q i):=fun i=>(hq i).odd_of_ne_two (ne_of_gt (hodd i))
  obtain ⟨h1,h2⟩:=exact_minimum_both p q c hq ho hi hc u v
  exact ⟨permA p c u v,permB p u v,h1,h2,no_singleton_orbits p c u v⟩
theorem padded_exact_derangement [∀ i,NeZero (p i)]
    (hq:∀ i,(q i).Prime) (hodd:∀ i,2<q i)
    (hi:Function.Injective q) (hd:∀ i,q i∣p i-1) {n:ℕ} (hn:(∑ i,p i)+4≤n):
    ∃ u v,Fintype.card (Ω p u v)=n∧∃ a b:Equiv.Perm (Ω p u v),
      (∀ w,Derangement a b w→L q+1≤w.length)∧
      (∃ w,Positive w∧Derangement a b w∧w.length=L q+1)∧
      (∀ x,a x≠x∨b x≠x) := by
  obtain ⟨u,v,h⟩:=exact_padded_degree p hn
  exact ⟨u,v,h,all_distinct_odd_prime_factors p q hq hodd hi hd u v⟩
end CameronH77

#print axioms CameronH77.L
#print axioms CameronH77.prod_q_dvd
#print axioms CameronH77.L_odd
#print axioms CameronH77.L_pos
#print axioms CameronH77.q_dvd_L
#print axioms CameronH77.signed_length_lower
#print axioms CameronH77.positive_word_witness
#print axioms CameronH77.exact_minimum_both
#print axioms CameronH77.exists_multipliers
#print axioms CameronH77.card_omega
#print axioms CameronH77.padding_arithmetic
#print axioms CameronH77.exact_padded_degree
#print axioms CameronH77.all_distinct_odd_prime_factors
#print axioms CameronH77.padded_exact_derangement
