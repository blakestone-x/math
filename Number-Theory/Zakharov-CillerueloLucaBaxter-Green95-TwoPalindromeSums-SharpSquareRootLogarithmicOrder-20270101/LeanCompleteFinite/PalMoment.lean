import MultiInject
namespace Palindrome
open scoped BigOperators
noncomputable section
variable {α β:Type*}

def eventMass (A:Finset α) (e:α → Prop) [DecidablePred e]:ℝ:=(A.filter e).card

def indicator (e:Prop) [Decidable e]:ℝ:=if e then 1 else 0

def tests (B:Finset β) (E:β → α → Prop) [∀b,DecidablePred (E b)] (x:α):ℝ:=
  ∑b∈B,indicator (E b x)

theorem indicator_sum (A:Finset α) (e:α → Prop) [DecidablePred e]:
    ∑x∈A,indicator (e x)=eventMass A e:=by
  simp [indicator,eventMass]

theorem tests_first (A:Finset α) (B:Finset β) (E:β → α → Prop) [∀b,DecidablePred (E b)]:
    ∑x∈A,tests B E x=∑b∈B,eventMass A (E b):=by
  unfold tests
  rw [Finset.sum_comm]
  simp_rw [indicator_sum]

theorem tests_second (A:Finset α) (B:Finset β) (E:β → α → Prop) [∀b,DecidablePred (E b)]:
    ∑x∈A,tests B E x^2=∑b∈B,∑c∈B,eventMass A (fun x=>E b x   ∧   E c x):=by
  simp only [tests,pow_two,Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro b hb
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro c hc
  rw [←indicator_sum A (fun x=>E b x   ∧   E c x)]
  apply Finset.sum_congr rfl
  intro x _
  by_cases h:E b x <;> by_cases h':E c x <;> simp [indicator,h,h']

theorem second_bound [DecidableEq β] (A:Finset α) (B:Finset β) (E:β → α → Prop) [∀b,DecidablePred (E b)]
    (η C:ℝ) (_hη:0  ≤  η) (hC:0  ≤  C)
    (hfirst:∀ b∈B,eventMass A (E b)=(A.card:ℝ)*η)
    (hcross:∀ b∈B,∀ c∈B,b  ≠  c → eventMass A (fun x=>E b x   ∧   E c x)  ≤  (A.card:ℝ)*C*η^2):
    ∑x∈A,tests B E x^2  ≤  (A.card:ℝ)*((B.card:ℝ)*η+C*((B.card:ℝ)*η)^2):=by
  rw [tests_second]
  have each (b:β) (hb:b∈B):∑c∈B,eventMass A (fun x=>E b x   ∧   E c x)  ≤  
      (A.card:ℝ)*η+(B.card:ℝ)*((A.card:ℝ)*C*η^2):=by
    rw [←Finset.sum_erase_add _ _ hb]
    have Hd:eventMass A (fun x=>E b x   ∧   E b x)=eventMass A (E b):=by simp [eventMass]
    rw [Hd,hfirst b hb]
    have Hs:∑c∈B.erase b,eventMass A (fun x=>E b x   ∧   E c x)  ≤  ∑c∈B.erase b,(A.card:ℝ)*C*η^2:=by
      apply Finset.sum_le_sum
      intro c hc
      exact hcross b hb c (Finset.mem_of_mem_erase hc) (Ne.symm (Finset.ne_of_mem_erase hc))
    rw [Finset.sum_const,nsmul_eq_mul] at Hs
    have Hcard:((B.erase b).card:ℝ)  ≤  B.card:=by exact_mod_cast Finset.card_le_card (Finset.erase_subset b B)
    have HP:0  ≤  (A.card:ℝ)*C*η^2:=by positivity
    nlinarith [mul_le_mul_of_nonneg_right Hcard HP]
  calc
    _   ≤   ∑b∈B,((A.card:ℝ)*η+(B.card:ℝ)*((A.card:ℝ)*C*η^2)):=Finset.sum_le_sum each
    _ = _ :=by rw [Finset.sum_const,nsmul_eq_mul]; ring

