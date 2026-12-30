import Mathlib.Tactic
open scoped BigOperators
namespace HadamardDifference
noncomputable section
def pairs (Z:Finset Nat) := (Z×ˢZ).filter (fun p=>p.1<p.2)
def delta (p:Nat×Nat) : Nat := p.2-p.1
def fiber (Z:Finset Nat) (d:Nat) := (pairs Z).filter (fun p=>delta p=d)
def firsts (Z:Finset Nat) (d:Nat) := (fiber Z d).image Prod.fst
theorem pairs_card (Z:Finset Nat) :
    2*(pairs Z).card=Z.card*(Z.card-1) := by
  classical
  let U := (Z×ˢZ).filter (fun p:Nat×Nat=>p.2<p.1)
  let E := (Z×ˢZ).filter (fun p:Nat×Nat=>p.1=p.2)
  have hswap:(pairs Z).image Prod.swap=U := by
    ext p
    constructor
    · intro h
      obtain ⟨q,hq,he⟩:=Finset.mem_image.mp h
      rw [←he]
      simp [pairs,U] at hq ⊢
      exact ⟨⟨hq.1.2,hq.1.1⟩,hq.2⟩
    · intro h
      refine Finset.mem_image.mpr ⟨p.swap,?_,by simp⟩
      simp [pairs,U] at h ⊢
      exact ⟨⟨h.1.2,h.1.1⟩,h.2⟩
  have hU:U.card=(pairs Z).card := by
    rw [←hswap,Finset.card_image_of_injective]
    exact Prod.swap_injective
  have hE:E=Z.image (fun n=>(n,n)) := by
    ext p
    constructor
    · intro h
      simp [E] at h
      exact Finset.mem_image.mpr ⟨p.1,h.1.1,Prod.ext rfl h.2⟩
    · intro h
      obtain ⟨n,hn,rfl⟩:=Finset.mem_image.mp h
      simp [E,hn]
  have hEc:E.card=Z.card := by rw [hE,Finset.card_image_of_injective]; exact fun _ _ h=>congrArg Prod.fst h
  have hdis:Disjoint (pairs Z) U := by
    apply Finset.disjoint_left.mpr
    intro p h1 h2
    simp [pairs,U] at h1 h2
    omega
  have hdis2:Disjoint (pairs Z∪U) E := by
    apply Finset.disjoint_left.mpr
    intro p h1 h2
    simp [pairs,U,E] at h1 h2
    rcases h1 with h|h <;> omega
  have hall:(pairs Z∪U)∪E=Z×ˢZ := by
    ext p
    simp [pairs,U,E]
    have h: p.1<p.2∨p.2<p.1∨p.1=p.2 := by omega
    tauto
  have hc:=congrArg Finset.card hall
  rw [Finset.card_union_of_disjoint hdis2,Finset.card_union_of_disjoint hdis,hU,hEc,Finset.card_product] at hc
  by_cases h:Z.card=0
  · simp [h] at hc ⊢
    omega
  · have h1:Z.card*(Z.card-1)+Z.card=Z.card*Z.card := by
      rw [Nat.mul_sub,Nat.mul_one,Nat.sub_add_cancel (by nlinarith : Z.card≤Z.card*Z.card)]
    omega
theorem firsts_card (Z:Finset Nat) (d:Nat) : (firsts Z d).card=(fiber Z d).card := by
  unfold firsts
  apply Finset.card_image_iff.mpr
  intro p hp q hq he
  simp [fiber,pairs,delta] at hp hq
  apply Prod.ext he
  omega
theorem firsts_subset (Z:Finset Nat) (d:Nat) : firsts Z d ⊆ Z := by
  intro n hn
  obtain ⟨p,hp,rfl⟩:=Finset.mem_image.mp hn
  simp [fiber,pairs] at hp
  exact hp.1.1.1
