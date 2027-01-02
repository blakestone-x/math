import PairZero
import CliqueMaximum
import CliqueScalar
import WeightedDeepest
open scoped BigOperators
namespace CaputoPair
open CaputoTuple
variable {A : Type*} [Fintype A] [DecidableEq A]
theorem pair_projection_at_adapted_max {K : ℕ} (hK : 2≤K) (hbig : 2*K^2≤Fintype.card A)
    {f : A→A→ℝ} (hf : Harmonic f) (S E : Finset A)
    (hS2 : 2≤S.card) (hSK : S.card≤K) (hkK : Eᶜ.card≤K)
    (hMpos : 0<cliqueScore f S)
    (hQ : ∀ B : Finset A,B.card≤K→|pairSum f B|≤cliqueScore f S*((B.card-1:ℕ):ℝ)) :
    |pairSum (pairAverage E f) S|≤standardRay S E*|pairSum f S| := by
  classical
  let n := Fintype.card A
  let L := S.card
  let k := Eᶜ.card
  let m := E.card
  let I := S∩Eᶜ
  let J := S∩E
  let a := I.card
  let s := J.card
  let M := cliqueScore f S
  have hkm : n=k+m := by
    have hc := Finset.card_le_univ E
    unfold n k m
    rw [Finset.card_compl]
    omega
  have hI : I⊆Eᶜ := Finset.inter_subset_right
  have hJ : J⊆E := Finset.inter_subset_right
  have hak : a≤k := Finset.card_le_card hI
  have hsm : s≤m := Finset.card_le_card hJ
  have haL : a≤L := Finset.card_le_card Finset.inter_subset_left
  have hsL : s≤L := Finset.card_le_card Finset.inter_subset_left
  have has : a+s=L := by
    unfold a s I J L
    have hd : Disjoint (S∩Eᶜ) (S∩E) := Finset.disjoint_left.mpr (fun x hx hy=>
      (Finset.mem_compl.mp (Finset.mem_inter.mp hx).2) (Finset.mem_inter.mp hy).2)
    rw [←Finset.card_union_of_disjoint hd]
    congr 1
    ext x
    simp
    tauto
  have hnL : L<n := by nlinarith
  have hm2 : 2≤m := by nlinarith
  have hR : standardRay S E=rayReal (n:ℝ) (L:ℝ) (m:ℝ) (s:ℝ) := by
    unfold standardRay rayReal
    rw [standard_rayleigh_formula S E (by omega) hnL (by omega),Finset.inter_comm]
  have hL1 : (0:ℝ)<(L:ℝ)-1 := by
    have h : (1:ℝ)<L := by exact_mod_cast (show 1<L by omega)
    linarith
  have hQeq : |pairSum f S|=M*((L:ℝ)-1) := by
    change |pairSum f S|=|pairSum f S|/((L:ℝ)-1)*((L:ℝ)-1)
    field_simp [hL1.ne']
  have hM : 0≤M := hMpos.le
  by_cases hk2 : k<2
  · have hz : pairSum (pairAverage E f) S=0 := by
      unfold pairSum
      apply Finset.sum_eq_zero
      intro x hx
      apply Finset.sum_eq_zero
      intro y hy
      exact pairAverage_zero_small E hf (by omega) x y
    rw [hz,abs_zero]
    exact mul_nonneg (standardRay_nonneg _ _) (abs_nonneg _)
  have hk2' : 2≤k := by omega
  by_cases hfull : a=L
  · have hS : S⊆Eᶜ := by
      intro x hx
      have heq : I=S := Finset.eq_of_subset_of_card_le Finset.inter_subset_left (by omega)
      exact hI (heq.symm ▸ hx)
    rw [pairSum_fixed E S f hS,hR]
    have hs0 : s=0 := by omega
    rw [hs0]
    simp [rayReal]
  by_cases haz : a=0
  · have hI0 : I=∅ := Finset.card_eq_zero.mp haz
    have hsEq : s=L := by omega
    have heq := pair_projected_sum_exact E S hf hm2
    change pairSum (pairAverage E f) S=(1-(s:ℝ)/(m:ℝ))*pairSum f I+
      ((s:ℝ)/(m:ℝ))*pairSum f (Eᶜ\I)-
      ((s:ℝ)*((m:ℝ)-s))/((m:ℝ)*((m:ℝ)-1))*pairSum f Eᶜ at heq
    rw [hI0,hsEq] at heq
    have hz : pairSum f (∅:Finset A)=0 := by simp [pairSum]
    rw [hz,mul_zero,zero_add,Finset.sdiff_empty] at heq
    have hbound := hQ Eᶜ hkK
    have hqT : |pairSum f Eᶜ|≤M*((k:ℝ)-1) := by
      change |pairSum f Eᶜ|≤M*((Eᶜ.card:ℝ)-1)
      simpa [M,Nat.cast_sub (show 1≤Eᶜ.card by omega)] using hbound
    rw [hR,hsEq,hQeq,heq]
    have hs := clique_disjoint_numeric_bound (n:=n) (L:=L) (k:=k) (m:=m) (K:=K) (M:=M)
      (by exact_mod_cast hK) (by exact_mod_cast hS2) (by exact_mod_cast hSK)
      (by exact_mod_cast hk2') (by exact_mod_cast hkK) (by exact_mod_cast hkm) (by exact_mod_cast hbig) hM hqT
    simpa only [mul_comm,mul_left_comm,mul_assoc] using hs
  have ha1 : 1≤a := by omega
  have haLt : a<L := by omega
  have hs1 : 1≤s := by omega
  let b := ((k-a-1:ℕ):ℝ)
  have hqI : |pairSum f I|≤M*((a:ℝ)-1) := by
    change |pairSum f I|≤M*((I.card:ℝ)-1)
    simpa [M,Nat.cast_sub (show 1≤I.card from ha1)] using hQ I (by omega)
  have hcB : (Eᶜ\I).card=k-a := by rw [Finset.card_sdiff,Finset.inter_eq_left.mpr hI]
  have hqB : |pairSum f (Eᶜ\I)|≤M*b := by
    unfold b
    rw [←hcB]
    exact hQ _ (by omega)
  have hb : b≤(k:ℝ)-a := by
    unfold b
    rw [←Nat.cast_sub hak]
    exact_mod_cast Nat.sub_le (k-a) 1
  have hqT : |pairSum f Eᶜ|≤M*((k:ℝ)-1) := by
    change |pairSum f Eᶜ|≤M*((Eᶜ.card:ℝ)-1)
    simpa [M,Nat.cast_sub (show 1≤Eᶜ.card by omega)] using hQ Eᶜ hkK
  have heq := pair_projected_sum_exact E S hf hm2
  change pairSum (pairAverage E f) S=(1-(s:ℝ)/(m:ℝ))*pairSum f I+
    ((s:ℝ)/(m:ℝ))*pairSum f (Eᶜ\I)-
    ((s:ℝ)*((m:ℝ)-s))/((m:ℝ)*((m:ℝ)-1))*pairSum f Eᶜ at heq
  rw [hR,hQeq,heq]
  have hSR : (s:ℝ)=(L:ℝ)-a := by
    have h : (a:ℝ)+(s:ℝ)=L := by exact_mod_cast has
    linarith
  have hres := clique_mid_numeric_bound (n:=n) (L:=L) (k:=k) (m:=m) (K:=K) (a:=a) (s:=s) (M:=M) (b:=b)
    (by exact_mod_cast hK) (by exact_mod_cast hS2) (by exact_mod_cast hSK)
    (by exact_mod_cast hk2') (by exact_mod_cast hkK) (by exact_mod_cast hkm) (by exact_mod_cast hbig)
    (by exact_mod_cast ha1) (by exact_mod_cast hak) (by exact_mod_cast haLt) hSR
    (by exact_mod_cast hs1) (by exact_mod_cast hsm) hb hM hqI hqB hqT
  simpa [mul_comm,mul_left_comm,mul_assoc] using hres
end CaputoPair

#print axioms CaputoPair.pair_projection_at_adapted_max