theorem moment_positive_probability [DecidableEq β] (A:Finset α) (B:Finset β) (E:β → α → Prop) [∀b,DecidablePred (E b)]
    (η C:ℝ) (hη:0  ≤  η) (hC:0  ≤  C)
    (hfirst:∀ b∈B,eventMass A (E b)=(A.card:ℝ)*η)
    (hcross:∀ b∈B,∀ c∈B,b  ≠  c → eventMass A (fun x=>E b x   ∧   E c x)  ≤  (A.card:ℝ)*C*η^2):
    let U:=A.filter (fun x=>0<tests B E x)
    ((A.card:ℝ)*(B.card:ℝ)*η)^2  ≤  (U.card:ℝ)*(A.card:ℝ)*((B.card:ℝ)*η+C*((B.card:ℝ)*η)^2):=by
  classical
  dsimp
  let U:=A.filter (fun x=>0<tests B E x)
  have Hpos(x:α):0  ≤  tests B E x:=by apply Finset.sum_nonneg; intro b hb; unfold indicator; split <;> norm_num
  have Hs:∑x∈U,tests B E x=∑x∈A,tests B E x:=by
    apply Finset.sum_subset (Finset.filter_subset _ _)
    intro x hx hU
    have H:¬0<tests B E x:=fun h=>hU (Finset.mem_filter.mpr ⟨hx,h⟩)
    exact le_antisymm (le_of_not_gt H) (Hpos x)
  have H1:∑x∈U,tests B E x=(A.card:ℝ)*(B.card:ℝ)*η:=by
    rw [Hs,tests_first]
    rw [Finset.sum_congr rfl hfirst,Finset.sum_const,nsmul_eq_mul]
    ring
  have H2:∑x∈U,tests B E x^2  ≤  ∑x∈A,tests B E x^2:=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) (fun x _ _=>sq_nonneg _)
  have HH:(∑x∈U,tests B E x)^2  ≤  (U.card:ℝ)*∑x∈U,tests B E x^2:=by
    simpa using Finset.sum_mul_sq_le_sq_mul_sq U (fun _=> (1:ℝ)) (tests B E)
  rw [H1] at HH
  have H3:=second_bound A B E η C hη hC hfirst hcross
  calc
    _   ≤   (U.card:ℝ)*∑x∈U,tests B E x^2:=HH
    _   ≤   (U.card:ℝ)*∑x∈A,tests B E x^2:=mul_le_mul_of_nonneg_left H2 (by positivity)
    _   ≤   _ :=by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left H3 (by positivity)

theorem block_probability_lower [DecidableEq β] (A:Finset α) (B:Finset β)
    (E:β → α → Prop) [∀b,DecidablePred (E b)]
    (η C a:ℝ) (hη:0 ≤ η) (hC:0 ≤ C) (ha:0<a) (hA:0<A.card)
    (hm:2*a ≤ (B.card:ℝ)*η)
    (hfirst:∀ b∈B,eventMass A (E b)=(A.card:ℝ)*η)
    (hcross:∀ b∈B,∀ c∈B,b ≠ c → eventMass A (fun x=>E b x  ∧  E c x) ≤ (A.card:ℝ)*C*η^2):
    2*a/(1+2*C*a) ≤ (A.filter (fun x=>0<tests B E x)).card/(A.card:ℝ):=by
  classical
  let U:=A.filter (fun x=>0<tests B E x)
  let u:ℝ:=U.card
  let N:ℝ:=A.card
  let M:ℝ:=(B.card:ℝ)*η
  have H:(N*M)^2 ≤ u*N*(M+C*M^2):=by
    simpa only [N,M,u,U,mul_assoc] using moment_positive_probability A B E η C hη hC hfirst hcross
  have hN:0<N:=by dsimp [N]; exact_mod_cast hA
  have hM:0<M:=by dsimp [M]; linarith
  have H0:N*M ≤ u*(1+C*M):=by
    by_contra hn
    have hh:u*(1+C*M)<N*M:=lt_of_not_ge hn
    have HH:=mul_lt_mul_of_pos_right hh (mul_pos hN hM)
    nlinarith only [H,HH]
  have hd:0<1+C*M:=by positivity
  have hd':0<1+2*C*a:=by positivity
  have h1:M/(1+C*M) ≤ u/N:=by
    apply (div_le_div_iff₀ hd hN).mpr
    nlinarith only [H0]
  have h2:2*a/(1+2*C*a) ≤ M/(1+C*M):=by
    apply (div_le_div_iff₀ hd' hd).mpr
    change 2*a ≤ M at hm
    nlinarith only [hm]
  exact h2.trans h1

end
end Palindrome
#print axioms Palindrome.block_probability_lower
#print axioms Palindrome.tests_first
#print axioms Palindrome.tests_second
#print axioms Palindrome.second_bound
#print axioms Palindrome.moment_positive_probability