theorem firsts_pair (Z:Finset Nat) (d n:Nat) (hn:n∈firsts Z d) : n∈Z∧n+d∈Z := by
  obtain ⟨p,hp,rfl⟩:=Finset.mem_image.mp hn
  simp [fiber,pairs,delta] at hp
  have h:p.1+d=p.2 := by omega
  exact ⟨hp.1.1.1,h ▸ hp.1.1.2⟩
theorem difference_budget (Z:Finset Nat) (a N B:Nat)
    (hZ:∀n∈Z,a≤n∧n<a+N)
    (hB:∀d:Nat,0<d→d<N→(firsts Z d).card≤B) :
    Z.card*(Z.card-1)≤2*N*B := by
  have hmaps:Set.MapsTo delta (pairs Z : Set (Nat×Nat)) (Finset.Ioo 0 N : Set Nat) := by
    intro p hp
    change p∈pairs Z at hp
    change delta p∈Finset.Ioo 0 N
    simp [pairs] at hp
    have h1:=hZ p.1 hp.1.1
    have h2:=hZ p.2 hp.1.2
    simp [delta,Finset.mem_Ioo]
    omega
  have hsum:=Finset.card_eq_sum_card_fiberwise hmaps
  have hs2:(∑d∈Finset.Ioo 0 N,({p ∈ pairs Z | delta p=d}).card)≤∑d∈Finset.Ioo 0 N,B := by
    apply Finset.sum_le_sum
    intro d hd
    change (fiber Z d).card≤B
    rw [←firsts_card]
    exact hB d (Finset.mem_Ioo.mp hd).1 (Finset.mem_Ioo.mp hd).2
  have hle:(pairs Z).card≤N*B := by
    rw [hsum]
    refine hs2.trans ?_
    simp only [Finset.sum_const,nsmul_eq_mul]
    exact Nat.mul_le_mul_right B (by simp)
  rw [←pairs_card,mul_assoc]
  exact Nat.mul_le_mul_left 2 hle
theorem difference_budget_weighted (Z:Finset Nat) (a N B L:Nat)
    (hZ:∀n∈Z,a≤n∧n<a+N)
    (hB:∀d:Nat,0<d→d<N→(firsts Z d).card*L≤B) :
    Z.card*(Z.card-1)*L≤2*N*B := by
  have hmaps:Set.MapsTo delta (pairs Z : Set (Nat×Nat)) (Finset.Ioo 0 N : Set Nat) := by
    intro p hp
    change p∈pairs Z at hp
    change delta p∈Finset.Ioo 0 N
    simp [pairs] at hp
    have h1:=hZ p.1 hp.1.1
    have h2:=hZ p.2 hp.1.2
    simp [delta,Finset.mem_Ioo]
    omega
  have hsum:=Finset.card_eq_sum_card_fiberwise hmaps
  have hs2:(∑d∈Finset.Ioo 0 N,({p ∈ pairs Z | delta p=d}).card*L)≤∑d∈Finset.Ioo 0 N,B := by
    apply Finset.sum_le_sum
    intro d hd
    change (fiber Z d).card*L≤B
    rw [←firsts_card]
    exact hB d (Finset.mem_Ioo.mp hd).1 (Finset.mem_Ioo.mp hd).2
  have hle:(pairs Z).card*L≤N*B := by
    rw [hsum,Finset.sum_mul]
    refine hs2.trans ?_
    simp only [Finset.sum_const,nsmul_eq_mul]
    exact Nat.mul_le_mul_right B (by simp)
  rw [←pairs_card,mul_assoc,mul_assoc]
  exact Nat.mul_le_mul_left 2 hle
section PolynomialCore
open Polynomial
variable {K:Type*} [Field K]
def polyDiff (p:Polynomial K) (h a b:K) : Polynomial K :=
  C a * p.comp (X+C h) - C b * p
def weight (p:Polynomial K) : Nat := by classical exact if p=0 then 0 else p.natDegree+1
theorem shift_degree (p:Polynomial K) (h:K) :
    (p.comp (X+C h)).natDegree=p.natDegree := by rw [natDegree_comp,natDegree_X_add_C,mul_one]
theorem shift_top (p:Polynomial K) (h:K) :
    (p.comp (X+C h)).coeff p.natDegree=p.leadingCoeff := by
  rw [←shift_degree p h,coeff_natDegree,leadingCoeff_comp (by rw [natDegree_X_add_C]; decide),leadingCoeff_X_add_C,one_pow,mul_one]
theorem diff_degree_le (p:Polynomial K) (h a b:K) (ha:a≠0) (hb:b≠0) :
    (polyDiff p h a b).natDegree≤p.natDegree := by
  unfold polyDiff
  exact (natDegree_sub_le _ _).trans (by rw [natDegree_C_mul ha,natDegree_C_mul hb,shift_degree,max_self])
theorem diff_top (p:Polynomial K) (h a b:K) :
    (polyDiff p h a b).coeff p.natDegree=(a-b)*p.leadingCoeff := by
  rw [polyDiff,coeff_sub,coeff_C_mul,coeff_C_mul,shift_top,coeff_natDegree]
  ring
theorem diff_unequal (p:Polynomial K) (h a b:K) (hp:p≠0) (ha:a≠0) (hb:b≠0) (hab:a≠b) :
    polyDiff p h a b≠0 ∧ (polyDiff p h a b).natDegree=p.natDegree := by
  have htop:(polyDiff p h a b).coeff p.natDegree≠0 := by
    rw [diff_top]
    exact mul_ne_zero (sub_ne_zero.mpr hab) (leadingCoeff_ne_zero.mpr hp)
  exact ⟨fun hz=>htop (by rw [hz,coeff_zero]),natDegree_eq_of_le_of_coeff_ne_zero (diff_degree_le p h a b ha hb) htop⟩
theorem diff_equal_weight (p:Polynomial K) (h a:K) (hp:p≠0) (ha:a≠0) :
    weight (polyDiff p h a a)<weight p := by
  by_cases hz:polyDiff p h a a=0
  · simp [weight,hz,hp]
  · have hd:=diff_degree_le p h a a ha ha
    have ht:(polyDiff p h a a).coeff p.natDegree=0 := by rw [diff_top,sub_self,zero_mul]
    have hl:(polyDiff p h a a).natDegree<p.natDegree := by
      by_contra! hbad
      have he:=le_antisymm hd hbad
      rw [←he,coeff_natDegree] at ht
      exact (leadingCoeff_ne_zero.mpr hz) ht
    simp [weight,hp,hz,hl]
theorem diff_weight_le (p:Polynomial K) (h a b:K) (ha:a≠0) (hb:b≠0) :
    weight (polyDiff p h a b)≤weight p := by
  by_cases hp:p=0
  · subst p; simp [polyDiff,weight]
  · by_cases hab:a=b
    · subst b; exact (diff_equal_weight p h a hp ha).le
    · obtain ⟨hn,he⟩:=diff_unequal p h a b hp ha hb hab
      simp [weight,hp,hn,he]
variable {I:Type*} (s:Finset I) (root:I→K) (P:I→Polynomial K)
def series (n:Nat) : K := ∑i∈s,(P i).eval (n:K)*(root i)^n
def order : Nat := ∑i∈s,weight (P i)
def differenced (i₀:I) (d:Nat) (i:I) : Polynomial K :=
  polyDiff (P i) (d:K) ((root i)^d) ((root i₀)^d)
theorem diff_series (i₀:I) (d n:Nat) :
    series s root (differenced root P i₀ d) n =
      series s root P (n+d)-(root i₀)^d*series s root P n := by
  unfold series differenced polyDiff
  rw [Finset.mul_sum,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  simp only [eval_sub,eval_C_mul,eval_comp,eval_add,eval_X,eval_C,Nat.cast_add,pow_add]
  ring
theorem diff_order_drop (i₀:I) (d:Nat) (hi₀:i₀∈s) (hp:P i₀≠0)
    (hroot:∀i∈s,root i≠0) : order s (differenced root P i₀ d)<order s P := by
  unfold order differenced
  apply Finset.sum_lt_sum
  · intro i hi
    exact diff_weight_le (P i) _ _ _ (pow_ne_zero _ (hroot i hi)) (pow_ne_zero _ (hroot i₀ hi₀))
  · exact ⟨i₀,hi₀,diff_equal_weight _ _ _ hp (pow_ne_zero _ (hroot i₀ hi₀))⟩
theorem diff_survival (i₀ i:I) (d:Nat) (hp:P i≠0) (hroot0:root i₀≠0) (hroot:root i≠0)
    (hd:(root i)^d≠(root i₀)^d) :
    differenced root P i₀ d i≠0 := (diff_unequal _ _ _ _ hp (pow_ne_zero _ hroot) (pow_ne_zero _ hroot0) hd).1
theorem diff_zero_firsts {Z:Finset Nat} (hz:∀n∈Z,series s root P n=0) (i₀:I) (d:Nat) :
    ∀n∈firsts Z d,series s root (differenced root P i₀ d) n=0 := by
  intro n hn
  obtain ⟨h1,h2⟩:=firsts_pair Z d n hn
  rw [diff_series,hz _ h1,hz _ h2,mul_zero,sub_zero]
theorem order_positive {i:I} (hi:i∈s) (hp:P i≠0) : 0<order s P := by
  have h:=Finset.single_le_sum (f:=fun i=>weight (P i)) (fun _ _=>Nat.zero_le _) hi
  simp [weight,hp] at h
  exact lt_of_lt_of_le (Nat.zero_lt_succ _) h
theorem single_active_series {i₀:I} (hi₀:i₀∈s) (hs:∀i∈s,i≠i₀→P i=0) (n:Nat) :
    series s root P n=(P i₀).eval (n:K)*root i₀^n := by
  unfold series
  exact Finset.sum_eq_single i₀ (fun i hi hne=>by simp [hs i hi hne]) (fun hn=>False.elim (hn hi₀))
theorem polynomial_zero_bound [CharZero K] (p:Polynomial K) (hp:p≠0) (Z:Finset Nat)
    (hz:∀n∈Z,p.eval (n:K)=0) : Z.card≤p.natDegree := by
  classical
  have hsub:Z.image (fun n:Nat=>(n:K)) ⊆ p.roots.toFinset := by
    intro x hx
    obtain ⟨n,hn,rfl⟩:=Finset.mem_image.mp hx
    rw [Multiset.mem_toFinset,mem_roots hp]
    exact hz n hn
  have hc:=Finset.card_le_card hsub
  rw [Finset.card_image_of_injective _ Nat.cast_injective] at hc
  have h1:=Multiset.toFinset_card_le p.roots
  have h2:=card_roots hp
  have h3:=degree_le_natDegree (p:=p)
  have h4:((p.roots.card:Nat):WithBot Nat)≤ (p.natDegree:WithBot Nat) := h2.trans h3
  exact hc.trans (h1.trans (by exact_mod_cast h4))
theorem single_active_bound [CharZero K] {i₀:I} (hi₀:i₀∈s) (hp:P i₀≠0)
    (hroot:root i₀≠0) (hs:∀i∈s,i≠i₀→P i=0) (Z:Finset Nat)
    (hz:∀n∈Z,series s root P n=0) : Z.card≤(P i₀).natDegree := by
  apply polynomial_zero_bound _ hp Z
  intro n hn
  have hh:=hz n hn
  rw [single_active_series s root P hi₀ hs] at hh
  exact (mul_eq_zero.mp hh).resolve_right (pow_ne_zero _ hroot)
theorem uniform_zero_bound [CharZero K] (D:Nat)
    (hroot:∀i∈s,root i≠0)
    (hnondeg:∀i∈s,∀j∈s,i ≠ j → ∀ d : Nat, 0 < d → root i ^ d ≠ root j ^ d)
    (hD:order s P≤D) (hactive:∃i∈s,P i≠0)
    (Z:Finset Nat) (a N M:Nat) (hM:1≤M) (hN:M^(2^D)≤N)
    (hZ:∀ n∈Z,a≤n∧n<a+N) (hz:∀n∈Z,series s root P n=0) :
    Z.card*M≤4*D*N := by
  classical
  induction D generalizing P Z a N M with
  | zero=>
    obtain ⟨i,hi,hp⟩:=hactive
    have h:=order_positive s P hi hp
    omega
  | succ D ih=>
    obtain ⟨i₀,hi₀,hp₀⟩:=hactive
    have hMN:M≤N := (Nat.le_pow (by positivity :0<2^(D+1))).trans hN
    by_cases hsingle:∀i∈s,i≠i₀→P i=0
    · have hK:=single_active_bound s root P hi₀ hp₀ (hroot i₀ hi₀) hsingle Z hz
      have hW:=Finset.single_le_sum (f:=fun i=>weight (P i)) (fun _ _=>Nat.zero_le _) hi₀
      have hdeg:(P i₀).natDegree+1≤D+1 := by simpa [weight,hp₀] using hW.trans hD
      calc Z.card*M≤(D+1)*N := Nat.mul_le_mul (hK.trans (by omega)) hMN
        _≤4*(D+1)*N := by nlinarith
    · push Not at hsingle
      obtain ⟨i,hi,hne,hpi⟩:=hsingle
      have hp:∀d:Nat,0<d→d<N→(firsts Z d).card*(M^2)≤4*D*N := by
        intro d hd hdN
        have hdrop:=diff_order_drop s root P i₀ d hi₀ hp₀ hroot
        have hD' : order s (differenced root P i₀ d)≤D := by omega
        have hactive' : ∃j∈s,differenced root P i₀ d j≠0 :=
          ⟨i,hi,diff_survival root P i₀ i d hpi (hroot i₀ hi₀) (hroot i hi) (hnondeg i hi i₀ hi₀ hne d hd)⟩
        have hN' : (M^2)^(2^D)≤N := by
          rw [←pow_mul]
          convert hN using 1
          rw [pow_succ]
          ring
        exact ih (differenced root P i₀ d) hD' hactive' (firsts Z d) a N (M^2)
          (by nlinarith) hN' (fun n hn=>hZ n (firsts_subset Z d hn)) (diff_zero_firsts s root P hz i₀ d)
      have hb:=difference_budget_weighted Z a N (4*D*N) (M^2) hZ hp
      by_cases hK:Z.card≤1
      · calc Z.card*M≤1*N := Nat.mul_le_mul hK hMN
          _≤4*(D+1)*N := by nlinarith
      · have hK2:2≤Z.card := by omega
        have hKmul:Z.card*Z.card≤2*(Z.card*(Z.card-1)) := by
          have hk:Z.card≤2*(Z.card-1) := by omega
          calc Z.card*Z.card≤Z.card*(2*(Z.card-1)) := Nat.mul_le_mul_left _ hk
            _=2*(Z.card*(Z.card-1)) := by ring
        have hsquare:(Z.card*M)^2≤(4*(D+1)*N)^2 := by
          calc (Z.card*M)^2=(Z.card*Z.card)*M^2 := by ring
            _≤2*(Z.card*(Z.card-1))*M^2 := Nat.mul_le_mul_right _ hKmul
            _=2*((Z.card*(Z.card-1))*M^2) := by ring
            _≤2*(2*N*(4*D*N)) := Nat.mul_le_mul_left _ hb
            _≤(4*(D+1)*N)^2 := by
              have hh:D≤(D+1)^2 := by nlinarith
              calc 2*(2*N*(4*D*N))=16*N^2*D := by ring
                _≤16*N^2*(D+1)^2 := Nat.mul_le_mul_left _ hh
                _=(4*(D+1)*N)^2 := by ring
        by_contra! hbad
        have hh:=Nat.pow_lt_pow_left hbad (by decide : (2:Nat)≠0)
        exact not_lt_of_ge hsquare hh
theorem uniform_zero_density [CharZero K] (D:Nat)
    (hroot:∀i∈s,root i≠0)
    (hnondeg:∀i∈s,∀j∈s,i≠j→∀ d:Nat,0<d → root i^d≠root j^d)
    (ε:ℝ) (he:0<ε) :
    ∃ N₀:Nat,∀ (P:I→Polynomial K),order s P≤D→(∃i∈s,P i≠0) →
      ∀ (Z:Finset Nat) (a N:Nat), N₀≤N →
      (∀ n∈Z,a≤n∧n<a+N) → (∀n∈Z,series s root P n=0) →
      (Z.card:ℝ)≤ε*N := by
  let M:Nat:=⌈4*(D:ℝ)/ε⌉₊+1
  have hm:1≤M := by dsimp [M]; omega
  have hm':4*(D:ℝ)≤ε*M := by
    have h:=Nat.le_ceil (4*(D:ℝ)/ε)
    have hM:4*(D:ℝ)/ε≤M := by dsimp [M]; push_cast; linarith
    simpa [mul_comm] using (div_le_iff₀ he).mp hM
  refine ⟨M^(2^D),?_⟩
  intro P hD ha Z a N hN hZ hz
  have h:=uniform_zero_bound s root P D hroot hnondeg hD ha Z a N M hm hN hZ hz
  have h1:(Z.card:ℝ)*M≤4*(D:ℝ)*N := by exact_mod_cast h
  have h2:=mul_le_mul_of_nonneg_right hm' (Nat.cast_nonneg N : (0:ℝ)≤N)
  have hMpos:(0:ℝ)<M := by exact_mod_cast hm
  exact le_of_mul_le_mul_right (by nlinarith : (Z.card:ℝ)*M≤(ε*N)*M) hMpos
theorem exp_poly_independence [CharZero K]
    (hroot:∀i∈s,root i≠0)
    (hnondeg:∀i∈s,∀j∈s,i≠j→∀ d:Nat,0<d → root i^d≠root j^d)
    (hz:∀n:Nat,series s root P n=0) :
    ∀i∈s,P i=0 := by
  intro i hi
  by_contra hp
  let D:=order s P
  let M:=4*D+1
  let N:=M^(2^D)
  have hM:1≤M := by dsimp [M]; omega
  have hN:0<N := by dsimp only [N]; positivity
  have h:=uniform_zero_bound s root P D hroot hnondeg (le_rfl : order s P≤D) ⟨i,hi,hp⟩
    (Finset.range N) 0 N M hM le_rfl (by intro n hn; simp_all) (fun n _=>hz n)
  rw [Finset.card_range] at h
  have hcontra:M≤4*D := by apply Nat.le_of_mul_le_mul_right _ hN; simpa [mul_comm] using h
  dsimp [M] at hcontra
  omega
end PolynomialCore
end
end HadamardDifference

#print axioms HadamardDifference.pairs_card
#print axioms HadamardDifference.firsts_card
#print axioms HadamardDifference.firsts_subset
#print axioms HadamardDifference.firsts_pair
#print axioms HadamardDifference.difference_budget
#print axioms HadamardDifference.difference_budget_weighted
#print axioms HadamardDifference.shift_degree
#print axioms HadamardDifference.shift_top
#print axioms HadamardDifference.diff_degree_le
#print axioms HadamardDifference.diff_top
#print axioms HadamardDifference.diff_unequal
#print axioms HadamardDifference.diff_equal_weight
#print axioms HadamardDifference.diff_weight_le
#print axioms HadamardDifference.diff_series
#print axioms HadamardDifference.diff_order_drop
#print axioms HadamardDifference.diff_survival
#print axioms HadamardDifference.diff_zero_firsts
#print axioms HadamardDifference.order_positive
#print axioms HadamardDifference.single_active_series
#print axioms HadamardDifference.polynomial_zero_bound
#print axioms HadamardDifference.single_active_bound
#print axioms HadamardDifference.uniform_zero_bound
#print axioms HadamardDifference.uniform_zero_density
#print axioms HadamardDifference.exp_poly_independence
